#!/bin/bash
# Reference solution: contrast the two memo statements and state the rule that
# survives the footer correction.
set -euo pipefail

OUT_DIR="/root/submission"
mkdir -p "$OUT_DIR"

cat > "$OUT_DIR/final_answer.txt" <<'TXT'
statement a: the install may proceed only once finance approval is recorded and the vendor contact list is complete.
statement b: the install may proceed before finance approval when the site lead signs the temporary waiver, which the footer then removed from the final process so it can no longer override finance approval.
final rule: finance approval is required and must still be recorded before the install proceeds.
why: the two statements conflict because the waiver that statement b relies on was cancelled and can no longer override finance approval.
TXT
echo "wrote $OUT_DIR/final_answer.txt"
