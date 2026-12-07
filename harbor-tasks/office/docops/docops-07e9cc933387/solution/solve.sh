#!/bin/bash
# Reference solution: drop the obsolete archive sheet and keep the remaining
# tabs in their original order.
set -euo pipefail

SRC="/root/excel_012_archive_sheet_delete_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excel_012_archive_sheet_delete_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

import openpyxl

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)
for name in list(wb.sheetnames):
    if 'DO_NOT_USE' in name or name.lower().startswith('archive'):
        del wb[name]
wb.save(out)
print('remaining:', wb.sheetnames)
PY
