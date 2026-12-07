#!/bin/bash
# Reference solution: delete the slide titled "Old Appendix (DELETE ME)".
set -euo pipefail

SRC="/root/ppt_006_delete_outdated_slide_seed.pptx"
OUT_DIR="/root/submission"
OUT="$OUT_DIR/ppt_006_delete_outdated_slide_seed.pptx"

mkdir -p "$OUT_DIR"

python3 - "$SRC" "$OUT" <<'PY'
import shutil
import sys
from pptx import Presentation

TARGET = 'Old Appendix (DELETE ME)'

src, out = sys.argv[1], sys.argv[2]
shutil.copyfile(src, out)
prs = Presentation(out)

sld_ids = prs.slides._sldIdLst
for idx, slide in enumerate(list(prs.slides)):
    title = slide.shapes[0].text.strip() if slide.shapes else ''
    if title == TARGET:
        rId = sld_ids[idx].get('{http://schemas.openxmlformats.org/officeDocument/2006/relationships}id')
        prs.part.drop_rel(rId)
        sld_ids.remove(sld_ids[idx])
        break

prs.save(out)
print("wrote", out, "slides:", len(prs.slides))
PY
