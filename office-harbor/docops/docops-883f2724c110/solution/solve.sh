#!/bin/bash
# Reference solution: apply one blue professional theme to the report headings.
set -euo pipefail

SRC="/root/word_011_theme_transfer_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/word_011_theme_transfer_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import copy
import shutil
import sys
from docx import Document
from docx.oxml.ns import qn
from docx.shared import RGBColor

HEADINGS = ['Quarterly Review', 'Budget Snapshot', 'Action Items']
BLUE = RGBColor(0x1F, 0x4E, 0x79)

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)


def find(text):
    for p in doc.paragraphs:
        if p.text.strip() == text:
            return p
    raise SystemExit(f"missing heading: {text}")


def first_run(paragraph):
    for r in paragraph._p.findall(qn('w:r')):
        if r.find(qn('w:t')) is not None:
            return r
    runs = paragraph._p.findall(qn('w:r'))
    return runs[0] if runs else None


template = find(HEADINGS[0])
template_run = first_run(template)
template_rpr = template_run.find(qn('w:rPr')) if template_run is not None else None

for text in HEADINGS:
    para = find(text)
    for r in para._p.findall(qn('w:r')):
        old = r.find(qn('w:rPr'))
        if old is not None:
            r.remove(old)
        if template_rpr is not None:
            r.insert(0, copy.deepcopy(template_rpr))
    for run in para.runs:
        run.font.color.rgb = BLUE
    if not para.runs:
        para.add_run().font.color.rgb = BLUE

doc.save(out)
print("wrote", out)
PY
