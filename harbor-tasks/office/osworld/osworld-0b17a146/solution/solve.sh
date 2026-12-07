#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/H2O_Factsheet_WA.docx")"
cp "/solution/assets/gt_0_0b0667587b43559271fe.docx" "/home/user/Desktop/H2O_Factsheet_WA.docx"
echo "wrote /home/user/Desktop/H2O_Factsheet_WA.docx"
mkdir -p "$(dirname "/home/user/Desktop/H2O_Factsheet_WA.docx")"
cp "/solution/assets/gt_1_0b0667587b43559271fe.docx" "/home/user/Desktop/H2O_Factsheet_WA.docx"
echo "wrote /home/user/Desktop/H2O_Factsheet_WA.docx"
ls -l "/home/user/Desktop/H2O_Factsheet_WA.docx" "/home/user/Desktop/H2O_Factsheet_WA.docx"
