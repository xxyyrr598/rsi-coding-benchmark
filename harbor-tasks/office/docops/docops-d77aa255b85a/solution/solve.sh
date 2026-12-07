#!/bin/bash
# Reference solution: emphasise the key item by making it bold and red.
set -euo pipefail

SRC="/root/ppt_011_highlight_key_item_seed.pptx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/ppt_011_highlight_key_item_seed.pptx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

from pptx import Presentation
from pptx.dml.color import RGBColor

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
prs = Presentation(out)

TARGET = 'commissioning engineer unavailable'
for slide in prs.slides:
    for shape in slide.shapes:
        if not getattr(shape, 'has_text_frame', False):
            continue
        for para in shape.text_frame.paragraphs:
            text = ''.join(r.text for r in para.runs)
            if TARGET in text.lower():
                for run in para.runs:
                    if run.text.strip():
                        run.font.bold = True
                        run.font.color.rgb = RGBColor(0xC0, 0x00, 0x00)

prs.save(out)
print('wrote', out)
PY
