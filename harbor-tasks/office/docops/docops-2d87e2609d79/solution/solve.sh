#!/bin/bash
# Reference solution: make every slide share one title/body style and one card
# fill, so the deck looks consistent.
set -euo pipefail

SRC="/root/ppt_010_style_consistency_seed.pptx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/ppt_010_style_consistency_seed.pptx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import copy
import shutil
import sys

from pptx import Presentation

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
prs = Presentation(out)

slides = list(prs.slides)
ref_title = slides[0].shapes[0].text_frame.paragraphs[0]
ref_body = slides[0].shapes[1].text_frame.paragraphs[0]
ref_fill = copy.deepcopy(slides[0].shapes[1].fill._xPr)

def harmonise_paragraph(target, reference):
    """Copy pPr and the first run's rPr from the reference paragraph."""
    src_ppr = reference._p.find(reference._p.pPr.tag) if reference._p.pPr is not None else None
    tgt_ppr = target._p.find(target._p.pPr.tag) if target._p.pPr is not None else None
    if src_ppr is not None:
        new = copy.deepcopy(src_ppr)
        if tgt_ppr is not None:
            target._p.replace(tgt_ppr, new)
        else:
            target._p.insert(0, new)
    ref_runs = reference.runs
    for run in target.runs:
        rpr = run._r.find(run._r.rPr.tag) if run._r.rPr is not None else None
        if ref_runs and ref_runs[0]._r.rPr is not None:
            new = copy.deepcopy(ref_runs[0]._r.rPr)
            if rpr is not None:
                run._r.replace(rpr, new)
            else:
                run._r.insert(0, new)

for slide in slides:
    shapes = list(slide.shapes)
    harmonise_paragraph(shapes[0].text_frame.paragraphs[0], ref_title)
    harmonise_paragraph(shapes[1].text_frame.paragraphs[0], ref_body)
    body = shapes[1]
    xpr = body.fill._xPr
    for child in list(xpr):
        xpr.remove(child)
    for child in copy.deepcopy(ref_fill):
        xpr.append(child)

prs.save(out)
print('wrote', out)
PY
