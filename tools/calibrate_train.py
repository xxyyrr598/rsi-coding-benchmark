#!/usr/bin/env python3
"""Measure the train-split pass rate of a skills + agent + model combination.

The initial skills in ``skills/`` are deliberately naive: they give generic
advice and omit the preservation and verification discipline that a strong
skill would add. This script measures what that costs, so the skills can be
tuned until the train pass rate lands in the intended 30%-60% band.

Usage (from the repository root):

    python tools/calibrate_train.py --half both --agent codex --model gpt-5 \
        --per-category 5 --skills auto

    python tools/calibrate_train.py --half office --agent codex --model gpt-5 \
        --tasks harbor-tasks/office/docops/docops-e5097bbf4855

The script samples the train split per category, runs ``harbor run`` once per
task, and writes a CSV plus a summary with a Wilson 95% confidence interval.
It never edits a task; it only executes and records.
"""

from __future__ import annotations

import argparse
import csv
import datetime as dt
import json
import math
import pathlib
import random
import shutil
import subprocess
import sys
from collections import defaultdict

ROOT = pathlib.Path(__file__).resolve().parents[1]
SELECTION = ROOT / 'selection'
HARBOR = shutil.which('harbor') or str(pathlib.Path.home() / 'venvs/harbor/bin/harbor')
OUT = SELECTION / 'baseline_runs'

SKILL_BY_CATEGORY = {
    'bugfix': 'coding-bugfix-v0',
    'implementation': 'coding-implementation-v0',
    'build-env': 'coding-build-env-v0',
    'document': 'office-document-v0',
    'spreadsheet': 'office-spreadsheet-v0',
    'presentation': 'office-presentation-v0',
    'sql': 'office-sql-analysis-v0',
}


def office_train() -> list[dict]:
    index = {(r['source'], r['source_id']): r for r in map(json.loads, (SELECTION / 'office_index.jsonl').open())}
    rows = []
    with (SELECTION / 'office_manifest.csv').open(encoding='utf-8-sig', newline='') as fh:
        for row in csv.DictReader(fh):
            row = {k.lstrip('\ufeff'): v for k, v in row.items()}
            if row.get('split') != 'train':
                continue
            ref = index.get((row['source'], row['source_id']))
            if not ref:
                continue
            rows.append({'half': 'office', 'task': pathlib.Path(ref['task_path']).name,
                         'path': ref['task_path'], 'category': row['category'],
                         'skill': row['skill_id']})
    return rows


def coding_train() -> list[dict]:
    ids = set((SELECTION / 'train_ids.txt').read_text().split())
    rows = []
    for rec in map(json.loads, (SELECTION / 'coding_manifest.jsonl').open()):
        if rec['task_id'] not in ids:
            continue
        path = rec.get('task_package_path', '')
        if path and not (ROOT / path).is_dir() and path.startswith('harbor-tasks/'):
            path = path.replace('harbor-tasks/', 'harbor-tasks/coding/', 1)
        if not (ROOT / path).is_dir():
            continue
        rows.append({'half': 'coding', 'task': rec['task_id'], 'path': path,
                     'category': rec.get('rsi_category') or rec.get('category', 'unknown'),
                     'skill': rec.get('initial_skill_id', '')})
    return rows


def wilson(k: int, n: int, z: float = 1.96) -> tuple[float, float]:
    if n == 0:
        return (0.0, 0.0)
    p = k / n
    d = 1 + z * z / n
    centre = (p + z * z / (2 * n)) / d
    half = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return max(0.0, centre - half), min(1.0, centre + half)


def run_one(path: str, agent: str, model: str, skill: pathlib.Path | None,
            jobs: pathlib.Path, name: str, timeout: int) -> tuple[object, str]:
    job = jobs / name
    if job.exists():
        shutil.rmtree(job)
    cmd = [HARBOR, 'run', '-p', path, '-a', agent, '-y', '-n', '1',
           '-o', str(jobs), '--job-name', name]
    if model:
        cmd += ['-m', model]
    if skill is not None:
        cmd += ['--skill', str(skill)]
    log = jobs / f'{name}.log'
    log.parent.mkdir(parents=True, exist_ok=True)
    with log.open('w') as fh:
        try:
            proc = subprocess.run(cmd, stdout=fh, stderr=subprocess.STDOUT, timeout=timeout)
            rc = proc.returncode
        except subprocess.TimeoutExpired:
            rc = 'timeout'
    reward = None
    rp = job / 'result.json'
    if rp.is_file():
        stats = json.loads(rp.read_text()).get('stats', {})
        if stats.get('n_errored_trials'):
            reward = 'error'
        else:
            vals = []
            for ev in (stats.get('evals') or {}).values():
                for fam in (ev.get('reward_stats') or {}).values():
                    for v in (fam or {}):
                        try:
                            vals.append(float(v))
                        except (TypeError, ValueError):
                            pass
            reward = max(vals) if vals else None
    return reward, f'rc={rc}'


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--half', choices=['coding', 'office', 'both'], default='both')
    ap.add_argument('--agent', required=True, help='harbor agent name, e.g. codex or claude-code')
    ap.add_argument('--model', default='', help='model id passed to -m')
    ap.add_argument('--per-category', type=int, default=5, help='tasks sampled per category (0 = all train tasks)')
    ap.add_argument('--skills', choices=['auto', 'none', 'one'], default='auto',
                    help='auto: per-category skill; none: no --skill (control); one: use --skill-dir')
    ap.add_argument('--skill-dir', default='', help='skill directory when --skills one')
    ap.add_argument('--tasks', nargs='*', default=[], help='explicit task paths, skips sampling')
    ap.add_argument('--seed', type=int, default=0)
    ap.add_argument('--timeout', type=int, default=3600)
    ap.add_argument('--dry-run', action='store_true')
    args = ap.parse_args()

    pool = []
    if args.half in ('coding', 'both'):
        pool += coding_train()
    if args.half in ('office', 'both'):
        pool += office_train()
    if not pool:
        print('no train tasks found', file=sys.stderr)
        return 2

    if args.tasks:
        wanted = {pathlib.Path(t).name for t in args.tasks}
        chosen = [t for t in pool if t['task'] in wanted or t['path'] in args.tasks]
        if len(chosen) != len(args.tasks):
            print(f'note: matched {len(chosen)} of {len(args.tasks)} requested tasks', file=sys.stderr)
    elif args.per_category == 0:
        chosen = pool
    else:
        rng = random.Random(args.seed)
        by_cat: defaultdict[tuple[str, str], list[dict]] = defaultdict(list)
        for t in pool:
            by_cat[(t['half'], t['category'])].append(t)
        chosen = []
        for key in sorted(by_cat):
            items = sorted(by_cat[key], key=lambda x: x['task'])
            rng.shuffle(items)
            chosen += items[: args.per_category]

    stamp = dt.datetime.now().strftime('%Y%m%d_%H%M%S')
    tag = f"{args.half}-{args.agent}-{args.model or 'default'}-{args.skills}-{stamp}"
    tag = ''.join(c if c.isalnum() or c in '-_.' else '_' for c in tag)
    jobs = OUT / tag
    jobs.mkdir(parents=True, exist_ok=True)
    print(f'{len(chosen)} tasks -> {jobs.relative_to(ROOT)}')
    for t in chosen:
        print(f"  {t['half']:6s} {t['category']:12s} {t['task']}")

    if args.dry_run:
        return 0

    results = []
    for t in chosen:
        if args.skills == 'none':
            skill = None
        elif args.skills == 'one':
            skill = (ROOT / args.skill_dir).resolve()
        else:
            skill = ROOT / 'skills' / SKILL_BY_CATEGORY.get(t['category'], '')
            skill = skill if skill.is_dir() else None
        name = t['task'] if not skill else f"{t['task']}__{skill.name}"
        reward, note = run_one(t['path'], args.agent, args.model, skill, jobs, name, args.timeout)
        ok = 1 if reward == 1.0 else 0
        results.append({**t, 'reward': reward, 'pass': ok, 'note': note})
        print(f"  {t['task']}: reward={reward} ({note})", flush=True)

    with (jobs / 'results.csv').open('w', newline='') as fh:
        w = csv.DictWriter(fh, fieldnames=['half', 'category', 'task', 'skill', 'reward', 'pass', 'note', 'path'])
        w.writeheader()
        w.writerows(results)

    def summarise(label, subset):
        n = len(subset)
        k = sum(r['pass'] for r in subset)
        lo, hi = wilson(k, n)
        print(f'{label:28s} {k}/{n} = {k / n:.1%}  95% CI [{lo:.0%}, {hi:.0%}]' if n else f'{label}: no tasks')
        return n, k, lo, hi

    print('\n== pass rate ==')
    summarise('all', results)
    for half in sorted({r['half'] for r in results}):
        summarise(half, [r for r in results if r['half'] == half])
    for cat in sorted({r['category'] for r in results}):
        summarise(cat, [r for r in results if r['category'] == cat])
    n, k, lo, hi = wilson(sum(r['pass'] for r in results), len(results))
    verdict = 'in band' if lo >= 0.30 and hi <= 0.60 else ('likely LOW' if hi < 0.30 else 'likely HIGH')
    print(f'\n30%-60% band: {verdict} (CI [{lo:.0%}, {hi:.0%}], {k}/{n})')
    return 0


if __name__ == '__main__':
    sys.exit(main())
