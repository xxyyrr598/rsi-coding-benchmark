#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/FutureValue.xlsx")"
cp "/solution/assets/gt_0_2056b61ec4fe2dda71c1.xlsx" "/home/user/FutureValue.xlsx"
echo "wrote /home/user/FutureValue.xlsx"
ls -l "/home/user/FutureValue.xlsx"
