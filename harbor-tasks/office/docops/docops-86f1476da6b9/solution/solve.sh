#!/bin/bash
# Reference solution: complete the MOU purpose/scope/term sections from the
# scope note and term sheet, and fill the partner contact table.
set -euo pipefail

SRC="/root/wordxr_004_mou_template_scope_term_and_contacts_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/wordxr_004_mou_template_scope_term_and_contacts_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

from docx import Document

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)

FILL = {
    2: 'This Memorandum of Understanding (MOU) records the collaboration between '
       'USGS and River District on shared groundwater monitoring, so both '
       'parties work from one agreed baseline.',
    4: 'Shared groundwater monitoring with Quarterly data exchange, followed by '
       'a Joint public summary memo for each reporting cycle.',
    6: 'The MOU starts on July 1, 2025 and ends on June 30, 2026. Renew by '
       'written agreement before the end date if both parties wish to continue.',
    8: 'Each organization designates one primary contact for operational '
       'coordination, listed in the table below.',
}

paras = doc.paragraphs
for idx, text in FILL.items():
    para = paras[idx]
    runs = list(para.runs)
    if runs:
        runs[0].text = text
        for run in runs[1:]:
            run.text = ''
    else:
        para.add_run(text)

ROWS = [
    ['USGS', 'Mia Torres', 'mtorres@usgs.gov'],
    ['River District', 'Avery Grant', 'agrant@riverdistrict.gov'],
]

table = doc.tables[0]
for row, values in zip(table.rows[1:], ROWS):
    for cell, value in zip(row.cells, values):
        for p in cell.paragraphs[1:]:
            p._p.getparent().remove(p._p)
        para = cell.paragraphs[0]
        if para.runs:
            para.runs[0].text = value
            for extra in list(para.runs)[1:]:
                extra._r.getparent().remove(extra._r)
        else:
            para.add_run(value)

doc.save(out)
print("wrote", out)
PY
