#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/NetIncome.xlsx")"
cp "/solution/assets/gt_0_636790b4f5d90904cdf1.xlsx" "/home/user/NetIncome.xlsx"
echo "wrote /home/user/NetIncome.xlsx"
ls -l "/home/user/NetIncome.xlsx"
