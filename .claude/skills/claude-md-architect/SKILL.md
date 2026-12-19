---
name: claude-md-architect
description: Audit or generate a lean, high-signal, project-specific CLAUDE.md (<150 lines) tailored to any repository without bloating context.
---
# CLAUDE.md Architect

A bloated `CLAUDE.md` taxes **every single turn**. Keep root `CLAUDE.md` <=150 lines (~1,200 tokens); move deep procedures into `.claude/skills/`.

## Workflow
1. **Scan lightly:** read only root directory listing, README (top 80 lines), manifest (`package.json`/`pyproject.toml`/`build.gradle*`/`go.mod`/`Cargo.toml`), CI config, and lint/test scripts. Skip source dumps.
2. **Extract verified facts only:**
   - Stack & exact versions
   - Canonical install, dev, lint, typecheck, test (single-test + full), and build commands
   - Folder map (max 8 bullets)
   - Non-obvious repo conventions & gotchas (generated dirs, forbidden imports, env quirks)
3. **Include only actionable rules:** every line must change behavior. Delete generic platitudes ("write clean code", "follow best practices").
4. **Link on-demand skills:** point to `.claude/skills/` instead of pasting long checklists into root `CLAUDE.md`.
5. **Budget check:** run `python3 scripts/token-estimate.py CLAUDE.md` (if available) and trim until comfortably lean.

## Quality Test
For every line in `CLAUDE.md`, ask: *"Would deleting this cause Claude to make a real mistake in this repo?"* If no -> delete it.
