#!/bin/bash
# Reference solution: apply one blue fill theme to every content card.
set -euo pipefail

SRC="/root/ppt_003_theme_transfer_seed.pptx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/ppt_003_theme_transfer_seed.pptx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys
from pptx import Presentation
from pptx.dml.color import RGBColor

BLUE = RGBColor(0x1F, 0x4E, 0x79)

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
prs = Presentation(out)

for slide in prs.slides:
    if len(slide.shapes) < 2:
        continue
    card = slide.shapes[1]
    card.fill.solid()
    card.fill.fore_color.rgb = BLUE

prs.save(out)
print("wrote", out)
PY
