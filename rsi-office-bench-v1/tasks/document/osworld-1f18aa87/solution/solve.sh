#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/Answer.docx")"
cp "/solution/assets/gt_0_7c9529c7be015cb3cfcd.docx" "/home/user/Desktop/Answer.docx"
echo "wrote /home/user/Desktop/Answer.docx"
ls -l "/home/user/Desktop/Answer.docx"
