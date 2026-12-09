#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/Geography_And_Magical_Realism.docx")"
cp "/solution/assets/gt_0_8fe4668bbcabcc302d01.docx" "/home/user/Desktop/Geography_And_Magical_Realism.docx"
echo "wrote /home/user/Desktop/Geography_And_Magical_Realism.docx"
ls -l "/home/user/Desktop/Geography_And_Magical_Realism.docx"
