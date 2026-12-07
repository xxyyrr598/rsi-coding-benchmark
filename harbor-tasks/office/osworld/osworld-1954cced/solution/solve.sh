#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Invoices.xlsx")"
cp "/solution/assets/gt_0_d89eb23726d73821f987.xlsx" "/home/user/Invoices.xlsx"
echo "wrote /home/user/Invoices.xlsx"
ls -l "/home/user/Invoices.xlsx"
