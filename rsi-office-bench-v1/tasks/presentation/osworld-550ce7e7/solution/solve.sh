#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/New_Club_Spring_2018_Training.pptx")"
cp "/solution/assets/gt_0_505c09638a7ea8669203.data" "/home/user/Desktop/New_Club_Spring_2018_Training.pptx"
echo "wrote /home/user/Desktop/New_Club_Spring_2018_Training.pptx"
mkdir -p "$(dirname "/home/user/Desktop/New_Club_Spring_2018_Training.pptx")"
cp "/solution/assets/gt_1_69e9f321c4437362ddcf.pptx" "/home/user/Desktop/New_Club_Spring_2018_Training.pptx"
echo "wrote /home/user/Desktop/New_Club_Spring_2018_Training.pptx"
ls -l "/home/user/Desktop/New_Club_Spring_2018_Training.pptx" "/home/user/Desktop/New_Club_Spring_2018_Training.pptx"
