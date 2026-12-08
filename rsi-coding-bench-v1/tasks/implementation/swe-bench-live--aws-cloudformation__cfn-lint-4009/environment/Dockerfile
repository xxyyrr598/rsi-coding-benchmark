FROM starryzhang/sweb.eval.x86_64.aws-cloudformation_1776_cfn-lint-4009@sha256:880b7bf3de044be24521ff994d2bc3c671e4a8127bdc12ff668f00c391f22ef4
WORKDIR /testbed

# Reference-solution leak guard: the SWE-bench style images ship the upstream
# repository with every later commit still reachable in .git, so an agent can
# simply `git apply` the real fix (and its tests). Detach HEAD, drop every other
# ref (deleting symbolically-referenced ones such as refs/remotes/origin/HEAD
# without dereferencing, so the target order cannot leave a dangling ref),
# expire the reflog and prune the objects so only the base commit survives.
RUN cd /testbed \
 && base="$(git rev-parse HEAD)" \
 && git update-ref --no-deref HEAD "$base" \
 && git for-each-ref --format='%(refname)' | while read -r r; do git update-ref --no-deref -d "$r" || true; done \
 && (git remote remove origin || true) \
 && git reflog expire --expire=now --all \
 && git gc --prune=now --quiet \
 && git prune --expire=now \
 && test "$(git fsck --unreachable --no-reflogs 2>/dev/null | grep -c 'unreachable commit' || true)" = "0" \
 && echo "git history scrubbed: $(git rev-list --all --count) commits reachable"

