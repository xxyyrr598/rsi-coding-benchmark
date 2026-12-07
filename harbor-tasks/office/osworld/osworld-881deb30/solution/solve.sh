#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Documents/Fundings/supported_rate.xlsx")"
cp "/solution/assets/gt_0_6d4d8fd9ddc5b24ab035.xlsx" "/home/user/Documents/Fundings/supported_rate.xlsx"
echo "wrote /home/user/Documents/Fundings/supported_rate.xlsx"
ls -l "/home/user/Documents/Fundings/supported_rate.xlsx"
