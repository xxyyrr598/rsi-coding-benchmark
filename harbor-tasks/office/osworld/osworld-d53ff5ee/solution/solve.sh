#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/presentation_instruction_2023_Feb.docx")"
cp "/solution/assets/gt_0_21d748ab6888db62f0ec.docx" "/home/user/Desktop/presentation_instruction_2023_Feb.docx"
echo "wrote /home/user/Desktop/presentation_instruction_2023_Feb.docx"
ls -l "/home/user/Desktop/presentation_instruction_2023_Feb.docx"
