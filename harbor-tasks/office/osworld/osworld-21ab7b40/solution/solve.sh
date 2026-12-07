#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/PeriodRate.xlsx")"
cp "/solution/assets/gt_0_249d9e952ad28096d937.xlsx" "/home/user/PeriodRate.xlsx"
echo "wrote /home/user/PeriodRate.xlsx"
ls -l "/home/user/PeriodRate.xlsx"
