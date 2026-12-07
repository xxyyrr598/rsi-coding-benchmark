#!/bin/bash
# Reference solution: indent the detail lines one level under their workstream.
set -euo pipefail

SRC="/root/ppt_012_outline_hierarchy_seed.pptx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/ppt_012_outline_hierarchy_seed.pptx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

from pptx import Presentation

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
prs = Presentation(out)

NEST = {'Site Readiness', 'confirm vendor contact list', 'Drain reroute', 'panel cleanup'}

for slide in prs.slides:
    for shape in slide.shapes:
        if not getattr(shape, 'has_text_frame', False):
            continue
        for para in shape.text_frame.paragraphs:
            text = ''.join(r.text for r in para.runs).strip()
            if text in NEST:
                para.level = 1

prs.save(out)
print('wrote', out)
PY
