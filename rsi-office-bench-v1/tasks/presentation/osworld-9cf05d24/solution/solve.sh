#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/214_9.pptx")"
cp "/solution/assets/gt_0_d94781b8ef854b8c3eb3.pptx" "/home/user/Desktop/214_9.pptx"
echo "wrote /home/user/Desktop/214_9.pptx"
ls -l "/home/user/Desktop/214_9.pptx"
