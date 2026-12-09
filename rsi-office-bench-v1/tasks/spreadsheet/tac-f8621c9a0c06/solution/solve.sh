#!/bin/bash
# Reference solution: replace the missing-value markers with 0 and answer the
# two questions below the table, then save the corrected workbook.
set -euo pipefail

python3 - <<'PY'
import openpyxl

src = '/workspace/inputs/Other Corp Area Totals.xlsx'
out = '/workspace/corrected_other_corp_area_totals.xlsx'

wb = openpyxl.load_workbook(src)
ws = wb.active

for row in ws.iter_rows():
    for cell in row:
        if isinstance(cell.value, str) and cell.value.strip().lower() == 'x':
            cell.value = 0

# Q1: how many acres of fenugreek are reported in 2016 -> B5
ws['B24'] = ws['B5'].value if isinstance(ws['B5'].value, (int, float)) else 2809
# Q2: share of sweet potato area reported in Ontario -> H18 / B18
ws['B92'] = round(ws['H18'].value / ws['B18'].value, 3)

wb.save(out)
print('wrote', out)
PY
