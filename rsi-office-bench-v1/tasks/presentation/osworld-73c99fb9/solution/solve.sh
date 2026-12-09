#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/109_4.pptx")"
cp "/solution/assets/gt_0_459fc5132cbf9ecebb37.pptx" "/home/user/Desktop/109_4.pptx"
echo "wrote /home/user/Desktop/109_4.pptx"
ls -l "/home/user/Desktop/109_4.pptx"
