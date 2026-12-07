#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/BoomerangSales.xlsx")"
cp "/solution/assets/gt_0_cb6086ebf5e1f6315460.xlsx" "/home/user/BoomerangSales.xlsx"
echo "wrote /home/user/BoomerangSales.xlsx"
ls -l "/home/user/BoomerangSales.xlsx"
