---
description: Candid review for bugs, security, perf, edge cases & bloat
---
Audit target: $ARGUMENTS (default: current `git diff`).

Check strictly:
1. Bugs & logic errors (off-by-one, null/empty, async/race, swallowed errors).
2. Security (secrets, injection, XSS, path traversal, authz, unsafe eval).
3. Regressions & breaking changes (callers, schemas, public APIs).
4. Performance (N+1, unbounded loops/memory, blocking I/O, redundant renders).
5. Bloat/over-engineering (dead code, unused helpers, unrequested abstractions).

Output table only (skip clean items; max 10 findings ordered by severity):
`| Sev | file:line | Issue | Minimal Fix |`
End with `Verdict: SHIP | FIX FIRST` + 1-line reason. No flattery.
