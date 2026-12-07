#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Customers_New_7digit_Id.xlsx")"
cp "/solution/assets/gt_0_085d8edf899cff6d3e0f.xlsx" "/home/user/Customers_New_7digit_Id.xlsx"
echo "wrote /home/user/Customers_New_7digit_Id.xlsx"
mkdir -p "$(dirname "/home/user/Customers_New_7digit_Id-Sheet1.csv")"
cp "/solution/assets/gt_1_085d8edf899cff6d3e0f-Sheet1.csv" "/home/user/Customers_New_7digit_Id-Sheet1.csv"
echo "wrote /home/user/Customers_New_7digit_Id-Sheet1.csv"
ls -l "/home/user/Customers_New_7digit_Id.xlsx" "/home/user/Customers_New_7digit_Id-Sheet1.csv"
