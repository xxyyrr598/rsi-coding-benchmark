#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Name_Order_Id_move_column.xlsx")"
cp "/solution/assets/gt_0_0fe900a5007884994cf3.xlsx" "/home/user/Name_Order_Id_move_column.xlsx"
echo "wrote /home/user/Name_Order_Id_move_column.xlsx"
ls -l "/home/user/Name_Order_Id_move_column.xlsx"
