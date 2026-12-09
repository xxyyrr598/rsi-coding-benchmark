#!/bin/bash
# Reference solution: switch the slide size from landscape to portrait.
set -euo pipefail

python3 - <<'PY'
from pptx import Presentation
from pptx.util import Emu

path = '/home/user/Desktop/AM_Last_Page_Template.pptx'
prs = Presentation(path)
width, height = prs.slide_width, prs.slide_height
if width > height:
    prs.slide_width, prs.slide_height = Emu(height), Emu(width)
prs.save(path)
print('slide size:', prs.slide_width, prs.slide_height)
PY
