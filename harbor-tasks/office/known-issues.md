# Known issues in the upstream Office tasks

These tasks are **not** part of the 200-task benchmark. They were converted and
measured in Harbor 0.27.0 but cannot reach a passing oracle score for reasons
that belong to the upstream task definition or its verifier. The analysis is kept
here so the same dead ends are not explored twice; the task directories
themselves have been deleted.

## OSWorld — relative-preservation metrics

`0a0faba3`, `15aece23`, `2b94c692`, `455d3c66`, `7f35355e`, `ed43c15f`,
`5d901039` — the verifier compares the produced document against the *original*
file shipped with the task. Restoring the pristine artifact therefore scores 0 by
construction; no reachable answer satisfies the metric.

## OSWorld — verifier needs GUI or a calculation engine

- `30e3e107` needs three real pivot tables (field/percentage configuration
  compared item by item); openpyxl cannot author pivot caches.
- `4e6fcf72` derives its expected answer from a dynamic `employee_age_reference`
  date file, which the local adapter reports as `UnsupportedSetup`.
- `6f81754e` requires simultaneously de-duplicating train records and preserving
  layout; every candidate drifted on one of the two.
- `aa3a8974`, `ac1b39ff` compare rendered PDF/pptx output; layout depends on
  LibreOffice rendering, which the headless adapter cannot reproduce.
- `ac9bb6cb` reads the slide master's `sldNum` placeholder; this deck does not
  expose one, leaving only fragile fallbacks.

## Spider2-Lite — reference SQL does not match the gold answer

`local003`, `local023`, `local029`, `local066`, `local131`, `local210`,
`local219`, `local309` — the shipped reference SQL does not reproduce the
published gold result against the shipped SQLite snapshot.

`local015`, `local040` — no reference SQL. Five interpretations of the question
were tried; the gold numbers are not reproducible from the documented tables
(helmet fatality ratios, and a trees/income join that is 9 rows above any inner
join).

## TheAgentCompany — checkpoint depends on the agent trajectory

`finance-check-attendance-payroll` — checkpoint 1 scores the *trajectory* string
for two ownCloud URLs. The Harbor oracle has no trajectory, so the task caps at
2/3 locally even with a perfect output file.

## DocOps — needs cached formula results

`atomic__excel_010_compute_risk_flag_and_highlight_rows_seed` — the verifier
requires both the exact formula text `=IF(B2>=85,"Critical","Normal")` *and*
cached formula results. openpyxl cannot write cached values, so a calculation
engine would be required at solve time.
