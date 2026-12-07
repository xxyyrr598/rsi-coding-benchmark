#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Arrang_Value_min_to_max.xlsx")"
cp "/solution/assets/gt_0_0ea65528b86942ba6de8.xlsx" "/home/user/Arrang_Value_min_to_max.xlsx"
echo "wrote /home/user/Arrang_Value_min_to_max.xlsx"
ls -l "/home/user/Arrang_Value_min_to_max.xlsx"
