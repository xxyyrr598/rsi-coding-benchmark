#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/13_0.pptx")"
cp "/solution/assets/gt_0_e365256f694ec79d3d03.pptx" "/home/user/Desktop/13_0.pptx"
echo "wrote /home/user/Desktop/13_0.pptx"
ls -l "/home/user/Desktop/13_0.pptx"
