#!/bin/bash
# Reference solution: repair the subsection label so the bypass plan restarts at
# "a.", then unify the style of same-level headings and body paragraphs.
set -euo pipefail

SRC="/root/wordc_001_repair_hierarchy_and_standardize_styles_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/wordc_001_repair_hierarchy_and_standardize_styles_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import copy
import shutil
import sys
from docx import Document
from docx.oxml.ns import qn

TOP = ['A. Project Context', 'B. Retrofit Scope', 'Appendix - Vendor Matrix']
SECOND = ['I. Site Conditions', 'I. Mechanical scope', 'II. Controls scope']
BODY = [
    'Existing boiler room paragraph with uneven spacing and formatting.',
    'Ventilation notes use one body format.',
    'Access path notes use another body format.',
    'Mechanical scope body paragraph.',
]
OLD = 'c. Isolation logic'
NEW = 'a. Isolation logic'

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)


def find(text):
    for p in doc.paragraphs:
        if p.text.strip() == text:
            return p
    return None


def set_text(paragraph, text):
    runs = paragraph.runs
    if not runs:
        paragraph.add_run(text)
        return
    runs[0].text = text
    for r in runs[1:]:
        r.text = ''


def copy_rpr(target, template_run):
    src_rpr = template_run.find(qn('w:rPr'))
    for r in target.findall(qn('w:r')):
        old = r.find(qn('w:rPr'))
        if old is not None:
            r.remove(old)
        if src_rpr is not None:
            r.insert(0, copy.deepcopy(src_rpr))


def first_run(paragraph):
    for r in paragraph._p.findall(qn('w:r')):
        if r.find(qn('w:t')) is not None:
            return r
    runs = paragraph._p.findall(qn('w:r'))
    return runs[0] if runs else None


# 1) repair the hierarchy label
para = find(OLD)
if para is not None:
    template_run = first_run(para)
    set_text(para, NEW)
    if template_run is not None:
        copy_rpr(para._p, template_run)

# 2) standardise same-level headings and body paragraphs
for group in (TOP, SECOND, BODY):
    template = find(group[0])
    if template is None:
        continue
    template_run = first_run(template)
    for text in group[1:]:
        target = find(text)
        if target is not None and template_run is not None:
            copy_rpr(target._p, template_run)

doc.save(out)
print("wrote", out)
PY
