#!/bin/bash
set -euo pipefail
cd /testbed
if [ ! -d .git ]; then g=$(find . -maxdepth 3 -type d -name .git -print -quit); test -n "$g"; cd "${g%/.git}"; fi
git apply --check /solution/solution.diff
git apply /solution/solution.diff
