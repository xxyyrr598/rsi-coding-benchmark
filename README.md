# RSI Benchmark: 200 Coding + 200 Office tasks

Two 200-task halves in Harbor format, with three initial skills for the coding
half. Every task has a reference solution that scores `oracle = 1.0`; model
baseline runs have not been measured yet.

| Half | Tasks | Oracle 1.0 | No-op 0.0 | Sources |
| --- | ---: | ---: | ---: | --- |
| Coding | 200 | 200 | - | SWE-Gym, SWE-bench-Live, Terminal-Bench 2.1, terminal-bench-1 |
| Office | 200 | 200 | 200 | OSWorld, DocOps, Spider2-Lite, TheAgentCompany |

Train/Test split: 100 / 100 for each half. Office task types (skill):
spreadsheet 62, document 50, presentation 48, sql 40.

Coding task categories:

| Category | Total | Train | Test | Skill |
| --- | ---: | ---: | ---: | --- |
| Bug fixing | 80 | 40 | 40 | coding-bugfix-v0 |
| Feature implementation | 80 | 40 | 40 | coding-implementation-v0 |
| Build and environment configuration | 40 | 20 | 20 | coding-build-env-v0 |

## Contents

Both halves use the same Harbor task layout under one root:

```
harbor-tasks/
├── coding/           200 tasks (validated: oracle = 1.0)
│   ├── swegym/       70  SWE-Gym
│   ├── swe-live/     90  SWE-bench-Live
│   ├── terminal21/   16  Terminal-Bench 2.1
│   └── legacy24/     24  terminal-bench-1 snapshot
└── office/           200 tasks (validated: oracle = 1.0)
    ├── osworld/      99  OSWorld Calc / Writer / Impress
    ├── docops/       53  DocOps DocumentBenchmark
    ├── spider2/      40  Spider2-Lite local SQLite
    └── theagentcompany/ 8  TheAgentCompany file tasks
```

- `skills/`: three initial skills for the coding half and four for the office
  half (`office-document-v0`, `office-spreadsheet-v0`,
  `office-presentation-v0`, `office-sql-analysis-v0`). **They are deliberately
  naive** — a few generic steps, no preservation or verification discipline — so
  that the train-split pass rate lands in the intended 30%-60% band rather than
  near saturation. The stronger drafts they replaced remain in git history.
- `tools/calibrate_train.py`: measures the train pass rate of one
  (skills, agent, model) combination with a Wilson 95% confidence interval, so
  the skills can be tuned against a target band instead of by guesswork.
- `selection/check_selection.py`: consistency gate (see `selection/README.md`).
- `selection/`: source IDs, provisional splits, categories, skill mapping and
  package paths for **both** halves (`coding_manifest.*`, `office_manifest.*`),
  plus the office validation index (`office_index.jsonl`), the pinned download
  manifest (`office_asset_manifest.json`) and per-source conversion reports
  (`office_reports/`).
- `harbor-tasks/office/README.md`: how to prepare office inputs, current
  validation state, and the known differences from the coding half.
- `harbor-tasks/office/known-issues.md`: upstream tasks that cannot pass, and
  why; they are not part of the 200.

The per-task tests and reference solutions are included and will be publicly readable if this repository is public. They must not be included in the agent's working input during evaluation. Public access also means that test answers cannot be considered secret from web-enabled agents or future training data.

## Status and scope

- **Coding half**: all 200 tasks passed a reference-solution run (`-a oracle`) in
  Harbor 0.27.0; see `runlogs/results.tsv` for the recorded rewards.
- **Office half**: all 200 tasks passed `-a oracle` and fail `-a nop` (0.0); two
  TheAgentCompany evaluators needed a local guard so an empty submission scores
  0.0 instead of aborting, documented in
  `harbor-tasks/office/REFERENCE_VALIDATION.md`.
- Images and the repositories contained in them are not distributed here; they
  are referenced by each task's Dockerfile and may need to be downloaded. Office
  inputs are materialized with `harbor-tasks/office/tools/materialize_inputs.py`.
  The Live scoring integration is custom and has not been compared with upstream
  results through real execution. Test dependencies may require internet access.
  Initial skills are examples and have not been evaluated.

The full upstream dataset snapshots and selection scripts are not included. `source_snapshot_path` fields in the manifest refer to the original local preparation cache; those paths are provenance records and are not present in this repository. `source_snapshot_sha256` records the original cache hash. See the individual `source_url` and `source_id` fields for upstream provenance.

## Run one task

With Docker and Harbor 0.27.0 installed, try the reference solution first:

```bash
harbor run -p harbor-tasks/coding/swegym/swe-gym--bokeh__bokeh-13289 -a oracle
```

To run Codex with the matching draft skill and xhigh reasoning effort, supply your model ID and API credentials separately:

```bash
harbor run -p harbor-tasks/coding/swegym/swe-gym--bokeh__bokeh-13289 \
  -a codex -m YOUR_MODEL_ID \
  --ak reasoning_effort=xhigh \
  --skill skills/coding-bugfix-v0
```

Replace `YOUR_MODEL_ID` with the actual model identifier accepted by your API provider. `--ak reasoning_effort=xhigh` configures the Codex agent's reasoning effort; the selected model and provider must support that setting. Use the same agent, model, reasoning effort, and initial skill version across comparable runs.

Reference and unchanged-input runs were verified on a Docker host for all 400
task directories. Model baselines are still unmeasured; use
`tools/calibrate_train.py` to fill them in:

```bash
export OPENAI_API_KEY=...          # or the provider your agent needs
python tools/calibrate_train.py --half both --agent codex --model <model> \
    --per-category 5      # 20 tasks, first pass
python tools/calibrate_train.py --half both --agent codex --model <model> \
    --per-category 0      # all 200 train tasks, final check
```

The script prints per-category and overall pass rates plus the 95% CI and says
whether the run is inside the 30%-60% band. Results land in
`selection/baseline_runs/<tag>/results.csv`.

## Sources

- [SWE-Gym](https://github.com/SWE-Gym/SWE-Gym), [SWE-Gym Lite](https://huggingface.co/datasets/SWE-Gym/SWE-Gym-Lite), and [SWE-Gym Full](https://huggingface.co/datasets/SWE-Gym/SWE-Gym)
- [SWE-bench-Live](https://github.com/microsoft/SWE-bench-Live) and its [Verified dataset](https://huggingface.co/datasets/SWE-bench-Live/SWE-bench-Live)
- [Terminal-Bench 2.1](https://github.com/harbor-framework/terminal-bench-2-1) and the [terminal-bench-1 repository](https://github.com/harbor-framework/terminal-bench-1)
- [Harbor](https://github.com/harbor-framework/harbor)

Upstream task and dataset licenses remain applicable to their respective materials. No blanket license is asserted for the combined collection.
