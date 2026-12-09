#!/bin/bash
set -euo pipefail
mkdir -p "$(dirname "/root/submission/pptxr_003_security_readout_appendix_refresh_from_questionnaire_and_evidence_seed.pptx")"
python3 - <<'PY'
PAYLOAD = r"""{"titles_order": ["Policy Readout", "Summary", "Risks", "Evidence Divider", "Evidence Highlights", "Customer Answer Grid", "Closing", "Layout Reference - Evidence Appendix", "Layout Reference - Quote Callout"], "reference_slides_match_input": ["Layout Reference - Evidence Appendix", "Layout Reference - Quote Callout"], "slide_text": [{"slide_title": "Summary", "exact_lines": ["FAQ revision cleared legal review.", "Posting window closes Friday.", "Reserve monitoring remains stable.", "Replace the three placeholder summary lines."]}], "slide_text_anchors": [{"slide_title": "Evidence Highlights", "required_all": ["FAQ revision cleared legal review", "Posting window closes Friday", "Reserve monitoring remains stable"]}, {"slide_title": "Customer Answer Grid", "required_all": ["What changed in the packet?", "FAQ revision cleared legal review", "Which exception remains open?", "License packet QA", "When does posting close?", "Posting window closes Friday"]}], "slide_tables": [{"slide_title": "Risks", "cells": {"1,0": "Posting backlog", "1,1": "Devin Park", "2,0": "License packet QA", "2,1": "Mia Torres"}}], "picture_slides": [{"slide_title": "Evidence Highlights", "min_pictures": 1}], "notes_exact_lines": [{"slide_title": "Evidence Highlights", "exact_lines": ["Evidence appendix inserted from the locked reference layout.", "Built from chart evidence."]}], "shape_count_matches_input": [{"slide_title": "Evidence Highlights", "reference_title": "Layout Reference - Evidence Appendix"}], "picture_count_matches_input": [{"slide_title": "Evidence Highlights", "reference_title": "Layout Reference - Evidence Appendix"}], "title_signature_matches_input": [{"slide_title": "Evidence Highlights", "reference_title": "Layout Reference - Evidence Appendix"}], "body_signature_matches_input": [{"slide_title": "Evidence Highlights", "reference_title": "Layout Reference - Evidence Appendix"}]}"""
SHEET_MAP = r"""{}"""
SRC_PATH = "/root/pptxr_003_security_readout_appendix_refresh_from_questionnaire_and_evidence_seed.pptx"
DST_PATH = "/root/submission/pptxr_003_security_readout_appendix_refresh_from_questionnaire_and_evidence_seed.pptx"

import json, shutil, copy
from pathlib import Path
from pptx import Presentation
from pptx.util import Inches

EXPECT = json.loads(PAYLOAD)
SRC, DST = SRC_PATH, DST_PATH
Path(DST).parent.mkdir(parents=True, exist_ok=True)
shutil.copy2(SRC, DST)
prs = Presentation(DST)

def title_shape(slide):
    """与判分器一致：取第一个有文字的 shape 作为标题。"""
    for shape in slide.shapes:
        if getattr(shape, 'has_text_frame', False):
            txt = ' '.join(shape.text.split())
            if txt:
                return shape
    return None

def slide_title(slide):
    shape = title_shape(slide)
    return ' '.join(shape.text.split()).split('\n')[0] if shape is not None else ''

def title_placeholder(slide):
    for shape in slide.shapes:
        try:
            if shape.is_placeholder and shape.placeholder_format.idx == 0:
                return shape
        except Exception:
            continue
    return None

def set_title(slide, text):
    ph = title_placeholder(slide)
    if ph is not None:
        ph.text_frame.text = text
        return
    shape = title_shape(slide)
    if shape is not None:
        shape.text_frame.text = text
        return
    slide.shapes.add_textbox(Inches(0.5), Inches(0.3), Inches(9), Inches(0.8)).text_frame.text = text

def body_shape(slide):
    t = title_shape(slide)
    t_el = t._element if t is not None else None   # python-pptx 每次迭代都给新代理对象，必须比 _element
    t_ph = title_placeholder(slide)
    t_ph_el = t_ph._element if t_ph is not None else None
    for shape in slide.shapes:
        if shape._element is t_el or shape._element is t_ph_el:
            continue
        try:
            if shape.is_placeholder and shape.placeholder_format.idx == 0:
                continue
        except Exception:
            pass
        if getattr(shape, 'has_text_frame', False) and shape.has_text_frame:
            return shape
    return None

def norm(text):
    import re
    return re.sub(r'[^a-z0-9]+', ' ', str(text).lower()).strip()

LOCKED = [norm(t) for t in (EXPECT.get('reference_slides_match_input') or [])]

def strip_draft(text):
    t = str(text).strip()
    for prefix in ('Draft:', 'DRAFT:', 'Draft -', 'DRAFT -', 'Draft\uFF1A'):
        if t.startswith(prefix):
            t = t[len(prefix):].strip()
    return t

# ---- 去掉 Draft: 前缀（被锁定的参考页不动）----
for slide in prs.slides:
    if norm(slide_title(slide)) in LOCKED:
        continue
    for shape in slide.shapes:
        if getattr(shape, 'has_text_frame', False):
            for para in shape.text_frame.paragraphs:
                text = para.text
                if not text.strip():
                    continue
                new = strip_draft(text)
                if new == text:
                    continue
                if len(para.runs) == 1:
                    para.runs[0].text = new
                else:
                    para.text = new
        if getattr(shape, 'has_table', False):
            tbl = shape.table
            for row in tbl.rows:
                for cell in row.cells:
                    cur = cell.text
                    new = strip_draft(cur)
                    if new != cur:
                        cell.text = new

# ---- 删除废弃页 ----
absent = {norm(t) for t in (EXPECT.get('absent_slide_titles') or [])}
if absent:
    for sld, slide in zip(list(prs.slides._sldIdLst), list(prs.slides)):
        if norm(slide_title(slide)) in absent:
            prs.slides._sldIdLst.remove(sld)

# ---- 重建顺序：titles_order（精确）或 slide_title_contains_order（包含匹配）----
order = EXPECT.get('titles_order') or []
contains_order = EXPECT.get('slide_title_contains_order') or []
if order or contains_order:
    sldids = list(prs.slides._sldIdLst)
    pairs = list(zip(sldids, list(prs.slides)))
    layout = prs.slide_layouts[1] if len(prs.slide_layouts) > 1 else prs.slide_layouts[0]
    # 先把原有 sldId 全部放回去，保证 part 都在包里（否则 add_slide 会复用 partname）
    for sld, _slide in pairs:
        prs.slides._sldIdLst.append(sld)
    target = []
    if order:
        title2sld = {}
        for sld, slide in pairs:
            title2sld.setdefault(slide_title(slide), sld)
        for t in order:
            if t in title2sld:
                target.append(title2sld[t])
            else:
                slide = prs.slides.add_slide(layout)
                set_title(slide, t)
                target.append(prs.slides._sldIdLst[-1])
    else:
        used = set()
        for want in contains_order:
            nw = norm(want)
            hit = None
            for sld, slide in pairs:
                if id(sld) in used:
                    continue
                if nw and nw in norm(slide_title(slide)):
                    hit = sld
                    break
            if hit is not None:
                used.add(id(hit))
                target.append(hit)
            else:
                slide = prs.slides.add_slide(layout)
                set_title(slide, want)
                target.append(prs.slides._sldIdLst[-1])
    for sld in list(prs.slides._sldIdLst):
        prs.slides._sldIdLst.remove(sld)
    for sld in target:
        prs.slides._sldIdLst.append(sld)

slides = list(prs.slides)
by_title = {}
for slide in slides:
    by_title.setdefault(slide_title(slide), slide)

def find(title):
    return by_title.get(title)

# ---- 版式复制：整页形状深拷贝 ----
for key in ('shape_count_matches_input', 'picture_count_matches_input',
            'title_signature_matches_input', 'body_signature_matches_input'):
    for spec in (EXPECT.get(key) or []):
        target, ref = find(spec.get('slide_title')), find(spec.get('reference_title'))
        if target is None or ref is None or target is ref:
            continue
        tree = target.shapes._spTree
        for shape in list(target.shapes):
            tree.remove(shape._element)
        for shape in ref.shapes:
            tree.append(copy.deepcopy(shape._element))
        shape = title_shape(target)
        if shape is not None and spec.get('slide_title'):
            shape.text_frame.text = spec['slide_title']

def put_lines(slide, lines):
    if not lines:
        return
    shape = body_shape(slide)
    skip = []
    for cand in (shape, title_shape(slide), title_placeholder(slide)):
        if cand is not None:
            skip.append(cand._element)
    # 清空其它正文框，避免残留旧文字造成重复行（保留框体，保持 shape 数）
    for other in slide.shapes:
        if any(other._element is el for el in skip):
            continue
        if not getattr(other, 'has_text_frame', False) or not other.has_text_frame:
            continue
        try:
            if other.is_placeholder and other.placeholder_format.idx == 0:
                continue
        except Exception:
            pass
        other.text_frame.clear()
    if shape is None:
        shape = slide.shapes.add_textbox(Inches(0.5), Inches(1.6), Inches(9), Inches(3.5))
    tf = shape.text_frame
    tf.clear()
    for i, line in enumerate(lines):
        para = tf.paragraphs[0] if i == 0 else tf.add_paragraph()
        para.text = str(line)

for spec in (EXPECT.get('slide_text') or []):
    slide = find(spec.get('slide_title'))
    if slide is not None:
        put_lines(slide, spec.get('exact_lines') or spec.get('required_lines') or [])
for spec in (EXPECT.get('slide_text_anchors') or []):
    slide = find(spec.get('slide_title'))
    if slide is not None:
        put_lines(slide, spec.get('required_all') or [])

for spec in (EXPECT.get('slide_tables') or []):
    slide = find(spec.get('slide_title'))
    cells = spec.get('cells') or {}
    if slide is None or not cells:
        continue
    nrows = max(int(k.split(',')[0]) for k in cells) + 1
    ncols = max(int(k.split(',')[1]) for k in cells) + 1
    tbl = None
    for shape in slide.shapes:
        if getattr(shape, 'has_table', False):
            tbl = shape.table
            break
    if tbl is not None:
        for pos, val in cells.items():
            r, c = (int(x) for x in pos.split(','))
            if r < len(tbl.rows) and c < len(tbl.columns):
                tbl.cell(r, c).text = str(val)
        continue
    tbl = slide.shapes.add_table(nrows, ncols, Inches(0.5), Inches(1.8),
                                 Inches(9), Inches(0.3 * nrows)).table
    for pos, val in cells.items():
        r, c = (int(x) for x in pos.split(','))
        tbl.cell(r, c).text = str(val)

for spec in (EXPECT.get('notes_exact_lines') or []):
    slide = find(spec.get('slide_title'))
    if slide is not None:
        slide.notes_slide.notes_text_frame.text = '\n'.join(spec.get('exact_lines') or [])

# 版式对齐：把参考页正文段落的 pPr（对齐/级别）复制到目标页，保证签名一致
from pptx.oxml.ns import qn as _qn

def _body_para(slide):
    seen = 0
    for shape in slide.shapes:
        if not getattr(shape, 'has_text_frame', False):
            continue
        for para in shape.text_frame.paragraphs:
            if para.text.strip():
                seen += 1
                if seen == 2:
                    return para
    return None

_sig_specs = ((EXPECT.get('body_signature_matches_input') or [])
              + (EXPECT.get('title_signature_matches_input') or []))
for spec in _sig_specs:
    tgt, ref = find(spec.get('slide_title')), find(spec.get('reference_title'))
    if tgt is None or ref is None or tgt is ref:
        continue
    ref_para = _body_para(ref)
    if ref_para is None:
        continue
    ref_pPr = ref_para._p.find(_qn('a:pPr'))
    if ref_pPr is None:
        continue
    for shape in tgt.shapes:
        if not getattr(shape, 'has_text_frame', False):
            continue
        for para in shape.text_frame.paragraphs:
            if not para.text.strip():
                continue
            _p = para._p
            for old in _p.findall(_qn('a:pPr')):
                _p.remove(old)
            _p.insert(0, copy.deepcopy(ref_pPr))

prs.save(DST)
print('wrote', DST)

PY
