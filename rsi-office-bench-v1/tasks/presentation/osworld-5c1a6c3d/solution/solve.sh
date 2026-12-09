#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/39_2.pptx")"
cp "/solution/assets/gt_0_f7689d23fe59d87addbd.pptx" "/home/user/Desktop/39_2.pptx"
echo "wrote /home/user/Desktop/39_2.pptx"
mkdir -p "$(dirname "/home/user/Desktop/39_2.pptx")"
cp "/solution/assets/gt_1_c4ce79e617612fc7eeb2.pptx" "/home/user/Desktop/39_2.pptx"
echo "wrote /home/user/Desktop/39_2.pptx"
ls -l "/home/user/Desktop/39_2.pptx" "/home/user/Desktop/39_2.pptx"
