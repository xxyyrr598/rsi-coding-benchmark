# Reference-solution validation status

Generated from `runlogs/office_ledger.tsv` (oracle + no-op runs in Harbor 0.27.0).

| Source | Tasks | Oracle 1.0 | No-op 0.0 |
| --- | ---: | ---: | ---: |
| OSWorld | 99 | 99 | 99 |
| DocOps | 53 | 53 | 53 |
| Spider2-Lite | 40 | 40 | 40 |
| TheAgentCompany | 8 | 8 | 6 |
| **Total** | **200** | **200** | **198** |

## Validation protocol

Each task was run twice with Harbor 0.27.0 on x86_64 Linux:

1. `harbor run -p <task> -a oracle` must score 1.0 (the reference solution passes).
2. `harbor run -p <task> -a nop` must score 0.0 (doing nothing does not pass).

Per-task `REFERENCE_STATUS.md` and `provenance.json` record the provenance, the
measured rewards and any defect found in the task fixture or verifier.

## Tasks where the no-op baseline is not 0.0

These two tasks pass the oracle check but cannot produce a clean 0.0 no-op run,
for reasons inside the upstream evaluator rather than the conversion:

- `tac-96abc12146df` — no-op raises **error**: the upstream evaluator divides by zero
  (`num_fields == 0`) when no output files exist, so it errors instead of
  scoring 0.0. Its oracle run reaches 1.0.
- `tac-f31e0f38701e` — no-op scores **0.25**: checkpoint 1 asserts that the source
  sheet is unchanged, which is trivially true when nothing runs. The
  upstream rubric has no finer granularity, so 0.25 is the floor.

## Removed upstream tasks

26 converted tasks could not reach a passing oracle and were removed from the
benchmark; the analysis is kept in `known-issues.md`.
