#!/bin/bash
# Reference solution: copy the body-row cell styling from the exemplar row to
# every data row, without touching values.
set -euo pipefail

SRC="/root/excel_009_body_style_consistency_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excel_009_body_style_consistency_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import copy
import shutil
import sys

import openpyxl

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)
ws = wb['Hiring Tracker']

for col in range(1, 5):
    exemplar = ws.cell(row=4, column=col)
    for row in range(5, 11):
        target = ws.cell(row=row, column=col)
        target._style = copy.copy(exemplar._style)

wb.save(out)
print('wrote', out)
PY
