#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Quarterly_Product_Sales_by_Zone.xlsx")"
cp "/solution/assets/gt_0_7513159a343fe3b3b387.xlsx" "/home/user/Quarterly_Product_Sales_by_Zone.xlsx"
echo "wrote /home/user/Quarterly_Product_Sales_by_Zone.xlsx"
ls -l "/home/user/Quarterly_Product_Sales_by_Zone.xlsx"
