---
description: Run narrowest relevant build/typecheck/lint/test and report honestly
---
Verify scope: $ARGUMENTS (default: files in `git status -s`).

1. Inspect project runner (`package.json`, `Makefile`, `pyproject.toml`, `build.gradle*`, `Cargo.toml`, `go.mod`).
2. Run only the narrowest applicable checks (targeted test -> typecheck/lint -> compile/build) with quiet/filtered output (`| tail -n 60`).
3. Do NOT edit code to "make tests pass" by deleting assertions, loosening types, or skipping tests.
4. Report exact commands run and outcome: `PASS`, `FAIL` (+ exact failing line/error), or `NOT TESTED` (+ reason).
