#!/bin/bash
# Reference solution: reorder the report sections into the logical sequence
# Executive Summary -> Findings -> Next Steps -> Appendix Materials, keeping each
# heading with its own content block.
set -euo pipefail

SRC="/root/word_006_section_reorder_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/word_006_section_reorder_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys
from docx import Document

ORDER = ['Executive Summary', 'Findings', 'Next Steps', 'Appendix Materials']

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)
body = doc.element.body
children = list(body)


def text_of(el):
    if not el.tag.endswith('}p'):
        return ''
    return ''.join(n.text or '' for n in el.iter() if n.tag.endswith('}t')).strip()


heads = {}
for i, el in enumerate(children):
    t = text_of(el)
    for key in ORDER:
        if t.endswith(key) and key not in heads:
            heads[key] = i

starts = sorted(heads.values())
blocks = []
for i, s in enumerate(starts):
    e = starts[i + 1] if i + 1 < len(starts) else len(children)
    blocks.append(children[s:e])

by_key = {}
for blk in blocks:
    t = text_of(blk[0])
    for key in ORDER:
        if t.endswith(key):
            by_key[key] = blk

for blk in blocks:
    for el in blk:
        if el.getparent() is body:
            body.remove(el)

for key in ORDER:
    for el in by_key[key]:
        body.append(el)

doc.save(out)
print("wrote", out)
PY
