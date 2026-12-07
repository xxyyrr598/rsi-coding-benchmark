#!/bin/bash
# Reference solution: highlight exactly the lines explicitly marked Critical.
set -euo pipefail

SRC="/root/word_009_clause_highlighting_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/word_009_clause_highlighting_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import glob
import os
import shutil
import sys
from docx import Document
from docx.enum.text import WD_COLOR_INDEX

src, out = sys.argv[1], sys.argv[2]
if not os.path.exists(src):
    # task dir naming varies; fall back to the only docx next to it
    base = os.path.dirname(src)
    cands = glob.glob(os.path.join(base, "*.docx"))
    if not cands:
        raise SystemExit(f"no input docx found next to {src}")
    src = cands[0]

shutil.copyfile(src, out)
doc = Document(out)

for para in doc.paragraphs:
    text = para.text.strip()
    if text.startswith("Critical:"):
        if not para.runs:
            para.add_run(para.text)
        for run in para.runs:
            run.font.highlight_color = WD_COLOR_INDEX.YELLOW

doc.save(out)
print("wrote", out)
PY
