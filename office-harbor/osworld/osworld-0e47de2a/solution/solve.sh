#!/bin/bash
# Reference solution: add a bottom-left page number to every page's footer.
#
# The footer holds a real PAGE field. A cached field result ("1") is stored
# between the field's separate/end markers so the value is present even before
# the document is repaginated by a word processor.
set -euo pipefail

DOC="/home/user/Desktop/LibreOffice_Open_Source_Word_Processing.docx"

python3 - "$DOC" <<'PY'
import sys
from docx import Document
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml.ns import qn
from docx.oxml import OxmlElement

path = sys.argv[1]
doc = Document(path)

def add_field(paragraph):
    run = paragraph.add_run()
    begin = OxmlElement('w:fldChar'); begin.set(qn('w:fldCharType'), 'begin')
    instr = OxmlElement('w:instrText'); instr.set(qn('xml:space'), 'preserve')
    instr.text = ' PAGE '
    sep = OxmlElement('w:fldChar'); sep.set(qn('w:fldCharType'), 'separate')
    cached = OxmlElement('w:t'); cached.text = '1'
    end = OxmlElement('w:fldChar'); end.set(qn('w:fldCharType'), 'end')
    run._r.append(begin); run._r.append(instr); run._r.append(sep)
    run._r.append(cached); run._r.append(end)

for section in doc.sections:
    footer = section.footer
    footer.is_linked_to_previous = False
    para = footer.paragraphs[0] if footer.paragraphs else footer.add_paragraph()
    para.alignment = WD_ALIGN_PARAGRAPH.LEFT
    add_field(para)

doc.save(path)
print("page number field added to", path)
PY
