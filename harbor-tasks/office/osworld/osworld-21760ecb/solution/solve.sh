#!/bin/bash
# Reference solution: add a "dissolve" slide transition to the first slide.
#
# python-pptx has no transition API, so the slide XML is edited directly:
# a <p:transition> element holding <p:dissolve/> is inserted into slide1.xml.
set -euo pipefail

PPTX="/home/user/Desktop/Ch4 Video Effect.pptx"

python3 - "$PPTX" <<'PY'
import shutil, sys, zipfile
from pathlib import Path
from lxml import etree

path = Path(sys.argv[1])
tmp = path.with_suffix('.tmp.pptx')

NS_P = 'http://schemas.openxmlformats.org/presentationml/2006/main'
NS_A = 'http://schemas.openxmlformats.org/drawingml/2006/main'
TARGET = 'ppt/slides/slide1.xml'

with zipfile.ZipFile(path, 'r') as zin, zipfile.ZipFile(tmp, 'w', zipfile.ZIP_DEFLATED) as zout:
    for item in zin.infolist():
        data = zin.read(item.filename)
        if item.filename == TARGET:
            root = etree.fromstring(data)
            for old in root.findall(f'{{{NS_P}}}transition'):
                root.remove(old)
            transition = etree.SubElement(root, f'{{{NS_P}}}transition')
            transition.set('spd', 'fast')
            etree.SubElement(transition, f'{{{NS_P}}}dissolve')
            # keep schema order: cSld, clrMapOvr, transition, timing, extLst
            root.remove(transition)
            anchor = root.find(f'{{{NS_P}}}clrMapOvr')
            if anchor is not None:
                anchor.addnext(transition)
            else:
                cSld = root.find(f'{{{NS_P}}}cSld')
                if cSld is not None:
                    cSld.addnext(transition)
                else:
                    root.insert(0, transition)
            data = etree.tostring(root, xml_declaration=True, encoding='UTF-8', standalone=True)
        zout.writestr(item, data)

shutil.move(str(tmp), str(path))
print("dissolve transition added to", TARGET)
PY
