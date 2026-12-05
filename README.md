# RSI Coding Benchmark (candidate)

200 candidate Coding tasks in Harbor format, with three initial skills. This is a work in progress; reference-solution, no-op and model baseline runs have not been completed.

| Category | Total | Train | Test | Skill |
| --- | ---: | ---: | ---: | --- |
| Bug fixing | 80 | 40 | 40 | coding-bugfix-v0 |
| Feature implementation | 80 | 40 | 40 | coding-implementation-v0 |
| Build and environment configuration | 40 | 20 | 20 | coding-build-env-v0 |

## Contents

- `harbor-tasks/swegym/`: 70 SWE-Gym tasks.
- `harbor-tasks/swe-live/`: 90 SWE-bench-Live tasks.
- `harbor-tasks/terminal21/`: 16 Terminal-Bench 2.1 tasks.
- `harbor-tasks/legacy24/`: 24 tasks from the `terminal-bench-1` repository snapshot, converted to Harbor.
- `skills/`: draft initial skills.
- `selection/`: source IDs, provisional splits, categories, skill mapping, and package paths.
- `office/`: a separate, provisional 200-task Office selection manifest and preparation status; the converted drafts have not yet been runtime-validated.
- `office-harbor/`: 200 Office Harbor conversion drafts. Prepare external inputs as described there before building; none has completed Harbor runtime validation.

The per-task tests and reference solutions are included and will be publicly readable if this repository is public. They must not be included in the agent's working input during evaluation. Public access also means that test answers cannot be considered secret from web-enabled agents or future training data.

## Status and scope

All task directories passed static checks, but no task image has been built or executed locally. Images and the repositories contained in them are not distributed here; they are referenced by the task's Dockerfile or configuration and may need to be downloaded. The Live scoring integration is custom and has not been compared with upstream results through real execution. Test dependencies may require internet access. Initial skills are examples and have not been evaluated.

The full upstream dataset snapshots and selection scripts are not included. `source_snapshot_path` fields in the manifest refer to the original local preparation cache; those paths are provenance records and are not present in this repository. `source_snapshot_sha256` records the original cache hash. See the individual `source_url` and `source_id` fields for upstream provenance.

## Run one task

With Docker and Harbor 0.27.0 installed, try the reference solution first:

```bash
harbor run -p harbor-tasks/swegym/swe-gym--bokeh__bokeh-13289 -a oracle
```

To run Codex with the matching draft skill and xhigh reasoning effort, supply your model ID and API credentials separately:

```bash
harbor run -p harbor-tasks/swegym/swe-gym--bokeh__bokeh-13289 \
  -a codex -m YOUR_MODEL_ID \
  --ak reasoning_effort=xhigh \
  --skill skills/coding-bugfix-v0
```

Replace `YOUR_MODEL_ID` with the actual model identifier accepted by your API provider. `--ak reasoning_effort=xhigh` configures the Codex agent's reasoning effort; the selected model and provider must support that setting. Use the same agent, model, reasoning effort, and initial skill version across comparable runs.

These commands have not yet been validated on a Docker host. Verify reference and unchanged-input runs before treating any task as ready.

## Sources

- [SWE-Gym](https://github.com/SWE-Gym/SWE-Gym), [SWE-Gym Lite](https://huggingface.co/datasets/SWE-Gym/SWE-Gym-Lite), and [SWE-Gym Full](https://huggingface.co/datasets/SWE-Gym/SWE-Gym)
- [SWE-bench-Live](https://github.com/microsoft/SWE-bench-Live) and its [Verified dataset](https://huggingface.co/datasets/SWE-bench-Live/SWE-bench-Live)
- [Terminal-Bench 2.1](https://github.com/harbor-framework/terminal-bench-2-1) and the [terminal-bench-1 repository](https://github.com/harbor-framework/terminal-bench-1)
- [Harbor](https://github.com/harbor-framework/harbor)

Upstream task and dataset licenses remain applicable to their respective materials. No blanket license is asserted for the combined collection.
