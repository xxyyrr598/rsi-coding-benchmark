#!/bin/bash
# Reference solution: transcribe the hand-tallied drinks survey into the CSV
# template. Tally groups read as 4 strokes crossed by a line (=4 for these
# entries) plus any extra single strokes; "diet" annotates a separate diet coke
# entry, and the pen additions at the bottom add vita coco, talking rain, milk.
set -euo pipefail

python3 - <<'PY'
import csv

ROWS = [
    ('coke', 8),          # tally group 4 + 1 + 3
    ('diet coke', 1),     # the "(diet)" annotation next to one stroke
    ('sprite', 4),
    ('mountain dew', 5),  # tally group 4 + 1
    ('apple juice', 4),
    ('orange juice', 2),
    ('vita coco', 2),     # "Vite Coco + 1"
    ('talking rain', 1),
    ('milk', 1),
]

with open('/workspace/drinks_survey.csv', 'w', newline='') as fh:
    writer = csv.writer(fh)
    writer.writerow(['drink', 'quantity'])
    writer.writerows(ROWS)
print('wrote /workspace/drinks_survey.csv')
PY
