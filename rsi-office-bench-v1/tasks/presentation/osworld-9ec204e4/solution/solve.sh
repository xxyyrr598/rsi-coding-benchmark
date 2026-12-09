#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/MLA_Workshop_061X_Works_Cited.pptx")"
cp "/solution/assets/gt_0_ca7763fab8f80f1c30b2.pptx" "/home/user/Desktop/MLA_Workshop_061X_Works_Cited.pptx"
echo "wrote /home/user/Desktop/MLA_Workshop_061X_Works_Cited.pptx"
mkdir -p "$(dirname "/home/user/Desktop/MLA_Workshop_061X_Works_Cited.pptx")"
cp "/solution/assets/gt_1_7aa91d514355bb94f149.pptx" "/home/user/Desktop/MLA_Workshop_061X_Works_Cited.pptx"
echo "wrote /home/user/Desktop/MLA_Workshop_061X_Works_Cited.pptx"
ls -l "/home/user/Desktop/MLA_Workshop_061X_Works_Cited.pptx" "/home/user/Desktop/MLA_Workshop_061X_Works_Cited.pptx"
