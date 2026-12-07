# Reference-solution validation status

Generated from `runlogs/office_ledger.tsv` (oracle + no-op runs in Harbor 0.27.0).

| Source | Tasks | Oracle 1.0 | No-op 0.0 |
| --- | ---: | ---: | ---: |
| OSWorld | 99 | 99 | 99 |
| DocOps | 53 | 53 | 53 |
| Spider2-Lite | 40 | 40 | 40 |
| TheAgentCompany | 8 | 8 | 8 |
| **Total** | **200** | **200** | **200** |

## Validation protocol

Each task was run twice with Harbor 0.27.0 on x86_64 Linux:

1. `harbor run -p <task> -a oracle` must score 1.0 (the reference solution passes).
2. `harbor run -p <task> -a nop` must score 0.0 (doing nothing does not pass).

Per-task `REFERENCE_STATUS.md` and `provenance.json` record the provenance, the
measured rewards and any defect found in the task fixture or verifier.

## Local evaluator adaptations

Two TheAgentCompany evaluators relied on a cloud upload step in the upstream
harness and did not degrade gracefully when the agent produced nothing. Both now
carry a small guard so that an empty submission scores 0.0 instead of aborting;
the guards do not change the scoring of a real submission:

- `tac-96abc12146df` — returns 0 when no I-9 form was produced (previously a
  `ZeroDivisionError`), because the upstream score divides by the number of
  compared fields.
- `tac-f31e0f38701e` — checkpoint 1 now requires the requested `formatted` sheet
  to exist before asserting that `unformatted` is unchanged; otherwise a no-op run
  scored 0.25 for a workbook it never touched.

Both are recorded per task under `local_adaptations` in `provenance.json`.
