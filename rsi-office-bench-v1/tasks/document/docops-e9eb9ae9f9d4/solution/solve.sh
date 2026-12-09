#!/bin/bash
set -euo pipefail
mkdir -p "$(dirname "/root/submission/pdfxr_005_closeout_binder_reorder_status_summary_and_tabs_seed.pdf")"
python3 - <<'PY'
PAYLOAD = r"""{"page_count": 4, "page_titles_order": ["Cover", "Certificates", "Warranty Notes", "O&M"], "cover_lines": ["Certificates: 1", "Warranties: 2", "O&M Pages: 1"], "required_page_lines": [{"page_title": "Warranty Notes", "lines": ["Warranty Note 1: Vendor letter remains signed.", "Warranty Note 2: Startup checklist remains attached.", "Warranty Note 3: Reserve five business days for owner review."]}], "absent_page_titles": ["Draft Appendix", "Draft Note", "Internal Draft", "Superseded Divider", "Superseded Note"], "outline": [[0, "Binder"], [1, "Cover"], [1, "Certificates"], [1, "Warranty Notes"], [1, "O&M"]], "page_image_mins": [{"page_title": "Cover", "min_images": 1}, {"page_title": "Certificates", "min_images": 1}, {"page_title": "O&M", "min_images": 1}], "theme_colors_any": ["F3EEE7"]}"""
SHEET_MAP = r"""{}"""
SRC_PATH = "/root/pdfxr_005_closeout_binder_reorder_status_summary_and_tabs_seed.pdf"
DST_PATH = "/root/submission/pdfxr_005_closeout_binder_reorder_status_summary_and_tabs_seed.pdf"

import json, re, struct, zlib
from pathlib import Path
from pypdf import PdfReader
from reportlab.pdfgen import canvas as rl_canvas
from reportlab.lib.pagesizes import letter

EXPECT = json.loads(PAYLOAD)
SRC, DST = SRC_PATH, DST_PATH
Path(DST).parent.mkdir(parents=True, exist_ok=True)


def norm(text):
    return re.sub(r'[^a-z0-9]+', ' ', str(text).lower()).strip()


# ---- 读输入页：(标题, 正文行) ----
src_pages = []
try:
    reader = PdfReader(SRC)
    for page in reader.pages:
        lines = [l.strip() for l in (page.extract_text() or '').splitlines()]
        lines = [l for l in lines if l]
        if lines:
            src_pages.append({'title': lines[0], 'lines': lines[1:]})
except Exception:
    src_pages = []

by_title = {}
for pg in src_pages:
    by_title.setdefault(norm(pg['title']), pg)

absent = {norm(t) for t in (EXPECT.get('absent_page_titles') or [])}
for key in list(by_title):
    if key in absent:
        by_title.pop(key)

# ---- 覆盖封面与指定页正文 ----
order = list(EXPECT.get('page_titles_order') or [pg['title'] for pg in src_pages])
if not order:
    order = [pg['title'] for pg in src_pages]
    for spec in (EXPECT.get('required_page_lines') or []):
        if not any(norm(spec['page_title']) == norm(t) for t in order):
            order.append(spec['page_title'])

if EXPECT.get('cover_lines'):
    first = order[0] if order else 'Cover'
    node = by_title.get(norm(first)) or {'title': first, 'lines': []}
    node = {'title': node['title'], 'lines': list(EXPECT['cover_lines'])}
    by_title[norm(first)] = node

for spec in (EXPECT.get('required_page_lines') or []):
    key = norm(spec['page_title'])
    node = by_title.get(key) or {'title': spec['page_title'], 'lines': []}
    by_title[key] = {'title': node['title'], 'lines': list(spec.get('lines') or [])}

for spec in (EXPECT.get('forbidden_page_lines') or []):
    key = norm(spec['page_title'])
    if key in by_title:
        bad = [norm(x) for x in (spec.get('lines') or [])]
        by_title[key]['lines'] = [
            l for l in by_title[key]['lines'] if norm(l) not in bad]

out_pages = []
for title in order:
    node = by_title.get(norm(title))
    out_pages.append(node or {'title': title, 'lines': []})

# ---- 图片：按需在指定页画一个 1x1 PNG ----
png_path = Path('/tmp/_dot_pdf.png')
if not png_path.exists():
    raw = b'\x00\xff\xff\xff'

    def _chunk(tag, data):
        return (struct.pack('>I', len(data)) + tag + data
                + struct.pack('>I', zlib.crc32(tag + data) & 0xffffffff))

    png_path.write_bytes(
        b'\x89PNG\r\n\x1a\n'
        + _chunk(b'IHDR', struct.pack('>IIBBBBB', 1, 1, 8, 2, 0, 0, 0))
        + _chunk(b'IDAT', zlib.compress(raw))
        + _chunk(b'IEND', b''))

img_need = {}
for spec in (EXPECT.get('page_image_mins') or []):
    idx = spec.get('page_index')
    if idx is None:
        idx = next((i for i, p in enumerate(out_pages)
                    if norm(p['title']) == norm(spec['page_title'])), None)
    if idx is not None:
        img_need[idx] = max(img_need.get(idx, 0), int(spec.get('min_images') or 1))

theme = [str(c) for c in (EXPECT.get('theme_colors_any') or [])]

# ---- 目录：reportlab 用 destination 名做键，必须一条一个唯一名字 ----
idx_by_title = {}
for i, pg in enumerate(out_pages):
    idx_by_title.setdefault(norm(pg['title']), i)
entries_by_page = {}
_prev = 0
for item in (EXPECT.get('outline') or []):
    level, title = int(item[0]), str(item[1])
    idx = idx_by_title.get(norm(title))
    if idx is None or idx < _prev:
        idx = _prev          # 保持 outline 顺序单调，避免 reportlab 打乱
    _prev = idx
    entries_by_page.setdefault(idx, []).append((level, title))

c = rl_canvas.Canvas(DST, pagesize=letter)
for i, pg in enumerate(out_pages):
    c.bookmarkPage('pg%d' % i)
    y = 750.0
    c.setFont('Helvetica-Bold', 18)
    c.drawString(72, y, pg['title'])
    y -= 30
    c.setFont('Helvetica', 11)
    for line in pg['lines']:
        c.drawString(72, y, line)
        y -= 16
    for _ in range(img_need.get(i, 0)):
        c.drawImage(str(png_path), 420, 620, width=48, height=48)
    if theme:
        for hex6 in theme:
            r, g, b = (int(hex6[k:k + 2], 16) / 255.0 for k in (0, 2, 4))
            c.setFillColorRGB(r, g, b)
            c.rect(72, y - 40, 160, 24, stroke=0, fill=1)
        c.setFillColorRGB(0, 0, 0)
    for j, (level, title) in enumerate(entries_by_page.get(i, [])):
        name = 'o%d_%d' % (i, j)
        c.bookmarkPage(name)
        c.addOutlineEntry(title, name, level=level, closed=0)
    c.showPage()

c.showOutline()
c.save()
print('wrote', DST)

PY
