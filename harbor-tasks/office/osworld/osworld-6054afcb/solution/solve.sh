#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Date_Budget_Variance_HideNA.xlsx")"
cp "/solution/assets/gt_0_ae4ce0788b979db4fcd0.xlsx" "/home/user/Date_Budget_Variance_HideNA.xlsx"
echo "wrote /home/user/Date_Budget_Variance_HideNA.xlsx"
ls -l "/home/user/Date_Budget_Variance_HideNA.xlsx"
