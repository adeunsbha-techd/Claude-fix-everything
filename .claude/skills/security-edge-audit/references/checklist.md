# Stack-Specific Security Quick Checklist

## Web / JS / TS
- Avoid `dangerouslySetInnerHTML`, `innerHTML`, `eval`, `new Function`, unvalidated `href`/`src` (`javascript:`).
- Guard prototype pollution (`__proto__`, `constructor`, `prototype`) on deep merges/object lookups.
- Cookies: `HttpOnly`, `Secure`, `SameSite`; verify CSRF protection on state-changing routes.
- Validate request bodies (schema/size limits) on server; never trust client-only checks.

## Python
- Never use `subprocess(..., shell=True)` with interpolated data; pass arg list.
- Avoid `pickle.loads`, `yaml.load` (use `yaml.safe_load`), `eval`/`exec` on untrusted input.
- Use `pathlib.Path.resolve().is_relative_to(base)` for file path checks.
- Set explicit `timeout=` on `requests`/HTTP calls.

## Java / Kotlin
- Use `PreparedStatement` with bound `?` parameters, never string-concatenated SQL.
- Disable external entities (XXE) on XML parsers.
- Avoid Java native deserialization (`ObjectInputStream`) on untrusted bytes.
- Never log auth headers, tokens, or stack traces directly to end users.

## SQL / Migrations
- Index foreign keys / hot filters; avoid `SELECT *` on wide production tables.
- Make migrations reversible or additive first (expand-contract) for zero-downtime safety.
- Bound `LIMIT`/pagination; prevent unbounded deletes/updates without `WHERE`.

## Shell / Scripts
- Quote all expansions (`"$var"`), enable `set -euo pipefail`, avoid `eval` on external input.
- Guard `rm -rf "$dir"` against empty/root variables (`: "${dir:?}"`).
