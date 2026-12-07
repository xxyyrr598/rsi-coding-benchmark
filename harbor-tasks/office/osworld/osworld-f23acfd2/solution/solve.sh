#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/69_4.pptx")"
cp "/solution/assets/gt_0_bdce3567e75dc47de5d4.pptx" "/home/user/Desktop/69_4.pptx"
echo "wrote /home/user/Desktop/69_4.pptx"
mkdir -p "$(dirname "/home/user/Desktop/69_4.pptx")"
cp "/solution/assets/gt_1_876122ed13d83294bfdf.pptx" "/home/user/Desktop/69_4.pptx"
echo "wrote /home/user/Desktop/69_4.pptx"
mkdir -p "$(dirname "/home/user/Desktop/69_4.pptx")"
cp "/solution/assets/gt_2_9acd43f03915515dfea0.pptx" "/home/user/Desktop/69_4.pptx"
echo "wrote /home/user/Desktop/69_4.pptx"
mkdir -p "$(dirname "/home/user/Desktop/69_4.pptx")"
cp "/solution/assets/gt_3_836c5e7d695f1f9637e3.pptx" "/home/user/Desktop/69_4.pptx"
echo "wrote /home/user/Desktop/69_4.pptx"
ls -l "/home/user/Desktop/69_4.pptx" "/home/user/Desktop/69_4.pptx" "/home/user/Desktop/69_4.pptx" "/home/user/Desktop/69_4.pptx"
