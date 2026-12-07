#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Student_Grades_and_Remarks.xlsx")"
cp "/solution/assets/gt_0_ddcc8b45b2b1b9233523.xlsx" "/home/user/Student_Grades_and_Remarks.xlsx"
echo "wrote /home/user/Student_Grades_and_Remarks.xlsx"
ls -l "/home/user/Student_Grades_and_Remarks.xlsx"
