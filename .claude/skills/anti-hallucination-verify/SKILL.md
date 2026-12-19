---
name: anti-hallucination-verify
description: Prevent fabricated APIs, paths, flags, package versions, and fake test results. Use for unfamiliar libraries, upgrades, technical claims, or math checks.
---
# Anti-Hallucination & Verification

Never fill knowledge gaps with plausible fiction.

## Before Writing or Claiming
1. **APIs & signatures:** confirm method names, parameter order, return types, and nullability in actual local source, `.d.ts` definitions, or installed package files.
2. **Dependencies & versions:** read the manifest (`package.json`, `pyproject.toml`, `build.gradle*`, `Cargo.toml`, `go.mod`) before recommending or importing a package. Do not mix v1/v2 syntax across major versions.
3. **File paths & symbols:** verify paths exist via glob/`rg` before referencing or editing them.
4. **CLI flags & config keys:** check `--help`, schema, or existing config files before passing unfamiliar flags.
5. **Calculations & logic:** derive step-by-step independently before answering whether a number, complexity bound, regex, or premise is correct.

## Labeling Honesty
- `VERIFIED`: directly confirmed by reading repo code, running a command, or inspecting tool output in this session.
- `UNVERIFIED`: inferred from general knowledge without direct check; add the exact command/file the user can check.
- Never invent benchmarks, latency numbers, test counts, URLs, commit hashes, or citations.

## Zero-Stub Standard
- Do not emit `// TODO: implement`, `pass # implement later`, `...existing code...`, or hardcoded fake responses unless the user explicitly requested a skeleton/mock.
- If missing data blocks a real implementation, stop and ask for that exact missing piece.
