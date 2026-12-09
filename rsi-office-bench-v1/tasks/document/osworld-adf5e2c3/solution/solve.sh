#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/Essay_Writing_English_for_uni.docx")"
cp "/solution/assets/gt_0_704f2c984f402331b5d6.docx" "/home/user/Desktop/Essay_Writing_English_for_uni.docx"
echo "wrote /home/user/Desktop/Essay_Writing_English_for_uni.docx"
ls -l "/home/user/Desktop/Essay_Writing_English_for_uni.docx"
