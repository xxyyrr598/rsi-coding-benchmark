#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/21_0.pptx")"
cp "/solution/assets/gt_0_480153371e2813b586d6.pptx" "/home/user/Desktop/21_0.pptx"
echo "wrote /home/user/Desktop/21_0.pptx"
mkdir -p "$(dirname "/home/user/Desktop/21_0.pptx")"
cp "/solution/assets/gt_1_5b2bf5a88581d1201039.pptx" "/home/user/Desktop/21_0.pptx"
echo "wrote /home/user/Desktop/21_0.pptx"
ls -l "/home/user/Desktop/21_0.pptx" "/home/user/Desktop/21_0.pptx"
