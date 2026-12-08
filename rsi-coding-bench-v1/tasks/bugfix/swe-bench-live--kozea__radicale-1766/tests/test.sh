#!/bin/bash
set -uo pipefail
mkdir -p /logs/verifier
echo 0 > /logs/verifier/reward.txt
cd /testbed || exit 1
if [ ! -d .git ]; then
  g=$(find . -maxdepth 3 -type d -name .git -print -quit)
  [ -n "$g" ] || exit 1
  cd "${g%/.git}" || exit 1
fi
# Restore every path touched by the test patch, so agent edits to those files
# cannot prevent the patch from applying (matches the upstream SWE-bench harness).
while IFS= read -r _p; do
  [ -n "$_p" ] || continue
  if git cat-file -e "HEAD:$_p" 2>/dev/null; then
    git checkout HEAD -- "$_p" 2>/dev/null || true
  else
    rm -f -- "$_p"
  fi
done < <(sed -n 's|^+++ b/||p' /tests/test.patch)

git apply --check /tests/test.patch || exit 1
git apply /tests/test.patch || exit 1
cd /testbed || exit 1
bash /tests/rebuild.sh > /logs/verifier/rebuild.log 2>&1 || { echo 'rebuild failed'; exit 1; }
bash /tests/run-upstream.sh > /logs/verifier/test.log 2>&1
python /tests/grade.py
