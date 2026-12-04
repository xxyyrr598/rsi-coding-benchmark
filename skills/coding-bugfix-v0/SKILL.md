---
name: coding-bugfix-v0
description: Fix incorrect existing behavior, errors, or compatibility issues in a code repository.
---

# Bug Fixing

1. Locate the relevant code and tests. When feasible, reproduce the problem with a minimal example or an existing test.
2. Compare the actual behavior with the expected behavior, identify the root cause, and fix it while preserving existing interfaces and correct behavior.
3. Run the tests most relevant to the issue, then run regression tests as time permits. If appropriate tests are missing, add coverage for the problem and its important edge cases.
4. Review the final changes and report what was changed and verified. Do not claim that unrun checks passed.
