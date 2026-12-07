#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/16_2.pptx")"
cp "/solution/assets/gt_0_54a6d755c7f451b706a4.pptx" "/home/user/Desktop/16_2.pptx"
echo "wrote /home/user/Desktop/16_2.pptx"
ls -l "/home/user/Desktop/16_2.pptx"
