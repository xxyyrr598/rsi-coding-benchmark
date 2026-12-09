#!/bin/bash
# Reference solution: insert a Status column after Owner and populate it from
# the status notes above the table.
set -euo pipefail

SRC="/root/wordc_009_insert_status_column_from_notes_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/wordc_009_insert_status_column_from_notes_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import copy
import re
import shutil
import sys

from docx import Document
from docx.oxml.ns import qn

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)

# parse "<action> - Status: <status>" notes
status = {}
for para in doc.paragraphs:
    m = re.match(r'^\s*(.+?)\s*-\s*Status:\s*(.+?)\s*$', para.text)
    if m:
        status[m.group(1).strip()] = m.group(2).strip()

table = doc.tables[0]

grid = table._tbl.find(qn('w:tblGrid'))
cols = grid.findall(qn('w:gridCol'))
grid.insert(list(grid).index(cols[0]) + 1, copy.deepcopy(cols[0]))

for row in table.rows:
    cells = row._tr.findall(qn('w:tc'))
    new_tc = copy.deepcopy(cells[0])
    for p in new_tc.findall(qn('w:p'))[1:]:
        new_tc.remove(p)
    cells[0].addnext(new_tc)

rows = table.rows
for i, row in enumerate(rows):
    cell = row.cells[1]
    if i == 0:
        value = 'Status'
    else:
        value = status.get(row.cells[-1].text.strip(), '')
    for p in cell.paragraphs[1:]:
        p._p.getparent().remove(p._p)
    para = cell.paragraphs[0]
    for extra in list(para.runs)[1:]:
        extra._r.getparent().remove(extra._r)
    if para.runs:
        para.runs[0].text = value
    else:
        para.add_run(value)

doc.save(out)
print("wrote", out)
PY
