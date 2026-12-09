#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/1_2.pptx")"
cp "/solution/assets/gt_0_edbe7695d37233651c49.pptx" "/home/user/Desktop/1_2.pptx"
echo "wrote /home/user/Desktop/1_2.pptx"
mkdir -p "$(dirname "/home/user/Desktop/1_2.pptx")"
cp "/solution/assets/gt_1_c0554192a2ad3b08b376.pptx" "/home/user/Desktop/1_2.pptx"
echo "wrote /home/user/Desktop/1_2.pptx"
ls -l "/home/user/Desktop/1_2.pptx" "/home/user/Desktop/1_2.pptx"
