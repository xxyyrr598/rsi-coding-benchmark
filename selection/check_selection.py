#!/usr/bin/env python3
"""Consistency gate for the two task halves.

Run from the repository root:  python selection/check_selection.py

Checks, for the office half, that every artefact agrees with every other one,
and that the train/test split cannot leak:

* 200 rows in the manifest, 200 rows in the index, same task sets
* category / split / skill identical in manifest, index, task.toml, provenance
* every task has a non-empty ``leakage_group`` and no group straddles splits
* DocOps tasks whose seed name matches after prefix normalisation stay together
* manifest rewards equal the measured ledger rewards (when the ledger exists)
* manifest CSV carries exactly one BOM and clean column names
* every asset-manifest entry points at a live task directory
* coding manifest: 200 rows, every ``task_package_path`` exists, the
  train/test id lists match the ``split`` column and are 100/100
"""

from __future__ import annotations

import csv
import json
import pathlib
import re
import sys
import tomllib
from collections import Counter, defaultdict

ROOT = pathlib.Path(__file__).resolve().parents[1]
SELECTION = ROOT / 'selection'

errors: list[str] = []
notes: list[str] = []


def err(msg: str) -> None:
    errors.append(msg)


def load_manifest() -> list[dict]:
    path = SELECTION / 'office_manifest.csv'
    raw = path.read_bytes()
    if raw.startswith(b'\xef\xbb\xbf\xef\xbb\xbf'):
        err('office_manifest.csv: double BOM')
    elif not raw.startswith(b'\xef\xbb\xbf'):
        notes.append('office_manifest.csv has no BOM (acceptable, but differs from the coding manifest)')
    with path.open(encoding='utf-8-sig', newline='') as fh:
        reader = csv.DictReader(fh)
        if any('\ufeff' in (name or '') for name in reader.fieldnames or []):
            err('office_manifest.csv: BOM leaked into a column name')
        rows = [{k.lstrip('\ufeff'): v for k, v in row.items()} for row in reader]
    return rows


def main() -> int:
    index = [json.loads(line) for line in (SELECTION / 'office_index.jsonl').open()]
    manifest = load_manifest()

    if len(index) != 200:
        err(f'office_index.jsonl has {len(index)} rows, expected 200')
    if len(manifest) != 200:
        err(f'office_manifest.csv has {len(manifest)} rows, expected 200')

    idx_by_key = {(r['source'], r['source_id']): r for r in index}
    man_by_key = {(r['source'], r['source_id']): r for r in manifest}
    for key in idx_by_key.keys() - man_by_key.keys():
        err(f'index task missing from manifest: {key}')
    for key in man_by_key.keys() - idx_by_key.keys():
        err(f'manifest task missing from index: {key}')

    ledger_path = ROOT / 'runlogs' / 'office_ledger.tsv'
    ledger: dict[str, dict] = {}
    if ledger_path.is_file():
        with ledger_path.open() as fh:
            ledger = {r['task']: r for r in csv.DictReader(fh, delimiter='\t')}
    else:
        notes.append('runlogs/office_ledger.tsv not found: reward checks skipped')

    group_splits: defaultdict[str, set] = defaultdict(set)
    family_splits: defaultdict[str, set] = defaultdict(set)

    for key, row in idx_by_key.items():
        tid = pathlib.Path(row['task_path']).name
        task_dir = ROOT / row['task_path']
        if not task_dir.is_dir():
            err(f'{tid}: task directory missing')
            continue

        man = man_by_key.get(key)
        if man is not None:
            for field, source in (('category', row['category']),
                                  ('split', row['split']),
                                  ('skill_id', row['planned_skill_id'])):
                if man.get(field) != source:
                    err(f'{tid}: manifest {field}={man.get(field)!r} != index {source!r}')
            group = (man.get('leakage_group') or '').strip()
            if not group:
                err(f'{tid}: manifest leakage_group is empty')
            else:
                group_splits[group].add(row['split'])
            if ledger:
                rec = ledger.get(tid)
                if rec is None:
                    err(f'{tid}: no ledger record')
                else:
                    if man.get('reference_validation') != rec.get('oracle_reward'):
                        err(f'{tid}: manifest oracle {man.get("reference_validation")!r} != ledger {rec.get("oracle_reward")!r}')
                    if man.get('noop_validation') != rec.get('nop_reward'):
                        err(f'{tid}: manifest noop {man.get("noop_validation")!r} != ledger {rec.get("nop_reward")!r}')

        toml_path = task_dir / 'task.toml'
        if not toml_path.is_file():
            err(f'{tid}: task.toml missing')
            continue
        meta = tomllib.loads(toml_path.read_text()).get('metadata', {})
        for field, source in (('rsi_category', row['category']),
                              ('rsi_split', row['split']),
                              ('rsi_skill', row['planned_skill_id'])):
            if meta.get(field) != source:
                err(f'{tid}: task.toml {field}={meta.get(field)!r} != index {source!r}')

        prov_path = task_dir / 'provenance.json'
        if prov_path.is_file():
            prov = json.loads(prov_path.read_text())
            if prov.get('category') not in (None, row['category']):
                err(f'{tid}: provenance category={prov.get("category")!r} != index {row["category"]!r}')
            if prov.get('split') not in (None, row['split']):
                err(f'{tid}: provenance split={prov.get("split")!r} != index {row["split"]!r}')
            if prov.get('planned_skill_id') not in (None, row['planned_skill_id']):
                err(f'{tid}: provenance skill={prov.get("planned_skill_id")!r} != index {row["planned_skill_id"]!r}')

        if row['source'] == 'DocOps':
            m = re.match(r'(?:atomic|composite_same_type|cross_doc_docops|single_doc_workflow)__(.+?)_seed$', row['source_id'])
            if m:
                family = (m.group(1)
                          .replace('excelc_', 'excel_')
                          .replace('wordc_', 'word_')
                          .replace('pptc_', 'ppt_'))
                family_splits[family].add(row['split'])

    for group, splits in sorted(group_splits.items()):
        if len(splits) > 1:
            err(f'leakage group {group} straddles splits {sorted(splits)}')
    for family, splits in sorted(family_splits.items()):
        if len(splits) > 1:
            err(f'DocOps seed family {family!r} straddles splits {sorted(splits)}')

    splits = Counter(r['split'] for r in index)
    if splits.get('train') != 100 or splits.get('test') != 100:
        err(f'split is not 100/100: {dict(splits)}')

    asset_path = SELECTION / 'office_asset_manifest.json'
    if asset_path.is_file():
        assets = json.loads(asset_path.read_text())
        live = {f"{pathlib.Path(r['task_path']).parent.name}/{pathlib.Path(r['task_path']).name}" for r in index}
        for entry in assets.get('assets', []) + assets.get('sqlite', []):
            parts = entry['target'].split('/')
            if len(parts) > 2 and f'{parts[0]}/{parts[1]}' not in live:
                err(f'asset-manifest entry points at a removed task: {entry["target"]}')

    # ---- coding half ----
    coding_rows = [json.loads(line) for line in (SELECTION / 'coding_manifest.jsonl').open()]
    if len(coding_rows) != 200:
        err(f'coding_manifest.jsonl has {len(coding_rows)} rows, expected 200')
    for rec in coding_rows:
        if not (ROOT / rec.get('task_package_path', '')).is_dir():
            err(f"coding {rec.get('task_id')}: task_package_path does not exist: {rec.get('task_package_path')}")
    train_ids = set((SELECTION / 'train_ids.txt').read_text().split())
    test_ids = set((SELECTION / 'test_ids.txt').read_text().split())
    if len(train_ids) != 100 or len(test_ids) != 100:
        err(f'coding split is not 100/100: train={len(train_ids)} test={len(test_ids)}')
    if train_ids & test_ids:
        err(f'coding ids appear in both splits: {sorted(train_ids & test_ids)[:5]}')
    declared = {r['task_id'] for r in coding_rows if r.get('split') == 'train'}
    if declared != train_ids:
        err(f'coding_manifest split column disagrees with train_ids.txt '
            f'({len(declared ^ train_ids)} mismatches)')

    for note in notes:
        print(f'note: {note}')
    if errors:
        print(f'\nFAILED with {len(errors)} problem(s):')
        for e in errors[:40]:
            print('  -', e)
        if len(errors) > 40:
            print(f'  ... and {len(errors) - 40} more')
        return 1
    print(f'OK: office {len(index)} tasks consistent '
          f'({dict(Counter(r["split"] for r in index))}, '
          f'{len(group_splits)} leakage groups, {len(family_splits)} DocOps seed families); '
          f'coding {len(coding_rows)} tasks consistent (train={len(train_ids)}, test={len(test_ids)})')
    return 0


if __name__ == '__main__':
    sys.exit(main())
