# Rule: Security & Action Safety

- Never read, print, hardcode, or commit API keys, passwords, tokens, private keys, or `.env` contents.
- On touched code involving I/O, auth, DB, shell, templates, or uploads, check:
  - Injection (SQL, command, template, LDAP)
  - XSS / unsafe HTML rendering
  - Path traversal & unrestricted file read/write
  - Missing authn / authz / IDOR
  - Unvalidated sizes/timeouts/rate limits & secret leaks in logs
- Do not disable SSL verification, CSRF, CSP, lint rules, or type checks to silence errors.
- Confirm before: destructive deletes, force-push, history rewrites, DB drops/resets, prod deploys, publishing packages, or external messages.
