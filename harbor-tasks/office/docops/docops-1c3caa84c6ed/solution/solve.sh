#!/bin/bash
# Reference solution: replace the TODO placeholder on slide 2 with three concise
# risk bullets derived from slide 1.
set -euo pipefail

SRC="/root/ppt_001_generate_risk_points_seed.pptx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/ppt_001_generate_risk_points_seed.pptx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys
from pptx import Presentation

BULLETS = [
    "Risk: delivery delay could slip the programme dates.",
    "Paperwork and documentation for the variation order remains outstanding.",
    "Finance approval of the recovery plan is still pending.",
]

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
prs = Presentation(out)

slide = prs.slides[1]
target = None
for shape in slide.shapes:
    if getattr(shape, 'has_text_frame', False) and 'TODO' in getattr(shape, 'text', ''):
        target = shape
        break
if target is None:
    for shape in slide.shapes:
        if getattr(shape, 'has_text_frame', False) and getattr(shape, 'text', '').strip():
            target = shape
            break
if target is None:
    print("no text shape on slide 2")
else:
    tf = target.text_frame
    tf.text = BULLETS[0]
    for b in BULLETS[1:]:
        tf.add_paragraph().text = b

prs.save(out)
print("wrote", out)
PY
