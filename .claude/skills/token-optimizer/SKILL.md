---
name: token-optimizer
description: Cut token waste on large repos, noisy build/test logs, and verbose responses without losing accuracy. Use when context grows large or output feels bloated.
---
# Token Optimizer

Reduce input and output tokens systematically while keeping accuracy, safety, and verification intact.

## 1. Input Discipline (Biggest Savings)
- **Locate before opening:** run `rg -n "<symbol>"` or file globbing first. Open only the matching line range (`offset`/`limit`).
- **Skip high-noise paths:** `node_modules/`, `vendor/`, `.venv/`, `dist/`, `build/`, `.gradle/`, lockfiles, minified assets, sourcemaps, binaries, `.env*`.
- **Single-read rule:** never re-read a file whose contents are already in context and unchanged.
- **Batch independent lookups:** issue parallel read-only searches/reads instead of slow back-and-forth turns.
- **Sub-agent isolation:** when exploring unfamiliar directories or scanning big logs, isolate the scan in a sub-agent (if available) and return only `file:line — finding`.

## 2. Command Output Discipline
Read `references/command-filters.md` for stack-specific quiet flags. General rules:
- Always suppress progress bars, color spam, and verbose banners (`-q`, `--silent`, `--no-progress`, `NO_COLOR=1`).
- Pipe noisy builds/tests through `scripts/trim-log.sh` or `| tail -n 60`.
- For git: `git status -s`, `git diff --stat`, `git diff -- <target>` instead of dumping full history/diffs.

## 3. Output Discipline
- **Zero filler:** omit greetings, praise, task restatements, and closing pleasantries.
- **Minimal edits:** patch only changed hunks; never reprint unchanged code.
- **Proportional detail:**
  - Simple fix -> 1–4 lines (`file:line — fix`, check status).
  - Architecture/review -> compact table or <=10 terse bullets.
- **English for system/config rules:** keep `CLAUDE.md` and `SKILL.md` in crisp English where possible; English typically uses fewer tokens than verbose prose in non-Latin or agglutinative phrasing.

## 4. Session Hygiene
- One focused task per session. When switching tasks or after long debugging traces, run `/handoff` and start fresh with `/clear`.
- Avoid pasting raw JSON/CSV/HTML dumps into prompts — pass schema + 3 sample rows + line count instead.

## Never Cut
Never sacrifice: exact error lines, manifest/API verification, caller blast-radius checks, security validation, or honest test status.
