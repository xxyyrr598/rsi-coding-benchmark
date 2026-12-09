#!/bin/bash
# Reference solution: drop the leading blank page by removing the page breaks that
# appear before the resume content, leaving the text untouched.
set -euo pipefail

SRC="/root/word_002_resume_blank_first_page_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/word_002_resume_blank_first_page_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys
from docx import Document
from docx.oxml.ns import qn

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)

# remove every empty paragraph that precedes the first non-empty one
leading = []
for para in doc.paragraphs:
    if para.text.strip():
        break
    leading.append(para)

for para in leading:
    parent = para._p.getparent()
    if parent is not None:
        parent.remove(para._p)

doc.save(out)
print("wrote", out)
PY
