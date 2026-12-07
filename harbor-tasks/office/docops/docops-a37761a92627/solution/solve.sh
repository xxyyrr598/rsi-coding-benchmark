#!/bin/bash
# Reference solution: replace the vague summary note with a precise one that
# names the conflict between the standard and emergency approval rules.
set -euo pipefail

SRC="/root/wordc_010_reason_and_rewrite_summary_note_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/wordc_010_reason_and_rewrite_summary_note_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

from docx import Document

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)

note = (
    'The two policy statements conflict: standard purchases above $50,000 need '
    'CFO approval, while the emergency exception above $50,000 allows COO '
    'approval only and explicitly skips the CFO sign-off. The summary should '
    'therefore flag that exception to the approval rule rather than describe '
    'timing or routing concerns.'
)

runs = list(doc.paragraphs[4].runs)
if runs:
    runs[0].text = note
    for run in runs[1:]:
        run.text = ''
else:
    doc.paragraphs[4].add_run(note)

doc.save(out)
print("wrote", out)
PY
