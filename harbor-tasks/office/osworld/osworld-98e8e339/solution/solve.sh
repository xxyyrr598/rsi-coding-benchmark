#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/concat.docx")"
cp "/solution/assets/gt_0_f5c6d4e4257069a1e076.docx" "/home/user/Desktop/concat.docx"
echo "wrote /home/user/Desktop/concat.docx"
ls -l "/home/user/Desktop/concat.docx"
