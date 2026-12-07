#!/bin/bash
# Reference solution: add an Executive Summary sheet with three bullets that
# summarise the dominant themes in the incident log.
set -euo pipefail

SRC="/root/excel_006_summary_generation_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excel_006_summary_generation_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

import openpyxl

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)

if 'Executive Summary' in wb.sheetnames:
    del wb['Executive Summary']
ws = wb.create_sheet('Executive Summary')

BULLETS = [
    'Schedule: shutdown windows changed after labour was booked and one install date slipped by five days.',
    'Paperwork: variation orders and drawing revisions were missing or unlogged at dispatch.',
    'Vendor and comms: a commissioning engineer was unavailable and the updated contact list was never circulated.',
]
ws['A1'] = 'Executive Summary'
for i, bullet in enumerate(BULLETS, start=2):
    ws.cell(row=i, column=1, value=bullet)

wb.save(out)
print('wrote', out)
PY
