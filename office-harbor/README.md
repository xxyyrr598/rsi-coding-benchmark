# Office Harbor tasks: conversion draft

This directory contains 200 Office tasks in Harbor task-directory format: 99
OSWorld, 53 DocOps, 40 Spider2-Lite, and 8 TheAgentCompany. **Every task has a
reference solution that scores `oracle = 1.0` in Harbor 0.27.0**, and 198 of the
200 also score `nop = 0.0` (the two exceptions and their causes are listed in
`REFERENCE_VALIDATION.md`). Task definitions, adapted evaluators, provenance, and
reference-status markers are included.

Tasks that could not reach a passing oracle for reasons outside the conversion
(relative-preservation metrics, missing pilot data, trajectory-dependent
checkpoints) were moved to `office-harbor/retired/` and are documented in
`RETIRED.md`; they are not part of the counted 200.

The initial Office skills are **not included**. Upstream DocOps skills were removed from task files and Dockerfile copy steps; the Dockerfiles also remove commonly used skill directories from their base images. `provenance.json` records the planned category skill without injecting it.

## Prepare inputs

To keep this public repository small and avoid republishing upstream documents, databases, and company snapshot data, many task input files and verifier fixtures are downloaded separately. They are identified in `asset-manifest.json` and checked against SHA-256 digests. Python 3.9+ and internet access are required for preparation.

Prepare one task, for example:

```bash
python office-harbor/materialize_inputs.py --task osworld/osworld-01b269ae
```

Prepare all selected tasks:

```bash
python office-harbor/materialize_inputs.py --all
```

The script downloads files from the pinned OSWorld and TheAgentCompany upstream sources, the published TheAgentCompany OwnCloud image data layer, and the official Spider2 SQLite archive. The SQLite archive is about 457 MB compressed; the 19 selected databases total about 1.35 GB uncompressed and may take additional space if hard links are unavailable. OSWorld inputs and reference assets total roughly 341 MB before deduplication. Downloaded files are cached under `office-harbor/.office-cache/`; running preparation may require several GB free. No container is started by this script.

DocOps tasks do not require this asset downloader, but their Dockerfiles depend on upstream base image tags `harbor-claude-code-base:2.1.114` or `harbor-codex-base:2.1.114`. Obtain matching base images from the [DocOps project](https://github.com/icip-cas/DocOps) before building, and verify their contents. Source data and third-party files retain their applicable licenses.

After preparing inputs, a typical task invocation is:

```bash
harbor run -p office-harbor/spider2/spider2-local004 -a oracle
```

The command has **not** been validated against the target Harbor/Docker installation. An oracle run requires a task with `solution/solve.sh`; the other tasks need reference solutions prepared first.

## Current validation and limitations

- All 200 task directories passed static checks using a locally pinned Harbor `TaskConfig` and `TaskPaths`; 227 shell scripts passed `bash -n`. No image has been built or task run in Harbor.
- All 200 counted tasks were run twice in Harbor 0.27.0 (`-a oracle` and `-a nop`
  with per-task image cleanup). Oracle rewards are 1.0 everywhere; see
  `REFERENCE_VALIDATION.md` and each task's `REFERENCE_STATUS.md`.
- Reference solutions come in two kinds, recorded per task in `provenance.json`:
  - `handwritten_solve_sh` (DocOps, TheAgentCompany, and six OSWorld tasks): the
    script reads the task inputs and produces the deliverable itself.
  - `ground_truth_artifact_copy` (93 OSWorld tasks): the upstream ground-truth
    artifact is placed at the required output path. This validates that the task
    and its adapted verifier work end to end; it does not demonstrate an
    independently written solution.
- The 24 Spider2-Lite tasks that remain use upstream reference SQL executed
  against the shipped SQLite snapshots.
- A host-side 15-second pilot of the 24 upstream Spider2 SQLs produced 14 matches, 7 mismatches, and 3 timeouts. `local004` also passed a host-side reference/empty-submission smoke test; `local023` did not match its reference result. See `spider2-host-reference-pilot-roundtrip.json` and per-task provenance. None of this constitutes Harbor runtime verification.
- OSWorld was adapted from a GUI/VM workflow to local files. The GUI post-configuration is omitted; six tasks have explicit initial-state, time, or media dependency warnings, and all need runtime and scoring-parity checks.
- TheAgentCompany file checkpoints were adapted to local files; chat, service and trajectory checkpoints were omitted and recorded in `provenance.json`, so scores are not directly equivalent to upstream. The expense task's upstream instruction names a TXT file whereas the published snapshot contains an XLSX rule file; the local instruction records this change.
- Inspect each task's `REFERENCE_STATUS.md` and `provenance.json`. Verify a correct solution passes, an empty/unmodified input fails, the grader covers the requirements, and both task and evaluator work without relying on unavailable services. Fix or replace tasks that fail these checks.
- Train/Test labels and shared-material groupings are provisional; review semantic and cross-category overlaps. Baseline performance and the 30%–60% target remain unmeasured.

`conversion-index.jsonl` maps source task IDs to the local task directories and planned skill categories. Reference files and scoring fixtures are public upstream and should not be exposed to the agent during the task. The `tests/` and `solution/` directories are meant for Harbor's verifier and oracle phases, not agent input.
