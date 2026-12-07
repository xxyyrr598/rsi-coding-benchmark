#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Represent_in_millions_billions.xlsx")"
cp "/solution/assets/gt_0_4a479edb44fe956bcc48.xlsx" "/home/user/Represent_in_millions_billions.xlsx"
echo "wrote /home/user/Represent_in_millions_billions.xlsx"
mkdir -p "$(dirname "/home/user/Represent_in_millions_billions-Sheet1.csv")"
cp "/solution/assets/gt_1_4a479edb44fe956bcc48-Sheet1.csv" "/home/user/Represent_in_millions_billions-Sheet1.csv"
echo "wrote /home/user/Represent_in_millions_billions-Sheet1.csv"
ls -l "/home/user/Represent_in_millions_billions.xlsx" "/home/user/Represent_in_millions_billions-Sheet1.csv"
