#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/IncomeStatement2.xlsx")"
cp "/solution/assets/gt_0_ee5ae3b8580f675b622a.xlsx" "/home/user/IncomeStatement2.xlsx"
echo "wrote /home/user/IncomeStatement2.xlsx"
ls -l "/home/user/IncomeStatement2.xlsx"
