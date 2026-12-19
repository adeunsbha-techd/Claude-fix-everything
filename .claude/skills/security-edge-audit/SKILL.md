---
name: security-edge-audit
description: Fast OWASP security review, secret-leak guard, and edge-case matrix for code touching APIs, auth, SQL, shell, HTML, files, or user input.
---
# Security & Edge-Case Audit

Run before declaring any I/O, auth, DB, shell, template, upload, or concurrency change complete.

## Fast Triage
Load `references/checklist.md` for stack-specific checks. Always verify:
1. **Secrets:** zero hardcoded keys/tokens/passwords; `.env` not printed, logged, or committed; redacted error logs.
2. **Injection:** parameterized SQL queries, no shell string concatenation (`exec`/`system`/`shell=True` with user input), escaped HTML/templates.
3. **Access Control:** authentication & per-resource authorization checked server-side on every mutating/private endpoint (no IDOR / missing role check).
4. **Path & SSRF safety:** resolve & validate file paths against allowlisted root; reject internal/private URLs when fetching user-supplied links.
5. **Edge-case matrix:**
   - Null / undefined / missing fields / wrong types
   - Empty string / empty array / zero / negative / `NaN` / `Infinity`
   - Boundary & off-by-one (`0`, `len-1`, `len`, max int, pagination)
   - Encoding / unicode / emojis / RTL / CRLF / whitespace-only
   - Concurrency / duplicate submit / retry / timeout / partial failure
   - Permission denied / disk full / network offline / malformed payload

## Output Format
Report findings in a compact table ordered Critical -> Low (skip clean items):
`| Sev | file:line | Risk / Edge Case | Minimal Fix |`
Never say "100% secure"; state exact scope checked and what remains outside scope.
