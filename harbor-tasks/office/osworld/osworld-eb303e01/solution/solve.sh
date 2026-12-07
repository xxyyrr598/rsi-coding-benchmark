#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/lecture1-2021-with-ink.pptx")"
cp "/solution/assets/gt_0_3b93174fa7276c4b7ed9.pptx" "/home/user/Desktop/lecture1-2021-with-ink.pptx"
echo "wrote /home/user/Desktop/lecture1-2021-with-ink.pptx"
ls -l "/home/user/Desktop/lecture1-2021-with-ink.pptx"
