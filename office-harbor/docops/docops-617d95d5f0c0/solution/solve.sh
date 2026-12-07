#!/bin/bash
# Reference solution: reorder the slides into the requested narrative sequence.
set -euo pipefail

SRC="/root/ppt_004_slide_reorder_seed.pptx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/ppt_004_slide_reorder_seed.pptx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys
from pptx import Presentation

ORDER = ['Executive Summary', 'Root Cause', 'Implementation Plan', 'Appendix']

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
prs = Presentation(out)

sld_id_lst = prs.slides._sldIdLst
entries = list(sld_id_lst)


def title_of(entry):
    slide = prs.slides[list(sld_id_lst).index(entry)]
    return slide.shapes[0].text.strip()


def rank(entry):
    title = title_of(entry)
    for i, key in enumerate(ORDER):
        if key.lower() in title.lower():
            return i
    return len(ORDER)


ordered = sorted(entries, key=rank)
for entry in entries:
    sld_id_lst.remove(entry)
for entry in ordered:
    sld_id_lst.append(entry)

prs.save(out)
print("wrote", out, [s.shapes[0].text.strip() for s in prs.slides])
PY
