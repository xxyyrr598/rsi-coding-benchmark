#!/bin/bash
# Reference solution: group every detail row under its section using the row
# outline levels.
set -euo pipefail

SRC="/root/excel_014_outline_hierarchy_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excel_014_outline_hierarchy_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

import openpyxl

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)
ws = wb['Program Outline']

for row in range(4, ws.max_row + 1):
    kind = ws.cell(row=row, column=1).value
    if not kind:
        continue
    level = 0 if str(kind).strip().lower() == 'section' else 1
    ws.row_dimensions[row].outlineLevel = level

wb.save(out)
print('outline levels:', [(r, ws.row_dimensions[r].outlineLevel) for r in range(4, 13)])
PY
