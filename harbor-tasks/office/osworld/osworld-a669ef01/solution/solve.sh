#!/bin/bash
# Reference solution: on slide 3 remove the bullet from the continuation line
# and align it with the "Main idea" / "Sub topics" paragraphs.
set -euo pipefail

python3 - <<'PY'
from pptx import Presentation
from pptx.oxml.ns import qn

path = '/home/user/Desktop/Writing-Outlines.pptx'
prs = Presentation(path)
slide = prs.slides[2]

TARGET = 'continuation of the sub topics'
REFERENCE = {'Main idea', 'Sub topics'}

target_para = None
ref_ppr = None
for shape in slide.shapes:
    if not getattr(shape, 'has_text_frame', False):
        continue
    for para in shape.text_frame.paragraphs:
        text = (para.text or '').strip()
        if text == TARGET:
            target_para = para
        elif text in REFERENCE and ref_ppr is None and para._pPr is not None:
            ref_ppr = para._pPr

if target_para is None:
    raise SystemExit('target paragraph not found')

ppr = target_para._p.get_or_add_pPr()
if ref_ppr is not None:
    for attr in ('marL', 'indent'):
        if ref_ppr.get(attr) is not None:
            ppr.set(attr, ref_ppr.get(attr))

# drop any existing bullet definition and declare "no bullet"
for tag in ('a:buChar', 'a:buAutoNum', 'a:buBlip', 'a:buNone'):
    for el in ppr.findall(qn(tag)):
        ppr.remove(el)
ppr.append(ppr.makeelement(qn('a:buNone'), {}))

prs.save(path)
print('aligned continuation line')
PY
