#!/bin/bash
# Reference solution: publish the minutes by replacing every placeholder under
# the locked headings, adding the Publication Controls block, filling the
# status and attendance tables, and highlighting the exception note.
set -euo pipefail

SRC="/root/wordxr_001_publish_minutes_from_agenda_attendance_and_motion_log_seed.docx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/wordxr_001_publish_minutes_from_agenda_attendance_and_motion_log_seed.docx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import copy
import shutil
import sys

from docx import Document
from docx.enum.text import WD_BREAK, WD_COLOR_INDEX
from docx.oxml.ns import qn

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
doc = Document(out)

paras = doc.paragraphs
anchor = paras[3]._p          # 'Reference body style anchor.'
h_exc = paras[10]._p          # 'Exception Watch' heading
p_call, p_lic, p_action, p_exc = paras[5]._p, paras[7]._p, paras[9]._p, paras[11]._p


def make_body(text):
    p = copy.deepcopy(anchor)
    runs = p.findall(qn('w:r'))
    keep = runs[0]
    for child in list(p):
        if child is not keep and not child.tag.endswith('}pPr'):
            p.remove(child)
    for t in keep.findall(qn('w:t')):
        keep.remove(t)
    t = keep.makeelement(qn('w:t'), {})
    t.text = text
    t.set(qn('xml:space'), 'preserve')
    keep.append(t)
    return p


def replace(target, text):
    new = make_body(text)
    target.addprevious(new)
    target.getparent().remove(target)
    return new


replace(p_call, 'Meeting called to order using the published agenda.')
replace(p_lic, 'Three pending licenses were renewed without objection.')
action_p = replace(p_action, 'Staff will circulate the updated FAQ draft by February 14, 2025.')

# Publication Controls block (Heading 2) right after the Action Log content
pub_head = copy.deepcopy(h_exc)
pstyle = pub_head.find(qn('w:pPr')).find(qn('w:pStyle'))
pstyle.set(qn('w:val'), 'Heading2')
h_runs = pub_head.findall('.//' + qn('w:r'))
h_runs[0].find(qn('w:t')).text = 'Publication Controls'
for r in h_runs[1:]:
    r.getparent().remove(r)

action_p.addnext(pub_head)
pub1 = make_body('Do not post until the attendance page is complete.')
pub_head.addnext(pub1)
pub2 = make_body('Keep the posting-copy header and footer unchanged.')
pub1.addnext(pub2)

# Exception Watch content, highlighted, with a page break before Attendance
exc_text = 'Remove the internal speaker-prep note before uploading the posting copy.'
exc_p = replace(p_exc, exc_text)
exc_para = None
for para in doc.paragraphs:
    if para._p is exc_p:
        exc_para = para
        break
for run in exc_para.runs:
    run.font.highlight_color = WD_COLOR_INDEX.YELLOW
exc_para.add_run().add_break(WD_BREAK.PAGE)

# status table
t0 = doc.tables[0]
VALUES = [
    ('Meeting Status', 'Final'),
    ('Chair', 'Dr. Karen Holt'),
    ('Posting Date', '2025-02-14'),
]
for row, (label, value) in zip(t0.rows, VALUES):
    assert row.cells[0].text.strip() == label, row.cells[0].text
    cell = row.cells[1]
    for p in cell.paragraphs[1:]:
        p._p.getparent().remove(p._p)
    para = cell.paragraphs[0]
    if para.runs:
        para.runs[0].text = value
        for extra in list(para.runs)[1:]:
            extra._r.getparent().remove(extra._r)
    else:
        para.add_run(value)

# attendance table
t1 = doc.tables[1]
ATTEND = [
    ('Chair', 'Dr. Karen Holt'),
    ('Member A', 'Eli Monroe'),
    ('Member B', 'Priya Singh'),
]
for row, (role, name) in zip(t1.rows[1:], ATTEND):
    for cell, value in zip(row.cells, (role, name)):
        for p in cell.paragraphs[1:]:
            p._p.getparent().remove(p._p)
        para = cell.paragraphs[0]
        if para.runs:
            para.runs[0].text = value
            for extra in list(para.runs)[1:]:
                extra._r.getparent().remove(extra._r)
        else:
            para.add_run(value)

doc.save(out)
print("wrote", out)
PY
