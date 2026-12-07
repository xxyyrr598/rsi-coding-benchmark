#!/bin/bash
# Reference solution: reorder the tabs and apply one blue review theme.
set -euo pipefail

SRC="/root/excelc_008_reorder_tabs_and_apply_review_theme_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excelc_008_reorder_tabs_and_apply_review_theme_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

import openpyxl
from openpyxl.styles import PatternFill

ORDER = ['Cover', 'Metrics', 'Risks', 'Notes']

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)
wb._sheets = [wb[name] for name in ORDER]

fill = PatternFill(fill_type='solid', start_color='FF1F4E79', end_color='FF1F4E79')
for name in ORDER:
    ws = wb[name]
    ws['A1'].fill = fill
    ws.sheet_properties.tabColor = 'FF1F4E79'

wb.save(out)
print('order:', wb.sheetnames)
PY
