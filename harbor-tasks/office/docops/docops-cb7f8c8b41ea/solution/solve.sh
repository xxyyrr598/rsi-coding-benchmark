#!/bin/bash
# Reference solution: identify the misleading note and state the corrected
# comparison for both regions that missed target.
set -euo pipefail

OUT_DIR="/root/submission"
mkdir -p "$OUT_DIR"

cat > "$OUT_DIR/final_answer.txt" <<'TXT'
note: 1
north: North reported 93 against a target of 95, so it is below target.
east: East reported 83 against a target of 88, so it is below target as well.
why: Note 1 is misleading because North is not the only region below target; East is also below target.
TXT
echo "wrote $OUT_DIR/final_answer.txt"
