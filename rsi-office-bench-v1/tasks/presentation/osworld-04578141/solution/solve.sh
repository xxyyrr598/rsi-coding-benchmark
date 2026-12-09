#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/45_2.pptx")"
cp "/solution/assets/gt_0_47d0c08baf6ede611c66.pptx" "/home/user/Desktop/45_2.pptx"
echo "wrote /home/user/Desktop/45_2.pptx"
mkdir -p "$(dirname "/home/user/Desktop/45_2.pptx")"
cp "/solution/assets/gt_1_74ad9404916f81b3497a.pptx" "/home/user/Desktop/45_2.pptx"
echo "wrote /home/user/Desktop/45_2.pptx"
ls -l "/home/user/Desktop/45_2.pptx" "/home/user/Desktop/45_2.pptx"
