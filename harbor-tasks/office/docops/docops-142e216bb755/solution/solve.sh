#!/bin/bash
# Reference solution: apply one blue theme (tab colour plus title and header
# fills) to every sheet without touching any values.
set -euo pipefail

SRC="/root/excel_011_theme_transfer_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excel_011_theme_transfer_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

import openpyxl
from openpyxl.styles import PatternFill

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)

TAB = 'FF1F4E79'
TITLE = PatternFill(fill_type='solid', start_color='FF1F4E79', end_color='FF1F4E79')
HEADER = PatternFill(fill_type='solid', start_color='FF2E75B6', end_color='FF2E75B6')

for ws in wb:
    ws.sheet_properties.tabColor = TAB
    ws['A1'].fill = TITLE
    ws['A3'].fill = HEADER

wb.save(out)
print('themed', wb.sheetnames)
PY
