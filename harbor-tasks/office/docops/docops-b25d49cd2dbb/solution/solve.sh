#!/bin/bash
# Reference solution: put the three images on one balanced row by giving every
# inline shape the same width and height (text is untouched).
set -euo pipefail

SRC="/root/word_010_image_layout_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/word_010_image_layout_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys
from docx import Document
from docx.shared import Emu

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)

shapes = list(doc.inline_shapes)
if not shapes:
    raise SystemExit("no inline shapes found")

width = min(s.width for s in shapes)
height = min(s.height for s in shapes)
for shape in shapes:
    shape.width = Emu(int(width))
    shape.height = Emu(int(height))

doc.save(out)
print("wrote", out, "shapes:", len(shapes), "size:", width, height)
PY
