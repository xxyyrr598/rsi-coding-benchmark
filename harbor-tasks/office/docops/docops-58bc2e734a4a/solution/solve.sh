#!/bin/bash
# Reference solution: insert an empty Status column between Owner and Due Date,
# leaving every existing row untouched.
set -euo pipefail

SRC="/root/word_012_table_structure_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/word_012_table_structure_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import copy
import shutil
import sys
from docx import Document

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)

table = doc.tables[0]
for row in table.rows:
    cells = row._tr.tc_lst
    prototype = cells[1]          # "Owner" column cell as the clone source
    new_tc = copy.deepcopy(prototype)
    # blank the cloned cell
    for p in new_tc.findall('.//{http://schemas.openxmlformats.org/wordprocessingml/2006/main}p'):
        for t in p.findall('{http://schemas.openxmlformats.org/wordprocessingml/2006/main}r'):
            p.remove(t)
    cells[1].addnext(new_tc)

# header label
table.cell(0, 2).text = "Status"

doc.save(out)
print("wrote", out)
PY
