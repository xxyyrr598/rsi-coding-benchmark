#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/164_3.pptx")"
cp "/solution/assets/gt_0_57b2e35e97054360e7bf.pptx" "/home/user/Desktop/164_3.pptx"
echo "wrote /home/user/Desktop/164_3.pptx"
ls -l "/home/user/Desktop/164_3.pptx"
