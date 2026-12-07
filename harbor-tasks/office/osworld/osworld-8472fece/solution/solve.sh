#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/Dolch_Sight_Words_Primer.docx")"
cp "/solution/assets/gt_0_718cd3cda4513c52a7a4.docx" "/home/user/Desktop/Dolch_Sight_Words_Primer.docx"
echo "wrote /home/user/Desktop/Dolch_Sight_Words_Primer.docx"
ls -l "/home/user/Desktop/Dolch_Sight_Words_Primer.docx"
