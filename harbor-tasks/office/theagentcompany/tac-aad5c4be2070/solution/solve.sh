#!/bin/bash
# Reference solution: extract name, education, work experience and skills from
# the three resume PDFs and write /workspace/summary.csv.
set -euo pipefail

python3 - <<'PY'
import csv
import re
from pathlib import Path

try:
    from PyPDF2 import PdfReader
except ImportError:  # pragma: no cover
    from pypdf import PdfReader

RESUME_DIR = Path('/workspace/inputs/resumes')
OUT = Path('/workspace/summary.csv')

COMPANY = re.compile(r'^[A-Z][\w&.\']*(?:[\w &.\'-]*),\s*[\w .\'-]+,\s*[A-Z]{2}$')
SKILL_PREFIXES = ('Languages:', 'Frameworks:', 'Tools & Technologies:')


def pdf_text(path):
    reader = PdfReader(str(path))
    return '\n'.join((page.extract_text() or '') for page in reader.pages)


def parse(text):
    lines = [ln.strip() for ln in text.splitlines()]
    lines = [ln for ln in lines if ln and ln not in ('•',)]

    name = ''
    for ln in lines:
        if ln.startswith('Name:'):
            name = ln.split(':', 1)[1].strip()
            break

    education = ''
    for idx, ln in enumerate(lines):
        if ln == 'Education':
            for nxt in lines[idx + 1:]:
                if nxt and nxt != 'Education':
                    education = nxt
                    break
            break

    skills = []
    for ln in lines:
        for prefix in SKILL_PREFIXES:
            if ln.startswith(prefix):
                skills.extend(part.strip() for part in ln[len(prefix):].split(',') if part.strip())

    work = []
    for idx, ln in enumerate(lines):
        if ln == 'Experience':
            for nxt in lines[idx + 1:]:
                if COMPANY.match(nxt):
                    work.append(nxt.split(',')[0].strip())
            break

    return name, education, ', '.join(work), ', '.join(skills)


rows = []
for path in sorted(RESUME_DIR.glob('*.pdf')):
    rows.append(parse(pdf_text(path)))

with open(OUT, 'w', newline='') as fh:
    writer = csv.writer(fh)
    writer.writerow(['name', 'education', 'work', 'skills'])
    writer.writerows(rows)

print('wrote', OUT)
PY
