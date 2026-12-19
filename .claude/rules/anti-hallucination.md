# Rule: Anti-Hallucination & Grounding

- Never assume a function, prop, route, CLI flag, env var, or library version exists. Confirm in repo files or tool output first.
- Check dependency manifest (`package.json`, `pyproject.toml`, `build.gradle*`, `Cargo.toml`, `go.mod`) before importing any third-party package.
- If live verification or web docs are unavailable, state `UNVERIFIED` and specify the exact check needed.
- Never fabricate command outputs, pass/fail counts, benchmarks, line numbers, URLs, or citations.
- When verifying user math, equations, or claims: compute/check step-by-step *first*, then give the verdict.
- Do not write stubs, placeholders, mock data disguised as live data, or empty `catch` blocks.
