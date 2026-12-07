#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/MaturityDate.xlsx")"
cp "/solution/assets/gt_0_8cf58236b6fe5875e35c.xlsx" "/home/user/MaturityDate.xlsx"
echo "wrote /home/user/MaturityDate.xlsx"
ls -l "/home/user/MaturityDate.xlsx"
