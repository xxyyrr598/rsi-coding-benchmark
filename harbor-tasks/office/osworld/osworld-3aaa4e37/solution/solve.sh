#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Export_Calc_to_CSV.csv")"
cp "/solution/assets/gt_0_67e03df3a259dd198da5.csv" "/home/user/Export_Calc_to_CSV.csv"
echo "wrote /home/user/Export_Calc_to_CSV.csv"
ls -l "/home/user/Export_Calc_to_CSV.csv"
