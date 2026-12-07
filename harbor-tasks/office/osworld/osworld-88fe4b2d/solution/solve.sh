#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/CCCH9003_Tutorial_guidelines.docx")"
cp "/solution/assets/gt_0_8197de1fdb3421027eaf.docx" "/home/user/Desktop/CCCH9003_Tutorial_guidelines.docx"
echo "wrote /home/user/Desktop/CCCH9003_Tutorial_guidelines.docx"
mkdir -p "$(dirname "/home/user/Desktop/CCCH9003_Tutorial_guidelines.docx")"
cp "/solution/assets/gt_1_a31441dfde54db26a327.docx" "/home/user/Desktop/CCCH9003_Tutorial_guidelines.docx"
echo "wrote /home/user/Desktop/CCCH9003_Tutorial_guidelines.docx"
mkdir -p "$(dirname "/home/user/Desktop/CCCH9003_Tutorial_guidelines.docx")"
cp "/solution/assets/gt_2_fd89cbf521c4982ba3f0.docx" "/home/user/Desktop/CCCH9003_Tutorial_guidelines.docx"
echo "wrote /home/user/Desktop/CCCH9003_Tutorial_guidelines.docx"
mkdir -p "$(dirname "/home/user/Desktop/CCCH9003_Tutorial_guidelines.docx")"
cp "/solution/assets/gt_3_12332a516f93c0f26402.docx" "/home/user/Desktop/CCCH9003_Tutorial_guidelines.docx"
echo "wrote /home/user/Desktop/CCCH9003_Tutorial_guidelines.docx"
ls -l "/home/user/Desktop/CCCH9003_Tutorial_guidelines.docx" "/home/user/Desktop/CCCH9003_Tutorial_guidelines.docx" "/home/user/Desktop/CCCH9003_Tutorial_guidelines.docx" "/home/user/Desktop/CCCH9003_Tutorial_guidelines.docx"
