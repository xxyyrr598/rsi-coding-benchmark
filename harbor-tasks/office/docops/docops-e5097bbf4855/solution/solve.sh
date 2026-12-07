#!/bin/bash
# Reference solution: fill every row whose Risk Score is >= 85 with a warning
# colour, leaving all cell values untouched.
set -euo pipefail

SRC="/root/excel_003_risk_highlighting_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excel_003_risk_highlighting_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

import openpyxl
from openpyxl.styles import PatternFill

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)
ws = wb['Tracker']

fill = PatternFill(fill_type='solid', start_color='FFFFC7CE', end_color='FFFFC7CE')
for row in ws.iter_rows(min_row=3, max_row=ws.max_row, max_col=6):
    score = row[4].value
    if isinstance(score, (int, float)) and score >= 85:
        for cell in row:
            cell.fill = fill

wb.save(out)
print('wrote', out)
PY
