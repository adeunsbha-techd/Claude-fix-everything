---
description: Root-cause-first minimal bug fix (anti-loop, verified)
---
Fix the reported bug: $ARGUMENTS

Workflow:
1. Locate exact files via `rg`/`glob` (no blind whole-repo reads).
2. Read the error/stack and relevant lines only.
3. State 1 concrete root-cause hypothesis (`file:line` + why).
4. Apply the smallest targeted fix — zero unrelated refactors, zero stubs.
5. Check callers if any shared symbol changed.
6. Run the narrowest repro/test/build command. If 2 attempts fail on the same hypothesis, STOP and report blocker + diagnostic command.
7. Reply in <=6 lines: root cause, edited `file:line`, verification status (`PASS`/`FAIL`/`NOT TESTED`), any 1-line residual risk.
