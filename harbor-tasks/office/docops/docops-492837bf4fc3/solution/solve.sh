#!/bin/bash
# Reference solution: fill the cover table with the approved shutdown date and
# action owner, and highlight the two supporting evidence lines in the body.
set -euo pipefail

SRC="/root/wordc_005_extract_fields_into_cover_table_and_highlight_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/wordc_005_extract_fields_into_cover_table_and_highlight_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys
from docx import Document
from docx.enum.text import WD_COLOR_INDEX

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)

table = doc.tables[0]
table.cell(1, 1).text = "28 June 2026"
table.cell(2, 1).text = "Elena Park"

EVIDENCE = [
    "Final approved shutdown date: 28 June 2026.",
    "Final action owner for the vendor contact list: Elena Park.",
]

for text in EVIDENCE:
    for para in doc.paragraphs:
        if para.text.strip() == text:
            if not para.runs:
                para.add_run(text)
            for run in para.runs:
                run.font.highlight_color = WD_COLOR_INDEX.YELLOW
            break

doc.save(out)
print("wrote", out)
PY
