#!/bin/bash
# Reference solution: drop the blank opening page (leading empty paragraphs and
# the page break) and generate the two prefixed profile lines under the name.
set -euo pipefail

SRC="/root/wordc_007_delete_blank_page_and_generate_profile_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/wordc_007_delete_blank_page_and_generate_profile_seed.docx"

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

leading = []
for para in doc.paragraphs:
    if para.text.strip():
        break
    leading.append(para)
for para in leading:
    parent = para._p.getparent()
    if parent is not None:
        parent.remove(para._p)

name_p = doc.paragraphs[0]._p

for br in list(name_p.iter(qn('w:br'))):
    if br.get(qn('w:type')) == 'page':
        br.getparent().remove(br)

PROFILE = [
    'Commissioning: led commissioning of plant utilities and controls upgrades '
    'across three manufacturing sites, keeping handover dates on plan.',
    'Vendor coordination: managed vendor schedules, warranty claims and quality '
    'inspections to keep suppliers aligned with site priorities.',
]

anchor = name_p
for line in PROFILE:
    new_p = copy.deepcopy(name_p)
    for child in list(new_p):
        if not child.tag.endswith('}pPr'):
            new_p.remove(child)
    anchor.addnext(new_p)
    anchor = new_p
    for p in doc.paragraphs:
        if p._p is new_p:
            p.text = ''
            p.add_run(line)
            break

doc.save(out)
print("wrote", out)
PY
