#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/9_1.pptx")"
cp "/solution/assets/gt_0_fc77fcc548c3d018e8d1.pptx" "/home/user/Desktop/9_1.pptx"
echo "wrote /home/user/Desktop/9_1.pptx"
ls -l "/home/user/Desktop/9_1.pptx"
