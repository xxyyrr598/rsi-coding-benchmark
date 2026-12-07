#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Padding_Decimals_In_Formular.xlsx")"
cp "/solution/assets/gt_0_ce9ff03b36f760277eb6.xlsx" "/home/user/Padding_Decimals_In_Formular.xlsx"
echo "wrote /home/user/Padding_Decimals_In_Formular.xlsx"
mkdir -p "$(dirname "/home/user/Padding_Decimals_In_Formular-Sheet1.csv")"
cp "/solution/assets/gt_1_ce9ff03b36f760277eb6-Sheet1.csv" "/home/user/Padding_Decimals_In_Formular-Sheet1.csv"
echo "wrote /home/user/Padding_Decimals_In_Formular-Sheet1.csv"
ls -l "/home/user/Padding_Decimals_In_Formular.xlsx" "/home/user/Padding_Decimals_In_Formular-Sheet1.csv"
