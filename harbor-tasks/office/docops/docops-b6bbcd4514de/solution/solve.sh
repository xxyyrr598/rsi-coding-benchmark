#!/bin/bash
# Reference solution: rewrite the blunt opening and the impatient ask in a
# professional tone, leaving every other paragraph untouched.
set -euo pipefail

SRC="/root/word_003_client_letter_editing_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/word_003_client_letter_editing_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys

from docx import Document

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)


def set_text(para, text):
    runs = list(para.runs)
    if not runs:
        para.add_run(text)
        return
    runs[0].text = text
    for run in runs[1:]:
        run.text = ''


paras = doc.paragraphs
set_text(
    paras[5],
    'I am following up on the documentation package for the refrigeration '
    'retrofit rollout, since the signed variation order, updated install '
    'calendar and final store list have not yet reached us.',
)
set_text(
    paras[9],
    'Could you please send the completed package with the corrected files today '
    'so our operations team can confirm the May installation slot?',
)
doc.save(out)
print("wrote", out)
PY
