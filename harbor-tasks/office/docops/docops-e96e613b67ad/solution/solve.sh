#!/bin/bash
# Reference solution: put the three workstream cards on one horizontal line with
# even spacing.
set -euo pipefail

SRC="/root/ppt_002_alignment_layout_seed.pptx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/ppt_002_alignment_layout_seed.pptx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys
from pptx import Presentation
from pptx.util import Emu

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
prs = Presentation(out)

slide = prs.slides[0]
boxes = [slide.shapes[1], slide.shapes[2], slide.shapes[3]]
top = min(int(s.top) for s in boxes)
lefts = sorted(int(s.left) for s in boxes)
gap = 250000
x = lefts[0]
ordered = sorted(boxes, key=lambda s: int(s.left))
for shape in ordered:
    shape.top = Emu(top)
    shape.left = Emu(x)
    x += int(shape.width) + gap

prs.save(out)
print("wrote", out)
PY
