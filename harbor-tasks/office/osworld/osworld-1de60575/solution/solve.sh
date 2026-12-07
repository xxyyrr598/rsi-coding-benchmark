#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/EntireSummerSales.xlsx")"
cp "/solution/assets/gt_0_39aff0b5278999be315e.xlsx" "/home/user/EntireSummerSales.xlsx"
echo "wrote /home/user/EntireSummerSales.xlsx"
ls -l "/home/user/EntireSummerSales.xlsx"
