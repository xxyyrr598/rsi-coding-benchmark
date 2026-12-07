#!/bin/bash
# Reference solution: report the approved shutdown window and the final action
# owner after the corrections in the minutes.
set -euo pipefail

OUT_DIR="/root/submission"
mkdir -p "$OUT_DIR"

cat > "$OUT_DIR/final_answer.txt" <<'TXT'
Approved window: the shutdown date is 21 June 2026, starting at 22:00 local time.
Action owner: Ava Singh owns the vendor contact list.
TXT
echo "wrote $OUT_DIR/final_answer.txt"
