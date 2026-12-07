#!/bin/bash
# Reference solution: the "Total Hours" cell is a time value, so multiplying it
# by the hourly rate directly is wrong; convert the duration to a decimal
# number of hours before multiplying and put the result in E3.
set -euo pipefail

python3 - <<'PY'
import openpyxl

path = '/home/user/Multiply_Time_Number.xlsx'
wb = openpyxl.load_workbook(path)
ws = wb['Sheet1']

# D3 holds a formula, so sum the raw duration cells instead
total_hours = 0.0
for ref in ('B3', 'B4', 'B5', 'B6', 'B7'):
    value = ws[ref].value
    if hasattr(value, 'hour'):
        total_hours += value.hour + value.minute / 60 + value.second / 3600
    elif value is not None:
        total_hours += float(value) * 24
rate = ws['F3'].value           # 25

ws['E3'] = round(total_hours * rate, 10)
wb.save(path)
print('E3 =', ws['E3'].value)
PY
