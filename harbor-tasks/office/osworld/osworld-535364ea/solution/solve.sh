#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/SummerSales.xlsx")"
cp "/solution/assets/gt_0_af9b69f2a715e38c9ea3.xlsx" "/home/user/SummerSales.xlsx"
echo "wrote /home/user/SummerSales.xlsx"
ls -l "/home/user/SummerSales.xlsx"
