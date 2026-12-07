#!/bin/bash
# Reference solution: insert an empty Owner column between Milestone and
# Due Date on the slide table, preserving the existing cell contents.
set -euo pipefail

SRC="/root/ppt_005_table_structure_seed.pptx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/ppt_005_table_structure_seed.pptx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import copy
import shutil
import sys
from pptx import Presentation
from pptx.oxml.ns import qn

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
prs = Presentation(out)

slide = prs.slides[0]
table_shape = next(s for s in slide.shapes if s.has_table)
table = table_shape.table
tbl = table._tbl

grid = tbl.find(qn('a:tblGrid'))
cols = grid.findall(qn('a:gridCol'))
grid.insert(list(grid).index(cols[1]), copy.deepcopy(cols[1]))

for tr in tbl.findall(qn('a:tr')):
    tcs = tr.findall(qn('a:tc'))
    proto = tcs[1]
    new_tc = copy.deepcopy(proto)
    for p in new_tc.findall(f'.//{qn("a:p")}'):
        for r in p.findall(qn('a:r')):
            p.remove(r)
    tcs[1].addprevious(new_tc)

table.cell(0, 1).text = 'Owner'

prs.save(out)
print("wrote", out, [table.cell(0, c).text for c in range(len(table.columns))])
PY
