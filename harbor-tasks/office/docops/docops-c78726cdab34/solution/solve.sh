#!/bin/bash
# Reference solution: reconcile the three slides and report the corrected launch
# target and the final action owner.
set -euo pipefail

OUT_DIR="/root/submission"
mkdir -p "$OUT_DIR"

cat > "$OUT_DIR/final_answer.txt" <<'TXT'
Launch target: 22 July, per the corrected update slide that supersedes the initial context note.
Action owner: Ava Singh is responsible for launch readiness.
TXT
echo "wrote $OUT_DIR/final_answer.txt"
