#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/SmallBalanceSheet.xlsx")"
cp "/solution/assets/gt_0_86f8cef01a7c070bf39c.xlsx" "/home/user/SmallBalanceSheet.xlsx"
echo "wrote /home/user/SmallBalanceSheet.xlsx"
ls -l "/home/user/SmallBalanceSheet.xlsx"
