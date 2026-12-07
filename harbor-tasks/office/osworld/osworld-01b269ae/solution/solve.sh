#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Student_Level_Fill_Blank.xlsx")"
cp "/solution/assets/gt_0_244caa2e7048d9c64a9b.xlsx" "/home/user/Student_Level_Fill_Blank.xlsx"
echo "wrote /home/user/Student_Level_Fill_Blank.xlsx"
ls -l "/home/user/Student_Level_Fill_Blank.xlsx"
