# Selection and validation bookkeeping

Both halves keep their selection metadata here so the two task trees stay
comparable.

| File | Halves | Purpose |
| --- | --- | --- |
| `coding_manifest.csv` / `.jsonl` | coding | 200 selected SWE-Gym / SWE-bench-Live / Terminal-Bench tasks |
| `coding_*_ids.txt`, `selection_report.json` | coding | provisional train/test IDs and the selection report |
| `office_manifest.csv` / `.jsonl` | office | 200 selected OSWorld / DocOps / Spider2-Lite / TheAgentCompany tasks |
| `office_index.jsonl` | office | one row per task directory: source, category, split, skill, validation status |
| `office_asset_manifest.json` | office | pinned upstream URLs and SHA-256 digests for inputs and fixtures |
| `office_reports/` | office | per-source conversion reports and the Spider2 SQL pilot |

## Field notes (`office_manifest`)

- `category` — document / spreadsheet / presentation / sql. Taken from the
  task's own metadata (`task_metadata.json` `doc_type` for DocOps, `provenance.json`
  for OSWorld and TheAgentCompany); Spider2-Lite is always `sql`.
- `skill_id` — `office-<category>-v0`; the skill text lives in `skills/`.
- `split` — 100 train / 100 test per half. Assignments are made per **leakage
  group**, never per task, so tasks that share an input document or a database
  land on the same side.
- `leakage_group` — `group-<sha256 of the sorted member task ids>`. Groups are
  built by hashing every input file under `environment/` (and, for Spider2-Lite,
  by shared database name); tasks with a common hash or database are unioned.
- `reference_validation` / `noop_validation` — measured rewards from
  `harbor run -a oracle` and `-a nop`; `not_run` means the task was never executed.
- `selection_status` — `validated_reference_solution` once the oracle run reached
  1.0, `candidate_not_validated` otherwise.
- `project_harbor_package` — path of the task directory in this repository.

## Consistency gate

`python selection/check_selection.py` (no dependencies, Python 3.11+) is the
pre-commit check for this directory. It fails when:

- the manifest and the index disagree on the task set, `category`, `split` or
  `skill_id`, or when either file does not hold exactly 200 rows;
- `task.toml` (`rsi_category` / `rsi_split` / `rsi_skill`) or `provenance.json`
  drifts from the index;
- a `leakage_group` is empty, or any group (or any DocOps seed family after
  prefix normalisation) straddles the train/test boundary;
- the manifest rewards differ from `runlogs/office_ledger.tsv` (when that local
  ledger is present);
- the CSV carries a double BOM, or the BOM leaks into a column name;
- an asset-manifest entry points at a task that is no longer selected.

`leakage_group` is named `group-<sha256(sorted member task ids)[:12]>`; every
task belongs to exactly one group, singletons included.
