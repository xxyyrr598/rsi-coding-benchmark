#!/bin/bash
# Reference solution: restart the subsection lettering at "a" under Section 2,
# update the typed TOC entry, and make every heading level style-consistent.
set -euo pipefail

SRC="/root/word_001_engineering_report_toc_hierarchy_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/word_001_engineering_report_toc_hierarchy_seed.docx"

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


def by_text(text):
    for p in doc.paragraphs:
        if p.text.strip() == text:
            return p
    raise SystemExit(f'missing paragraph: {text!r}')


# 1) restart the subsection lettering under Section 2
body = by_text('c. Isolation logic')
for run in body.runs:
    if 'c. Isolation logic' in run.text:
        run.text = run.text.replace('c. Isolation logic', 'a. Isolation logic')
if 'c. Isolation logic' in body.text:
    body.text = body.text.replace('c. Isolation logic', 'a. Isolation logic')

# 2) fix the manually typed TOC entry
toc = by_text('c. Isolation logic\t4')
for run in toc.runs:
    if 'c. Isolation logic' in run.text:
        run.text = run.text.replace('c. Isolation logic', 'a. Isolation logic')
if 'c. Isolation logic' in toc.text:
    toc.text = toc.text.replace('c. Isolation logic', 'a. Isolation logic')


# 3) make each heading level style-consistent
def harmonize(reference_text, target_texts):
    ref = by_text(reference_text)
    ref_pPr = ref._p.find(qn('w:pPr'))
    ref_rPr = None
    if ref.runs:
        ref_rPr = ref.runs[0]._r.find(qn('w:rPr'))
    for text in target_texts:
        target = by_text(text)
        old = target._p.find(qn('w:pPr'))
        if ref_pPr is not None:
            new = copy.deepcopy(ref_pPr)
            if old is not None:
                target._p.replace(old, new)
            else:
                target._p.insert(0, new)
        elif old is not None:
            target._p.remove(old)
        for run in target.runs:
            r_old = run._r.find(qn('w:rPr'))
            if ref_rPr is not None:
                new = copy.deepcopy(ref_rPr)
                if r_old is not None:
                    run._r.replace(r_old, new)
                else:
                    run._r.insert(0, new)
            elif r_old is not None:
                run._r.remove(r_old)


harmonize('A. Project Context', ['B.Retrofit Scope', 'Appendix - Vendor Matrix'])
harmonize('I. Site Conditions', ['I. Mechanical scope', 'II. Controls scope'])
harmonize('1. Existing Boiler Room', ['2. Temporary bypass plan'])
harmonize('a. Ventilation constraints', ['b. Access path', 'a. Isolation logic'])

doc.save(out)
print("wrote", out)
PY
