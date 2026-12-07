#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/WeeklySales.xlsx")"
cp "/solution/assets/gt_0_50f1054b8a44b4565e83.xlsx" "/home/user/WeeklySales.xlsx"
echo "wrote /home/user/WeeklySales.xlsx"
ls -l "/home/user/WeeklySales.xlsx"
