#!/bin/bash
# Reference solution: delete the old archive sheet and write the cover note.
set -euo pipefail

SRC="/root/excelc_007_delete_archive_and_generate_cover_note_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excelc_007_delete_archive_and_generate_cover_note_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

import openpyxl

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)

for name in list(wb.sheetnames):
    if name.upper().startswith('ARCHIVE'):
        del wb[name]

wb['Cover']['B3'] = (
    'Supplier: the supplier delay continues into the next window.\n'
    'Inspection: the inspection backlog still blocks turnover.'
)

wb.save(out)
print('sheets:', wb.sheetnames)
PY
