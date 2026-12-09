#!/bin/bash
# Reference solution: fill one PDF evaluation form per employee from the Excel
# summary sheet.  Text fields get the sheet values; the matching rating cell is
# marked with "√" and every other rating cell in that row is left empty.
set -euo pipefail

XLSX="/home/user/Desktop/Employee Performance Evaluation Summary.xlsx"
TEMPLATE="/home/user/Desktop/review_template.pdf"
OUTDIR="/home/user/Desktop"

python3 - "$XLSX" "$TEMPLATE" "$OUTDIR" <<'PY'
import sys
from datetime import datetime
import openpyxl
from pypdf import PdfReader, PdfWriter

xlsx, template, outdir = sys.argv[1], sys.argv[2], sys.argv[3]

INFO_COLUMNS = [
    ("employee_name", "EMPLOYEE NAME"),
    ("employee_id", "EMPLOYEE ID"),
    ("date_of_current_review", "DATE OF CURRENT REVIEW"),
    ("position_held", "POSITION HELD"),
    ("department", "DEPARTMENT"),
    ("date_of_last_review", "DATE OF LAST REVIEW"),
    ("reviewer_name", "REVIEWER NAME"),
    ("reviewer_title", "REVIEWER TITLE"),
    ("date_submitted", "DATE SUBMITTED"),
]
INFO_WIDGETS = {
    "employee_name": "EMPLOYEE NAMERow1",
    "employee_id": "EMPLOYEE IDRow1",
    "date_of_current_review": "DATE OF CURRENT REVIEWRow1",
    "position_held": "POSITION HELDRow1",
    "department": "DEPARTMENTRow1",
    "date_of_last_review": "DATE OF LAST REVIEWRow1",
    "reviewer_name": "REVIEWER NAMERow1",
    "reviewer_title": "REVIEWER TITLERow1",
    "date_submitted": "DATE SUBMITTEDRow1",
}
RATINGS = [
    "Works to Full Potential", "Quality of Work", "Work Consistency",
    "Communication", "Independent Work", "Takes Initiative", "Group Work",
    "Productivity", "Creativity", "Honesty", "Integrity",
    "Coworker Relations", "Client Relations", "Technical Skills",
    "Dependability", "Punctuality", "Attendance",
]
LEVELS = ["UNSATISFACTORY", "SATISFACTORY", "GOOD", "EXCELLENT"]
MARK = "\u221a"


def fmt(value):
    if isinstance(value, datetime):
        return value.strftime("%Y-%m-%d")
    if value is None:
        return ""
    return str(value).strip()


wb = openpyxl.load_workbook(xlsx, data_only=True)
ws = wb.worksheets[0]
rows = list(ws.iter_rows(values_only=True))
header = [str(h).strip() if h is not None else "" for h in rows[0]]
col = {h: i for i, h in enumerate(header)}

written = []
for row in rows[1:]:
    if not row or row[col["EMPLOYEE NAME"]] in (None, ""):
        continue
    name = str(row[col["EMPLOYEE NAME"]]).strip()

    values = {}
    for key, label in INFO_COLUMNS:
        values[INFO_WIDGETS[key]] = fmt(row[col[label]])

    for characteristic in RATINGS:
        level = str(row[col[characteristic]] or "").strip().upper()
        for candidate in LEVELS:
            field = candidate + characteristic
            values[field] = MARK if candidate == level else ""

    reader = PdfReader(template)
    writer = PdfWriter()
    writer.append(reader)
    for page in writer.pages:
        writer.update_page_form_field_values(page, values, auto_regenerate=False)
    try:
        writer.set_need_appearances_writer(True)
    except Exception:
        pass

    out = f"{outdir}/{name}.pdf"
    with open(out, "wb") as fh:
        writer.write(fh)
    written.append(out)

print("\n".join(written))
PY
