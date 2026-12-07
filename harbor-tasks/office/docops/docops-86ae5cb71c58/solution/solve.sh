#!/bin/bash
# Reference solution: add a lookup formula that returns the last non-blank
# monthly value for the selected year and product.
set -euo pipefail

SRC="/root/excel_002_last_nonblank_lookup_seed.xlsx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/excel_002_last_nonblank_lookup_seed.xlsx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

import openpyxl

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
wb = openpyxl.load_workbook(out)
ws = wb['Selector']

# row 5 holds the 2025 headers ("Alpha"/"Beta"/"Gamma"/"Delta"), row 6 the values
ws['B4'] = (
    "=LOOKUP(2,1/(('Monthly Data'!$D$5:$U$5=$B$2)*('Monthly Data'!$D$6:$U$6<>\"\")"
    "*('Monthly Data'!$D$5:$U$5<>\"\")),'Monthly Data'!$D$6:$U$6)"
)
# keep the selected year referenced so the formula stays year-driven
ws['B4'] = f"=IF('Monthly Data'!$B$5=$B$1,{ws['B4'].value[1:]}"
ws['B4'] = ws['B4'].value + ',"")'

wb.save(out)
print('B4 =', ws['B4'].value)
PY
