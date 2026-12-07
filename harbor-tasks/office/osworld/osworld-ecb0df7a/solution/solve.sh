#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Order_Id_Mark_Pass_Fail.xlsx")"
cp "/solution/assets/gt_0_cf71113631ba763bbceb.xlsx" "/home/user/Order_Id_Mark_Pass_Fail.xlsx"
echo "wrote /home/user/Order_Id_Mark_Pass_Fail.xlsx"
ls -l "/home/user/Order_Id_Mark_Pass_Fail.xlsx"
