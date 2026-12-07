# Office tasks (200)

This directory contains 200 Office tasks in Harbor task-directory format, split
the same way as `harbor-tasks/coding/`:

| Suite | Tasks | Upstream |
| --- | ---: | --- |
| `osworld/` | 99 | OSWorld LibreOffice Calc / Writer / Impress tasks |
| `docops/` | 53 | DocOps DocumentBenchmark seeds |
| `spider2/` | 40 | Spider2-Lite local SQLite instances |
| `theagentcompany/` | 8 | TheAgentCompany file-based tasks |

By task type and split (recorded per task in `selection/office_index.jsonl`):

| Category | Skill | Train | Test | Total |
| --- | --- | ---: | ---: | ---: |
| `spreadsheet` | `office-spreadsheet-v0` | 26 | 36 | 62 |
| `document` | `office-document-v0` | 27 | 23 | 50 |
| `presentation` | `office-presentation-v0` | 22 | 26 | 48 |
| `sql` | `office-sql-analysis-v0` | 25 | 15 | 40 |
| **Total** | | **100** | **100** | **200** |

The four initial office skills live in `skills/` next to the coding skills.

Every task scores `oracle = 1.0` and `nop = 0.0` in Harbor 0.27.0. Two
TheAgentCompany evaluators needed a small local guard before the no-op run could
report 0.0 instead of aborting; both are documented in `REFERENCE_VALIDATION.md`
and under `local_adaptations` in the task `provenance.json`. Tasks that cannot reach a passing oracle for reasons
outside the conversion are listed in `known-issues.md` and are not part of the
counted 200.

The initial Office skills are **not included**. Upstream DocOps skills were
removed from task files and Dockerfile copy steps; the Dockerfiles also remove
commonly used skill directories from their base images. `provenance.json` records
the planned category skill without injecting it.

## Layout

```
harbor-tasks/office/
├── osworld/  docops/  spider2/  theagentcompany/   # task directories
├── tools/materialize_inputs.py                     # downloads pinned inputs
├── REFERENCE_VALIDATION.md                         # measured rewards
├── known-issues.md                                 # upstream dead ends
└── licenses/                                       # third-party notices
```

Selection and bookkeeping live outside the task tree, next to the coding
manifests:

| File | Purpose |
| --- | --- |
| `selection/office_manifest.csv` / `.jsonl` | the 200 selected upstream IDs |
| `selection/office_index.jsonl` | task path ↔ source ↔ validation status |
| `selection/office_asset_manifest.json` | pinned URLs + SHA-256 for downloads |
| `selection/office_reports/` | per-source conversion reports |

## Prepare inputs

To keep this repository small and avoid republishing upstream documents,
databases, and company snapshot data, many task input files and verifier
fixtures are downloaded separately. They are identified in
`selection/office_asset_manifest.json` and checked against SHA-256 digests.
Python 3.9+ and internet access are required for preparation.

```bash
python harbor-tasks/office/tools/materialize_inputs.py --task osworld/osworld-357ef137
python harbor-tasks/office/tools/materialize_inputs.py --all
```

The script downloads files from the pinned OSWorld and TheAgentCompany upstream
sources, the published TheAgentCompany OwnCloud image data layer, and the
official Spider2 SQLite archive. The SQLite archive is about 457 MB compressed;
the 19 selected databases total about 1.35 GB uncompressed. Downloaded files are
cached under `harbor-tasks/office/.office-cache/`. No container is started.

DocOps tasks do not require this downloader, but their Dockerfiles depend on
upstream base image tags `harbor-claude-code-base:2.1.114` or
`harbor-codex-base:2.1.114`. Obtain matching base images from the
[DocOps project](https://github.com/icip-cas/DocOps) before building.

## Run one task

```bash
harbor run -p harbor-tasks/office/spider2/spider2-local004 -a oracle
harbor run -p harbor-tasks/office/osworld/osworld-357ef137 -a nop
```

## Validation state

- All 200 tasks were run twice in Harbor 0.27.0 (`-a oracle` and `-a nop`, with
  per-task image cleanup). Oracle rewards are 1.0 and no-op rewards are 0.0
everywhere.
- Reference solutions come in two kinds, recorded per task in `provenance.json`:
  - `handwritten_solve_sh` (DocOps, TheAgentCompany, and six OSWorld tasks): the
    script reads the inputs and produces the deliverable itself.
  - `ground_truth_artifact_copy` (93 OSWorld tasks): the upstream ground-truth
    artifact is placed at the required output path. This validates that the task
    and its adapted verifier work end to end; it does not demonstrate an
    independently written solution. Those artifacts live in `solution/assets/`
    (about 173 MB) and are only mounted for oracle runs.
- The 40 Spider2-Lite tasks execute upstream reference SQL against the shipped
  SQLite snapshots.

## Differences from the coding tasks

Both halves share the Harbor task skeleton (`task.toml`, `instruction.md`,
`environment/Dockerfile`, `tests/`, `solution/solve.sh`) and the same `rsi_*`
metadata keys. The remaining differences are inherent to the adapters:

- `tests/` here also carries the document verifier (`evaluate.py`,
  `task_config.json`, `asset_map.json`, and the extracted upstream
  `desktop_env/evaluators/metrics/` modules); coding tasks use `tests/config.json`
  with the SWE-bench harness.
- DocOps tasks keep upstream `schema_version = "1.1"` with a `[task]` table; the
  other suites start at `[metadata]`. Harbor accepts both.
- Office tasks additionally ship `provenance.json` and `REFERENCE_STATUS.md` per
  task, because inputs come from several upstreams with different licences.
