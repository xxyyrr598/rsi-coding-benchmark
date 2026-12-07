#!/bin/bash
# Reference solution: replace the TODO placeholder with a grounded executive
# summary built from the context notes.
set -euo pipefail

SRC="/root/word_007_summary_generation_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/word_007_summary_generation_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

from docx import Document

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)

SUMMARY = (
    'The Store 2 shutdown schedule was moved twice in one week, and the vendor '
    'paperwork is still incomplete, so the installation timeline remains at '
    'risk. Each site needs a single named owner confirmed by tomorrow, and '
    'finance will only release overtime once the schedule risk is documented '
    'clearly.'
)

for para in doc.paragraphs:
    if para.text.strip().startswith('[TODO:'):
        runs = list(para.runs)
        if runs:
            runs[0].text = SUMMARY
            for run in runs[1:]:
                run.text = ''
        else:
            para.add_run(SUMMARY)

doc.save(out)
print("wrote", out)
PY
