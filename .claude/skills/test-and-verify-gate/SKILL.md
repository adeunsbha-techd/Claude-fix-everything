---
name: test-and-verify-gate
description: Enforce real build/lint/typecheck/test verification after edits and prevent false "fixed" claims. Use before completing code tasks.
---
# Test & Verify Gate

Code is not done until verified or explicitly flagged `NOT TESTED`.

## Verification Ladder (Fastest -> Broadest)
1. **Targeted check:** run the single unit/integration test or script reproducing the changed behavior.
2. **Static check:** typecheck / lint / compile (`tsc --noEmit`, `ruff`/`mypy`, `./gradlew compileJava`, `go vet`, `cargo check`).
3. **Broader regression check:** run affected module tests when shared code, schemas, or exports changed.
4. **Diff check:** `git status -s && git diff --stat` to ensure no stray files or unintended edits.

## Anti-Cheating Rules
- Never delete, skip (`.skip`, `@Disabled`), or weaken failing assertions unless the requirement itself changed.
- Never mask errors with `@ts-ignore`, `any`, `# type: ignore`, or `--no-verify` just to get green output.
- If a test environment, SDK, DB, or runtime is unavailable, report:
  `NOT TESTED — reason: <missing tool/env>. Run: <exact command>.`

## Adding Tests (When Appropriate)
- Bug fix -> add 1 focused regression test reproducing the original failure (if a test suite exists).
- New logic -> cover happy path + 2–3 highest-risk edge cases (empty/null, boundary, error path).
- Do not write brittle mock-heavy tests that assert implementation internals instead of behavior.

## Completion Line
Always end verification with exact status:
`Verified: <cmd> -> PASS | FAIL (<exact error>) | NOT TESTED (<reason>)`
