#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/VLOOKUP_Fill_the_form.xlsx")"
cp "/solution/assets/gt_0_287fc945537d1be6e037.xlsx" "/home/user/VLOOKUP_Fill_the_form.xlsx"
echo "wrote /home/user/VLOOKUP_Fill_the_form.xlsx"
ls -l "/home/user/VLOOKUP_Fill_the_form.xlsx"
