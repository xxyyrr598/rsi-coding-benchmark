#!/bin/bash
# Reference solution: rewrite the blunt vendor line as a neutral status note,
# leaving every other cell untouched.
set -euo pipefail

SRC="/root/excel_008_client_update_editing_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excel_008_client_update_editing_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

import openpyxl

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)
ws = wb['Status Draft']

ws['B8'] = (
    'The vendor has delivered two revisions of the file layout this week and one '
    'delivery is still incomplete, so the delivery dates remain subject to '
    'confirmation until the mappings are revalidated.'
)

wb.save(out)
print('B8 =', ws['B8'].value)
PY
