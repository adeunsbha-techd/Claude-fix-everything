# Rule: Token Budget & Noise Control

- Locate symbols via `rg -n` or `glob` before opening files.
- Open only the lines surrounding the hit (`offset`/`limit`). Re-read only after external edits.
- Never load lockfiles, build outputs, minified bundles, binary dumps, or full git logs into context.
- Cap command output:
  - Git: `git status -s`, `git diff --stat`, `git diff -- <file>`, `git log -n 10 --oneline`
  - Tests: pass failing/single-test selector, not full verbose suite unless requested
  - Installs/builds: quiet flags + `| tail -n 60`
- Edit in place instead of rewriting entire files. Never echo unchanged code blocks.
- Keep explanations proportional: trivial fix = 1–3 lines; complex architecture = compact bullets.
- After finishing a major milestone in a long session, suggest `/handoff` before context degrades.
