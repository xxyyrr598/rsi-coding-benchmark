#!/bin/bash
# Reference solution: the upstream ground-truth artifact(s) for this task
# are complete deliverables, so they are placed at the paths the task
# requires. Source: tests/expected/ (upstream OSWorld file cache).
set -euo pipefail

mkdir -p "$(dirname "/home/user/Desktop/problematic/Invoice # 243729.pdf")"
cp "/solution/assets/gt_0_50d387fa76414ff03dcb.pdf" "/home/user/Desktop/problematic/Invoice # 243729.pdf"
echo "wrote /home/user/Desktop/problematic/Invoice # 243729.pdf"
ls -l "/home/user/Desktop/problematic/Invoice # 243729.pdf"
