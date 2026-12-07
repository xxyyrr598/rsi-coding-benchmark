#!/bin/bash
# Reference solution: reorder the top-level sections to
#   Executive Summary -> Findings -> Next Steps -> Appendix
# and apply one blue colour to every top-level section heading.
set -euo pipefail

SRC="/root/wordc_008_reorder_sections_and_apply_blue_heading_theme_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/wordc_008_reorder_sections_and_apply_blue_heading_theme_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys
from docx import Document
from docx.shared import RGBColor

src, out = sys.argv[1], sys.argv[2]
ORDER = ["Executive Summary", "Findings", "Next Steps", "Appendix"]
BLUE = RGBColor(0x1F, 0x4E, 0x79)

shutil.copyfile(src, out)
doc = Document(out)
body = doc.element.body
children = list(body)

# locate the heading paragraphs (by exact text) in document order
positions = {}
for idx, el in enumerate(children):
    if el.tag.endswith('}p'):
        text = ''.join(node.text or '' for node in el.iter() if node.tag.endswith('}t')).strip()
        if text in ORDER and text not in positions:
            positions[text] = idx

if len(positions) != len(ORDER):
    raise SystemExit(f"missing headings: {[h for h in ORDER if h not in positions]}")

ordered = sorted(positions.values())
blocks = []          # (heading_text, [elements])
preamble = children[:ordered[0]]
for i, start in enumerate(ordered):
    end = ordered[i + 1] if i + 1 < len(ordered) else len(children)
    blocks.append((children[start], children[start:end]))

by_text = {}
for heading, elems in blocks:
    text = ''.join(node.text or '' for node in heading.iter() if node.tag.endswith('}t')).strip()
    by_text[text] = elems

for heading, _ in blocks:
    body.remove(heading) if heading in list(body) else None
for _, elems in blocks:
    for el in elems[1:]:
        if el.getparent() is body:
            body.remove(el)

for el in preamble:
    pass  # stays in place

for text in ORDER:
    for el in by_text[text]:
        body.append(el)

# blue theme colour on every top-level heading run
for para in doc.paragraphs:
    if para.text.strip() in ORDER:
        for run in para.runs:
            run.font.color.rgb = BLUE
        if not para.runs:
            para.add_run().font.color.rgb = BLUE

doc.save(out)
print("wrote", out)
PY
