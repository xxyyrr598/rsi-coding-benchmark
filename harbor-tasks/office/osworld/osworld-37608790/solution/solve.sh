#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Employee_Roles_and_Ranks.xlsx")"
cp "/solution/assets/gt_0_85c66676eaa7ee463fa7.xlsx" "/home/user/Employee_Roles_and_Ranks.xlsx"
echo "wrote /home/user/Employee_Roles_and_Ranks.xlsx"
ls -l "/home/user/Employee_Roles_and_Ranks.xlsx"
