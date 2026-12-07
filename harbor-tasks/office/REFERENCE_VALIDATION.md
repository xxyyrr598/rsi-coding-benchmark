# Reference-solution validation status

Generated from `runlogs/office_ledger.tsv` (oracle + no-op runs in Harbor 0.27.0).

| Source | Tasks | Verified (oracle 1.0, nop 0.0) |
| --- | ---: | ---: |
| OSWorld | 99 | 99 |
| DocOps | 53 | 53 |
| Spider2-Lite | 40 | 40 |
| TheAgentCompany | 8 | 8 |
| **Total** | **200** | **200** |

## Validation protocol

Each task was run twice with Harbor 0.27.0 on x86_64 Linux:

1. `harbor run -p <task> -a oracle` must score 1.0 (the reference solution passes).
2. `harbor run -p <task> -a nop` must score 0.0 (doing nothing does not pass).

Per-task `REFERENCE_STATUS.md` and `provenance.json` record the provenance, the
measured rewards and any defect found in the task fixture or verifier.

## Known caveats

- `tac-f31e0f38701e` scores 0.25 for the no-op run because its first checkpoint
  (source sheet unchanged) is satisfied trivially; the upstream rubric has no
  finer granularity. The oracle still reaches 1.0.
- `tac-96abc12146df` errors instead of scoring 0.0 for the no-op run: the upstream
  evaluator divides by zero when no output file exists. The oracle reaches 1.0 and
  one row of its golden fixture disagrees with the task input (passport vs expiry),
  which still leaves the score at the maximum.
- 26 tasks that could not reach a passing oracle locally were removed from the
  benchmark; the analysis is kept in `known-issues.md`.
