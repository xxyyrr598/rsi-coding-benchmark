#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Movie_title_garbage_clean.xlsx")"
cp "/solution/assets/gt_0_3791a2485301736e4802.xlsx" "/home/user/Movie_title_garbage_clean.xlsx"
echo "wrote /home/user/Movie_title_garbage_clean.xlsx"
ls -l "/home/user/Movie_title_garbage_clean.xlsx"
