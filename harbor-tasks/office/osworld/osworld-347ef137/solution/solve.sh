#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Create_column_charts_using_statistics.xlsx")"
cp "/solution/assets/gt_0_7e2ed18edc476a140691.xlsx" "/home/user/Create_column_charts_using_statistics.xlsx"
echo "wrote /home/user/Create_column_charts_using_statistics.xlsx"
ls -l "/home/user/Create_column_charts_using_statistics.xlsx"
