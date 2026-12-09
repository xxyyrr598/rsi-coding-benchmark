#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/CCHU9045_Course_Outline_2019-20.docx")"
cp "/solution/assets/gt_0_7a393a4ddf756d2306db.docx" "/home/user/Desktop/CCHU9045_Course_Outline_2019-20.docx"
echo "wrote /home/user/Desktop/CCHU9045_Course_Outline_2019-20.docx"
ls -l "/home/user/Desktop/CCHU9045_Course_Outline_2019-20.docx"
