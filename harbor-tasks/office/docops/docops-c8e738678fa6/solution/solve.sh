#!/bin/bash
# Reference solution: explain why the two delay figures differ.
set -euo pipefail

OUT_DIR="/root/submission"
mkdir -p "$OUT_DIR"

cat > "$OUT_DIR/final_answer.txt" <<'TXT'
The KPI slide reports a 5 days delay against the original baseline, while the team note reports 2 days after three activities were rebaselined.
The two slides use different baselines, so the numbers are not directly comparable and the deck does not fully agree.
TXT
echo "wrote $OUT_DIR/final_answer.txt"
