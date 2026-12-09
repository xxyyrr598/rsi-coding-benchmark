#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Documents/awesome-desktop/awe_desk_env.docx")"
cp "/solution/assets/gt_0_176b7bd1b485728d1938.docx" "/home/user/Documents/awesome-desktop/awe_desk_env.docx"
echo "wrote /home/user/Documents/awesome-desktop/awe_desk_env.docx"
ls -l "/home/user/Documents/awesome-desktop/awe_desk_env.docx"
