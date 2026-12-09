#!/bin/bash
# Reference solution: create a "formatted" copy of the "unformatted" sheet, fill
# the top-header cells with sky blue and center every data cell horizontally.
set -euo pipefail

python3 - <<'PY'
import openpyxl
from openpyxl.styles import Alignment, PatternFill

path = '/workspace/respondent_counts.xlsx'
SPREADSHEET = 'formatted'
SOURCE = 'unformatted'

MODIFY = ["A3", "B3", "B5", "C3", "C4", "D4", "D5", "E5", "F3", "F4", "G4",
          "G5", "H5", "I3", "I4", "J4", "J5", "K5"]

wb = openpyxl.load_workbook(path)
src = wb[SOURCE]
if SPREADSHEET in wb.sheetnames:
    del wb[SPREADSHEET]

ws = wb.copy_worksheet(src)
ws.title = SPREADSHEET

sky = PatternFill(fill_type='solid', start_color='FF87CEEB', end_color='FF87CEEB')
for ref in MODIFY:
    ws[ref].fill = sky

centered = Alignment(horizontal='center')
for row in ws.iter_rows(min_row=3, max_col=11):
    for cell in row:
        if cell.value is not None and cell.value != '':
            cell.alignment = centered

wb.save(path)
print('wrote', path)
PY
