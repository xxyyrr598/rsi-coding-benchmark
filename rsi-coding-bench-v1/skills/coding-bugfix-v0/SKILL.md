---
name: coding-bugfix-v0
description: Fix incorrect existing behavior, errors, or compatibility issues in a code repository.
---

# Bug Fixing

1. Look for the code that seems related to the reported problem.
2. Change it so the problem goes away.
3. Run a test if one is available.

## Hard rule

Never copy the answer from the upstream project this task was derived from. Do not fetch, clone, or look up the original fix commit or reference patch from any public source, and do not search the local git object database for commits after the current `HEAD`. Solve the task using only the files already in the workspace.
