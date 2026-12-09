#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/note-taking-strategies.pptx")"
cp "/solution/assets/gt_0_3478afefa4c2266beb77.pptx" "/home/user/Desktop/note-taking-strategies.pptx"
echo "wrote /home/user/Desktop/note-taking-strategies.pptx"
ls -l "/home/user/Desktop/note-taking-strategies.pptx"
