#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/Graphemes_Sound_Letter_Patterns.docx")"
cp "/solution/assets/gt_0_bb8c8eaaee2542083d34.docx" "/home/user/Desktop/Graphemes_Sound_Letter_Patterns.docx"
echo "wrote /home/user/Desktop/Graphemes_Sound_Letter_Patterns.docx"
mkdir -p "$(dirname "/home/user/Desktop/Graphemes_Sound_Letter_Patterns.docx")"
cp "/solution/assets/gt_1_b687c38af708e3806531.docx" "/home/user/Desktop/Graphemes_Sound_Letter_Patterns.docx"
echo "wrote /home/user/Desktop/Graphemes_Sound_Letter_Patterns.docx"
ls -l "/home/user/Desktop/Graphemes_Sound_Letter_Patterns.docx" "/home/user/Desktop/Graphemes_Sound_Letter_Patterns.docx"
