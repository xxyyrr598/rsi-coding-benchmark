#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Calendar_Highlight_Weekend_Days.xlsx")"
cp "/solution/assets/gt_0_b61d79f37d48504673d3.xlsx" "/home/user/Calendar_Highlight_Weekend_Days.xlsx"
echo "wrote /home/user/Calendar_Highlight_Weekend_Days.xlsx"
ls -l "/home/user/Calendar_Highlight_Weekend_Days.xlsx"
