#!/bin/bash
# Reference solution: rewrite the three draft bullets in executive tone while
# keeping the "Draft bullets:" label and the original message slots.
set -euo pipefail

SRC="/root/ppt_008_bullet_editing_seed.pptx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/ppt_008_bullet_editing_seed.pptx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys
from pptx import Presentation

BULLETS = [
    "Paperwork and supporting documentation still require correction.",
    "Corrected files and materials are needed today.",
    "A further delay would require escalation to the steering team.",
]

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
prs = Presentation(out)

target = None
for slide in prs.slides:
    for shape in slide.shapes:
        if getattr(shape, 'has_text_frame', False) and 'Draft bullets:' in getattr(shape, 'text', ''):
            target = shape
            break
    if target is not None:
        break

if target is None:
    raise SystemExit("text box 'Draft bullets:' not found")

tf = target.text_frame
tf.text = "Draft bullets:"
for b in BULLETS:
    tf.add_paragraph().text = b

prs.save(out)
print("wrote", out)
PY
