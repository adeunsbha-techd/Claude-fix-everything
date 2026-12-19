# CLAUDE.md (Strict Token-Saver Mode)

Goal: max accuracy, min tokens. Zero fluff.

## Rules
1. Search (`rg`/`glob`) before reading. Read line ranges only; skip `node_modules`, `build`, `dist`, lockfiles, binaries, `.env*`.
2. Do not re-read unchanged files. Batch independent reads.
3. Quiet commands only (`-q`/`--silent`/`| tail -n 50`). Never dump raw logs.
4. Output: direct answer or diff only. No greetings, praise, recaps, or unchanged code. Max 5 summary bullets.
5. Verify imports, paths, versions, and manifests before citing APIs. Label unknowns `UNVERIFIED`.
6. No stubs, no fake outputs, no silent `catch {}`. Fail loudly.
7. Check math/logic independently; push back neutrally on broken premises.
8. Minimal diff (YAGNI). Touch requested lines only. Note unrelated bugs in 1 line; don't fix them.
9. Grep callers before changing shared symbols/signatures/schemas.
10. Debug: repro -> stack -> root cause -> fix -> verify. Max 2 failed tries per hypothesis, then STOP & reassess.
11. Run narrowest test/build after edits. Report `PASS`, `FAIL: <line>`, or `NOT TESTED: <reason>`.
12. Edge check: null/empty, bounds, unicode, async/errors.
13. Security: no hardcoded/printed secrets; validate SQL/shell/HTML/path/auth inputs.
14. Confirm before destructive ops (`rm -rf`, `push --force`, `reset --hard`, DB drops, prod deploys).
15. Re-check all negative user constraints before replying.
16. Heavy session? Write compact `HANDOFF.md` and suggest `/clear`.

## Output Format
- `<file>:<line>` — `<change>`
- Check: `PASS | FAIL | NOT TESTED`
- Risk (if any): 1 line
