#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/Forests.pptx")"
cp "/solution/assets/gt_0_74a7e19ff221bf139a13.pptx" "/home/user/Desktop/Forests.pptx"
echo "wrote /home/user/Desktop/Forests.pptx"
ls -l "/home/user/Desktop/Forests.pptx"
