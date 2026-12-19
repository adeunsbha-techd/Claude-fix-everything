---
name: root-cause-debugger
description: Systematic bug fixing that prevents shotgun edits and infinite retry loops. Use on crashes, stack traces, build failures, flaky tests, or recurring bugs.
---
# Root-Cause Debugger (Anti-Loop)

Fix the cause, never the symptom.

## Protocol
1. **Reproduce & capture exact failure:** obtain the exact error message, failing test/command, exit code, and stack trace (trimmed to relevant frames; strip vendor/framework noise).
2. **Read the failing code path:** open only the files and lines on the call path (`file:line` from trace) plus immediate inputs/types.
3. **Form 1 falsifiable hypothesis:** state `Cause: <mechanism> at <file:line>. Evidence: <line/log>. Prediction: <what changes if fixed>.`
4. **Apply the smallest fix:** fix the root cause without silencing errors, loosening types, deleting assertions, or rewriting unrelated code.
5. **Verify:** re-run the exact failing repro first, then the narrowest surrounding test/build.
6. **Cleanup:** remove temporary logs, commented trials, and scratch files.

## 2-Strike Anti-Loop Rule
- Track attempts mentally (or in `HANDOFF.md` for long bugs).
- If **2 edits fail on the same hypothesis**: **STOP editing.**
- Re-check: Did the error actually change? Are you editing the file that runs (stale build/cache/wrong branch/wrong env)? Is a dependency version or hidden config overriding behavior?
- Report clearly:
  - What failed (exact line)
  - What 2 hypotheses were ruled out
  - Exact diagnostic command or info needed next

## Red Flags (Stop Immediately)
- Adding `try/catch {}` to hide a crash
- Adding random `sleep()` / `setTimeout()` to mask a race condition
- Upgrading major dependencies blindly to fix a local bug
- Editing test expectations to match broken output
- Guessing values when logs can be inspected
