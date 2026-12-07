#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/my_bookkeeping.xlsx")"
cp "/solution/assets/gt_0_f0264575026c6d640664.xlsx" "/home/user/Desktop/my_bookkeeping.xlsx"
echo "wrote /home/user/Desktop/my_bookkeeping.xlsx"
ls -l "/home/user/Desktop/my_bookkeeping.xlsx"
