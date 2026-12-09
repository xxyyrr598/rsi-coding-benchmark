#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/View_Person_Organizational_Summary.pdf")"
cp "/solution/assets/gt_0_65d0b490ba1731b751ee.pdf" "/home/user/Desktop/View_Person_Organizational_Summary.pdf"
echo "wrote /home/user/Desktop/View_Person_Organizational_Summary.pdf"
mkdir -p "$(dirname "/home/user/Documents/View_Person_Organizational_Summary.pdf")"
cp "/solution/assets/gt_1_65d0b490ba1731b751ee.pdf" "/home/user/Documents/View_Person_Organizational_Summary.pdf"
echo "wrote /home/user/Documents/View_Person_Organizational_Summary.pdf"
mkdir -p "$(dirname "/home/user/Downloads/View_Person_Organizational_Summary.pdf")"
cp "/solution/assets/gt_2_65d0b490ba1731b751ee.pdf" "/home/user/Downloads/View_Person_Organizational_Summary.pdf"
echo "wrote /home/user/Downloads/View_Person_Organizational_Summary.pdf"
mkdir -p "$(dirname "/home/user/View_Person_Organizational_Summary.pdf")"
cp "/solution/assets/gt_3_65d0b490ba1731b751ee.pdf" "/home/user/View_Person_Organizational_Summary.pdf"
echo "wrote /home/user/View_Person_Organizational_Summary.pdf"
ls -l "/home/user/Desktop/View_Person_Organizational_Summary.pdf" "/home/user/Documents/View_Person_Organizational_Summary.pdf" "/home/user/Downloads/View_Person_Organizational_Summary.pdf" "/home/user/View_Person_Organizational_Summary.pdf"
