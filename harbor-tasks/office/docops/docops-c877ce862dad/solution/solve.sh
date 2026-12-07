#!/bin/bash
# Reference solution: map each cost code to its budget bucket and add SUMIF
# formulas for the bucket totals and the grand total.
set -euo pipefail

SRC="/root/excel_001_budget_bucket_totals_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excel_001_budget_bucket_totals_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

import openpyxl

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)

ws = wb['Cost Tracker']
code_map = wb['Code Map']
mapping = {}
for row in range(2, code_map.max_row + 1):
    code, bucket = code_map.cell(row, 1).value, code_map.cell(row, 2).value
    if code and bucket:
        mapping[str(code).strip()] = str(bucket).strip()

for row in range(4, 15):
    code = ws.cell(row, 3).value
    bucket = mapping.get(str(code).strip()) if code else None
    if bucket:
        ws.cell(row, 6, bucket)

ws['I3'] = '=SUMIF(C4:C14,"M-*",D4:D14)'
ws['I4'] = '=SUMIF(C4:C14,"O-*",D4:D14)'
ws['I5'] = '=SUM(I3:I4)'

wb.save(out)
print('wrote', out)
PY
