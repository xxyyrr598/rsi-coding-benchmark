#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/sample-recruitment-phone-script.odt")"
cp "/solution/assets/gt_0_eca4f5a6d6648693c7d5.odt" "/home/user/Desktop/sample-recruitment-phone-script.odt"
echo "wrote /home/user/Desktop/sample-recruitment-phone-script.odt"
ls -l "/home/user/Desktop/sample-recruitment-phone-script.odt"
