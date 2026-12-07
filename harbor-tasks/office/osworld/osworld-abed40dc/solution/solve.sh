#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Names_Duplicate_Unique.xlsx")"
cp "/solution/assets/gt_0_98286c778082f11e27a5.xlsx" "/home/user/Names_Duplicate_Unique.xlsx"
echo "wrote /home/user/Names_Duplicate_Unique.xlsx"
ls -l "/home/user/Names_Duplicate_Unique.xlsx"
