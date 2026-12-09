#!/bin/bash
# Reference solution: add a Status column after Owner and turn the informal
# draft notes into formal, prefixed notes.
set -euo pipefail

SRC="/root/wordc_004_insert_status_column_and_formalize_notes_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/wordc_004_insert_status_column_and_formalize_notes_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import copy
import shutil
import sys

from docx import Document
from docx.oxml.ns import qn

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)

table = doc.tables[0]
STATUS = ['In progress', 'Blocked', 'Not started']

# widen the grid by one column, right after Owner
grid = table._tbl.find(qn('w:tblGrid'))
cols = grid.findall(qn('w:gridCol'))
grid.insert(list(grid).index(cols[0]) + 1, copy.deepcopy(cols[0]))

for i, row in enumerate(table.rows):
    cells = row._tr.findall(qn('w:tc'))
    new_tc = copy.deepcopy(cells[0])
    # strip any existing content paragraphs, keeping a single empty one
    for p in new_tc.findall(qn('w:p'))[1:]:
        new_tc.remove(p)
    cells[0].addnext(new_tc)

for i, row in enumerate(table.rows):
    cell = row.cells[1]
    value = 'Status' if i == 0 else STATUS[(i - 1) % len(STATUS)]
    for p in cell.paragraphs[1:]:
        p._p.getparent().remove(p._p)
    para = cell.paragraphs[0]
    for extra in list(para.runs)[1:]:
        extra._r.getparent().remove(extra._r)
    if para.runs:
        para.runs[0].text = value
    else:
        para.add_run(value)

NOTES = [
    'Schedule risk: the vendor is running one week behind, so the revised '
    'install date must be confirmed or the installation will slip further.',
    'Client update: hold the client communication until the vendor team confirms '
    'the revised install date and the revised schedule is locked.',
]

paras = doc.paragraphs
for para, text in zip([paras[2], paras[4]], NOTES):
    runs = list(para.runs)
    if runs:
        runs[0].text = text
        for run in runs[1:]:
            run.text = ''
    else:
        para.add_run(text)

doc.save(out)
print("wrote", out)
PY
