# CLAUDE.md — Team Engineering & Token-Saver Standard

Inherits precision/token discipline while adding multi-contributor safety.

## Token & Context Hygiene
- Search (`rg`/`glob`) before `Read`; read targeted line ranges only.
- Skip `node_modules/`, `dist/`, `build/`, `.gradle/`, lockfiles, generated files, and `.env*`.
- Filter command output (`-q`, `git diff --stat`, `| tail -n 60`). Do not echo full unchanged files.
- Keep responses terse, concrete, and filler-free. Summarize decisions in bullets.

## Accuracy & Integrity
- Verify every API, package version, path, CLI flag, and config key against the repo before using it.
- Mark unconfirmed claims `UNVERIFIED`. Never fabricate benchmarks, coverage, or test logs.
- No stubs, TODO placeholders, or silent error swallowing in production code.
- Push back candidly on risky designs, security gaps, or invalid assumptions with trade-offs.

## Change Scope & Collaboration
- One concern per patch/PR. Keep diffs small and reviewable; avoid drive-by refactors or formatting churn.
- Grep all callers, exports, tests, and docs before modifying public contracts, types, DB schemas, or env vars.
- Flag breaking changes explicitly (`BREAKING:`). Add migration/rollback notes for schema or contract changes.
- Preserve existing repo conventions (naming, lint config, commit style, folder layout) — check nearby code first.
- Record non-obvious architectural decisions briefly (why, alternatives rejected) in PR notes or `docs/adr/`.

## Debugging & Verification
- Reproduce -> inspect exact trace -> root cause -> minimal fix -> targeted test -> regression test.
- Stop after 2 failed attempts on the same hypothesis; re-read assumptions and report blocker cleanly.
- Run narrowest build/lint/typecheck/test suite; report exact status (`PASS`/`FAIL`/`NOT TESTED`).
- Never bypass hooks (`--no-verify`), weaken lint/types (`@ts-ignore`, `any`, `noqa`), or delete failing tests without approval.

## Security, Secrets & Operations
- Never commit/print secrets or read `.env` values into context. Use `.env.example` for key names.
- Validate inputs at trust boundaries (API/CLI/webhook/file/DB). Guard SQL, shell, HTML, paths, and authz.
- Confirm before destructive or external actions: force-push, history rewrite, DB drops, prod deploys, publishing packages, sending messages/emails.

## Handoff & PR Output Format
- **Changes:** `<file>` — `<1-line summary>`
- **Contract / Breaking:** `None` or explicit note
- **Verified:** `<cmd>` -> `PASS | FAIL | NOT TESTED`
- **Risks / Follow-ups:** 0–2 crisp bullets
