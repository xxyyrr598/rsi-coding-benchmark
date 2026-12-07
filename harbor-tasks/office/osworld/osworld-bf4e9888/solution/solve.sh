#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/4.3-Template_4.29.2016.pptx")"
cp "/solution/assets/gt_0_1b32b7f8837043a28874.pptx" "/home/user/Desktop/4.3-Template_4.29.2016.pptx"
echo "wrote /home/user/Desktop/4.3-Template_4.29.2016.pptx"
ls -l "/home/user/Desktop/4.3-Template_4.29.2016.pptx"
