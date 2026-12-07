#!/bin/bash
# Reference solution: insert an empty Priority column between Task and Owner on
# both project sheets, keeping every existing row value.
set -euo pipefail

SRC="/root/excel_004_project_sheet_structure_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excel_004_project_sheet_structure_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

import openpyxl

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)

for name in ('Project_A', 'Project_B'):
    ws = wb[name]
    ws.insert_cols(2)
    ws.cell(row=3, column=2, value='Priority')

wb.save(out)
print('wrote', out)
PY
