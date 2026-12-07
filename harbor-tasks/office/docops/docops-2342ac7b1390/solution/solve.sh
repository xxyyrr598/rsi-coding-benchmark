#!/bin/bash
# Reference solution: reconcile the exception tracker with the email trail and
# report the request that is still open, its condition and the final credit.
set -euo pipefail

OUT_DIR="/root/submission"
mkdir -p "$OUT_DIR"

cat > "$OUT_DIR/final_answer.txt" <<'TXT'
request id: CR-1184
condition: the credit of $6,950 is approved provided the unit ships after Apr 18
final approved credit: $6,950
TXT
echo "wrote $OUT_DIR/final_answer.txt"
