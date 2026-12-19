---
description: Inspect current git diff to remove debug leftovers and scope creep
---
Inspect `git status -s` and `git diff --stat`, then inspect changed hunks only.

Flag (and remove only after stating what will be cut, unless clearly leftover debug noise):
- Leftover `console.log` / `print` / `println` / temp files
- Unrequested formatting churn or unrelated edits
- Commented-out dead code, unused imports, TODO stubs
- Hardcoded secrets or `.env` leaks

Output compact bullets: `[file:line] action` + final `git diff --stat` expectation.
