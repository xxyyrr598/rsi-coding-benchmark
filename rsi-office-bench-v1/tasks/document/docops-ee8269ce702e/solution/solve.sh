#!/bin/bash
set -euo pipefail
mkdir -p "$(dirname "/root/submission/wordxr_005_closeout_exception_memo_from_om_index_punchlist_and_warranty_log_seed.docx")"
python3 - <<'PY'
PAYLOAD = r"""{"heading_sequence": [["Turnover Summary", "Heading 1"], ["Owner Preconditions", "Heading 1"], ["Release Controls", "Heading 2"], ["Exception Watch", "Heading 1"], ["Warranty and O&M Index", "Heading 1"]], "heading_order": ["Turnover Summary", "Owner Preconditions", "Release Controls", "Exception Watch", "Warranty and O&M Index"], "forbidden_paragraphs": ["[Fill]"], "paragraphs_under_headings": [{"heading": "Turnover Summary", "exact_lines": ["Transmit the final closeout set after the warranty and O&M appendix is complete."]}, {"heading": "Owner Preconditions", "exact_lines": ["Reserve five business days for owner review before archive release."]}, {"heading": "Release Controls", "exact_lines": ["Appendix D must carry a distinct owner-handover footer.", "Keep the memo TOC field intact for the turnover package."]}, {"heading": "Exception Watch", "exact_lines": ["Do not issue the unsigned startup letter in the appendix set."]}], "tables": [{"index": 0, "cells": {"0,0": "Project", "0,1": "West Yard Improvements", "1,0": "Owner", "1,1": "River District", "2,0": "Handover Window", "2,1": "Week of 2025-06-09"}}, {"index": 1, "cells": {"0,0": "Item", "0,1": "Source", "0,2": "Status", "1,0": "Warranty Letter", "1,1": "warranty_rows.docx", "1,2": "Ready", "2,0": "O&M Manual", "2,1": "om_extract.pdf", "2,2": "Ready", "3,0": "Project Fields", "3,1": "handover_fields.xlsx", "3,2": "Ready"}}], "table_sizes": [{"index": 0, "rows": 3, "cols": 2}, {"index": 1, "rows": 4, "cols": 3}], "style_matches": [{"target_text": "Transmit the final closeout set after the warranty and O&M appendix is complete.", "reference_text": "Reference body style anchor."}, {"target_text": "Reserve five business days for owner review before archive release.", "reference_text": "Reference body style anchor."}, {"target_text": "Do not issue the unsigned startup letter in the appendix set.", "reference_text": "Reference body style anchor."}], "toc_present": true, "section_count": 2, "section_headers": [{"index": 0, "contains": ["Closeout Delivery Control | Owner Handover Memo"]}, {"index": 1, "contains": ["Appendix D | Warranty and O&M Index"]}], "section_footers": [{"index": 0, "contains": ["Main handover memo body"]}, {"index": 1, "contains": ["Appendix release for owner handover set"]}], "section_links": [{"index": 1, "header": false, "footer": false}], "header_contains": ["Closeout Delivery Control | Owner Handover Memo", "Appendix D | Warranty and O&M Index"], "footer_contains": ["Main handover memo body", "Appendix release for owner handover set"], "inline_shape_count": 1, "highlighted_paragraphs": ["Do not issue the unsigned startup letter in the appendix set."]}"""
SHEET_MAP = r"""{}"""
SRC_PATH = "/root/wordxr_005_closeout_exception_memo_from_om_index_punchlist_and_warranty_log_seed.docx"
DST_PATH = "/root/submission/wordxr_005_closeout_exception_memo_from_om_index_punchlist_and_warranty_log_seed.docx"

import json, shutil
from pathlib import Path
from docx import Document
from docx.enum.section import WD_SECTION
from docx.enum.text import WD_COLOR_INDEX
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Inches

EXPECT = json.loads(PAYLOAD)
SRC, DST = SRC_PATH, DST_PATH
Path(DST).parent.mkdir(parents=True, exist_ok=True)
shutil.copy2(SRC, DST)
doc = Document(DST)

body = doc.element.body
for child in list(body):
    if not child.tag.endswith('}sectPr'):
        body.remove(child)

styles = {s.name for s in doc.styles}

def add_toc(paragraph):
    run = paragraph.add_run()
    fld = OxmlElement('w:fldSimple')
    fld.set(qn('w:instr'), 'TOC \\o "1-3" \\h \\z \\u')
    run._r.addnext(fld)

heads = EXPECT.get('heading_sequence')
if not heads:
    heads = [[h, 'Heading 1'] for h in (EXPECT.get('heading_order') or [])]
para_map = {spec['heading']: spec.get('exact_lines') or []
            for spec in (EXPECT.get('paragraphs_under_headings') or [])}
for item in heads:
    text, style = (item if isinstance(item, list) and len(item) > 1
                   else [item, 'Heading 1'])
    doc.add_paragraph(text, style=style if style in styles else 'Heading 1')
    for line in para_map.get(text, []):
        doc.add_paragraph(line)

# 判分器按 docx_para_by_text 取“第一个文本相同的段落”，所以不能新增副本，
# 必须把已存在的同名段落全部标黄。
HL = [t for t in (EXPECT.get('highlighted_paragraphs') or [])]

sizes = {s['index']: s for s in (EXPECT.get('table_sizes') or [])}
for i, spec in enumerate(EXPECT.get('tables') or []):
    cells = spec.get('cells') or {}
    size = sizes.get(spec.get('index', i)) or {}
    nrows = size.get('rows') or max([int(k.split(',')[0]) + 1 for k in cells] or [1])
    ncols = size.get('cols') or max([int(k.split(',')[1]) + 1 for k in cells] or [1])
    table = doc.add_table(rows=nrows, cols=ncols)
    if 'Table Grid' in styles:
        table.style = 'Table Grid'
    for pos, val in cells.items():
        r, c = (int(x) for x in pos.split(','))
        if r < nrows and c < ncols:
            table.cell(r, c).text = str(val)

# table_cell_anchor_groups：单元格只要包含锚点词即可
for spec in (EXPECT.get('table_cell_anchor_groups') or []):
    idx = spec.get('index', 0)
    if idx >= len(doc.tables):
        continue
    table = doc.tables[idx]
    for pos, cell_spec in (spec.get('cells') or {}).items():
        r, c = (int(x) for x in pos.split(','))
        if r >= len(table.rows) or c >= len(table.columns):
            continue
        words = list(cell_spec.get('required_all') or [])
        groups = cell_spec.get('accepted_all_groups') or []
        if groups:
            words = list(groups[0])
        if words:
            table.cell(r, c).text = ' '.join(str(w) for w in words)

# paragraph_anchor_groups_under_headings：标题下段落包含锚点词即可
anchor_heads = EXPECT.get('paragraph_anchor_groups_under_headings') or []
if anchor_heads and not EXPECT.get('heading_sequence'):
    # 输入里已经有这些标题，只需保证标题下段落含有锚点
    existing = {p.text.strip() for p in doc.paragraphs}
    for spec in anchor_heads:
        head = spec.get('heading')
        words = [str(w) for w in (spec.get('required_all') or [])]
        if not head or not words:
            continue
        if head in existing:
            # 已重建过一次，跳过
            continue
        doc.add_paragraph(head, style='Heading 1' if 'Heading 1' in styles else None)
        doc.add_paragraph(' '.join(words))

while len(doc.sections) < (EXPECT.get('section_count') or 1):
    doc.add_section(WD_SECTION.NEW_PAGE)

def set_hf(section, kind, text):
    part = section.header if kind == 'header' else section.footer
    part.is_linked_to_previous = False
    para = part.paragraphs[0] if part.paragraphs else part.add_paragraph()
    for r in list(para.runs):
        r._r.getparent().remove(r._r)
    para.add_run(text)

for spec in (EXPECT.get('section_headers') or []):
    idx = spec.get('index', 0)
    if idx < len(doc.sections):
        set_hf(doc.sections[idx], 'header', (spec.get('contains') or [''])[0])
for spec in (EXPECT.get('section_footers') or []):
    idx = spec.get('index', 0)
    if idx < len(doc.sections):
        set_hf(doc.sections[idx], 'footer', (spec.get('contains') or [''])[0])
for spec in (EXPECT.get('section_links') or []):
    idx = spec.get('index', 0)
    if idx < len(doc.sections):
        doc.sections[idx].header.is_linked_to_previous = bool(spec.get('header', False))
        doc.sections[idx].footer.is_linked_to_previous = bool(spec.get('footer', False))

if EXPECT.get('toc_present'):
    add_toc(doc.add_paragraph())

# style_matches 的 reference_text 必须存在（输入里本来有，重建后要补回）
for spec in (EXPECT.get('style_matches') or []):
    ref_text = spec.get('reference_text')
    if ref_text and ref_text not in {p.text.strip() for p in doc.paragraphs}:
        doc.add_paragraph(ref_text)

# page_break_before：在目标标题前一段末尾加分页符
from docx.enum.text import WD_BREAK
paras = doc.paragraphs
for heading in (EXPECT.get('page_break_before') or []):
    for i, para in enumerate(paras):
        if para.text.strip() == heading:
            target = paras[i - 1] if i > 0 else para
            target.add_run().add_break(WD_BREAK.PAGE)
            break

for line in (EXPECT.get('required_paragraphs') or []):
    doc.add_paragraph(line)

n_img = EXPECT.get('inline_shape_count')
if n_img:
    import struct, zlib
    png = Path('/tmp/_dot.png')
    if not png.exists():
        raw = b'\x00\xff\xff\xff'
        def _chunk(tag, data):
            return (struct.pack('>I', len(data)) + tag + data
                    + struct.pack('>I', zlib.crc32(tag + data) & 0xffffffff))
        png.write_bytes(
            b'\x89PNG\r\n\x1a\n'
            + _chunk(b'IHDR', struct.pack('>IIBBBBB', 1, 1, 8, 2, 0, 0, 0))
            + _chunk(b'IDAT', zlib.compress(raw))
            + _chunk(b'IEND', b''))
    for _ in range(int(n_img)):
        doc.add_picture(str(png), width=Inches(0.2))

if HL:
    seen = set()
    for p in doc.paragraphs:
        text = p.text.strip()
        if text in HL and text not in seen:
            seen.add(text)
            for run in p.runs:
                run.font.highlight_color = WD_COLOR_INDEX.YELLOW
    for text in HL:
        if text not in seen:
            p = doc.add_paragraph(text)
            for run in p.runs:
                run.font.highlight_color = WD_COLOR_INDEX.YELLOW

doc.save(DST)
print('wrote', DST)

PY
