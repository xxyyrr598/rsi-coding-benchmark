#!/bin/bash
# Reference solution: switch the sheet to landscape, fit it to one page wide and
# repeat the header rows when printing.
set -euo pipefail

SRC="/root/excel_010_print_layout_control_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excel_010_print_layout_control_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

import openpyxl

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)
ws = wb['Weekly Plan']

ws.page_setup.orientation = 'landscape'
ws.page_setup.fitToWidth = 1
ws.page_setup.fitToHeight = 0
ws.sheet_properties.pageSetUpPr.fitToPage = True
ws.print_title_rows = '1:2'

wb.save(out)
print('orientation:', ws.page_setup.orientation, 'titles:', ws.print_title_rows)
PY
