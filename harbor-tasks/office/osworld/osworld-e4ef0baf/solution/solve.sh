#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/42_2.pptx")"
cp "/solution/assets/gt_0_4e0379d94335bb2cb72f.pptx" "/home/user/Desktop/42_2.pptx"
echo "wrote /home/user/Desktop/42_2.pptx"
mkdir -p "$(dirname "/home/user/Desktop/42_2.pptx")"
cp "/solution/assets/gt_1_3c0c501941048852924a.pptx" "/home/user/Desktop/42_2.pptx"
echo "wrote /home/user/Desktop/42_2.pptx"
ls -l "/home/user/Desktop/42_2.pptx" "/home/user/Desktop/42_2.pptx"
