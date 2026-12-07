#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/Y22-2119-assign4.docx")"
cp "/solution/assets/gt_0_bdf17f3518499c4ca016.docx" "/home/user/Desktop/Y22-2119-assign4.docx"
echo "wrote /home/user/Desktop/Y22-2119-assign4.docx"
ls -l "/home/user/Desktop/Y22-2119-assign4.docx"
