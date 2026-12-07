#!/bin/bash
# Reference solution: reorder the workbook tabs into the working sequence.
set -euo pipefail

SRC="/root/excel_013_workbook_reorder_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excel_013_workbook_reorder_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

import openpyxl

ORDER = ['Instructions', 'Lookup', 'Detail_Q1', 'Detail_Q2', 'Summary']

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)
wb._sheets = [wb[name] for name in ORDER]
wb.save(out)
print('order:', wb.sheetnames)
PY
