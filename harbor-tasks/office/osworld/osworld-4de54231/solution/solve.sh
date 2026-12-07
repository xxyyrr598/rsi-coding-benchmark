#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/RampUpAndDown.xlsx")"
cp "/solution/assets/gt_0_297eec1e2d86407f558b.xlsx" "/home/user/RampUpAndDown.xlsx"
echo "wrote /home/user/RampUpAndDown.xlsx"
ls -l "/home/user/RampUpAndDown.xlsx"
