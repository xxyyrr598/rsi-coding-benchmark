#!/bin/bash
# Reference solution: center-align the first paragraph (the document heading).
set -euo pipefail

python3 - <<'PY'
from docx import Document
from docx.enum.text import WD_ALIGN_PARAGRAPH

path = '/home/user/Desktop/Constitution_Template_With_Guidelines.docx'
doc = Document(path)
doc.paragraphs[0].alignment = WD_ALIGN_PARAGRAPH.CENTER
doc.save(path)
print('centered:', doc.paragraphs[0].text[:40])
PY
