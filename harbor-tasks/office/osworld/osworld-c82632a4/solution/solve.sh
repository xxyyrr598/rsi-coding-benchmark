#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/31_2.pptx")"
cp "/solution/assets/gt_0_bf41cf3d25f1317fc83b.pptx" "/home/user/Desktop/31_2.pptx"
echo "wrote /home/user/Desktop/31_2.pptx"
ls -l "/home/user/Desktop/31_2.pptx"
