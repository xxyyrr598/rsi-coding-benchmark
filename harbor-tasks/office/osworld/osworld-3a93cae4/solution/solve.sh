#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/Course Timetable.xlsx")"
cp "/solution/assets/gt_0_69e7d0b184a31293b1ab.xlsx" "/home/user/Desktop/Course Timetable.xlsx"
echo "wrote /home/user/Desktop/Course Timetable.xlsx"
mkdir -p "$(dirname "/home/user/Desktop/Course Timetable.xlsx")"
cp "/solution/assets/gt_1_5ad948008a792ceed439.xlsx" "/home/user/Desktop/Course Timetable.xlsx"
echo "wrote /home/user/Desktop/Course Timetable.xlsx"
mkdir -p "$(dirname "/home/user/Desktop/Course Timetable.xlsx")"
cp "/solution/assets/gt_2_3ca1e14a47b0b50eb27f.xlsx" "/home/user/Desktop/Course Timetable.xlsx"
echo "wrote /home/user/Desktop/Course Timetable.xlsx"
ls -l "/home/user/Desktop/Course Timetable.xlsx" "/home/user/Desktop/Course Timetable.xlsx" "/home/user/Desktop/Course Timetable.xlsx"
