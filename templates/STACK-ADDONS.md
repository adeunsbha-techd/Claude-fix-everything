# Stack Add-Ons (Copy 4–8 Lines into Your Project `CLAUDE.md`)

Keep only the section matching your repo to avoid wasting tokens.

## JavaScript / TypeScript (Node, React, Next.js)
- Check `package.json` scripts & lockfile (`npm`/`pnpm`/`yarn`/`bun`) before running commands.
- Prefer `tsc --noEmit` + single-file test run over full watch mode.
- Avoid `any`, `@ts-ignore`, and unrequested dependencies. Match existing ESM/CJS style.

## Python
- Inspect `pyproject.toml`/`requirements.txt` and active venv (`.venv`) before installing or importing.
- Run `pytest -q --tb=short <file>` and `ruff check --output-format=concise <file>`.
- Pass explicit `timeout=` on network calls; never use `shell=True` with dynamic strings.

## Java / Kotlin / Gradle (incl. Minecraft Mods & Android)
- Check `build.gradle(.kts)` and `gradle.properties` for exact JDK, Loader/API, and mapping versions.
- Run targeted Gradle tasks with `-q --console=plain 2>&1 | tail -n 80`. Do not wipe `.gradle/` cache unless corrupted.
- Verify target version APIs before editing mixins/hooks/manifests (APIs break between minor/major releases).

## Android / Termux / Non-Root Shell
- Write POSIX/bash-safe scripts (`#!/usr/bin/env bash`, quote `"$paths"`).
- Avoid assuming root (`su`), desktop GUIs, or high RAM; keep build commands memory-safe and incremental.
- Watch Android scoped-storage paths (`/sdcard/` vs `$HOME`) and CRLF line endings.

## Go
- Run `go test -run <Test> ./pkg/...` and `go vet ./...`.
- Return explicit wrapped errors (`fmt.Errorf("...: %w", err)`); avoid ignoring errors with `_`.

## Rust
- Check `Cargo.toml` features/edition. Use `cargo check -q --message-format=short` before full release builds.
- Avoid `.unwrap()` in non-test paths unless invariant is proven and documented.
