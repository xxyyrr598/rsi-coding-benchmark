#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/workbook-with-sample-database.xlsx")"
cp "/solution/assets/gt_0_6b80237b9c843565720e.xlsx" "/home/user/Desktop/workbook-with-sample-database.xlsx"
echo "wrote /home/user/Desktop/workbook-with-sample-database.xlsx"
ls -l "/home/user/Desktop/workbook-with-sample-database.xlsx"
