# claude-fix-kit

> Lean `CLAUDE.md`, **11 on-demand Skills**, **8 slash commands**, modular rules, safe `.claude/settings.json`, and token-saving scripts that systematically address Claude & Claude Code's most common failure modes — **without bloating every prompt**.

[Bahasa Indonesia Guide](README.id.md)

## Why This Kit Exists

Most "mega CLAUDE.md" packs dump 4,000–10,000+ tokens into every single message — defeating the whole point of saving tokens. `claude-fix-kit` uses **progressive disclosure**:

- **Lean core (`CLAUDE.md`)** stays compact and runs every turn.
- **Heavy workflows** live in `.claude/skills/*/SKILL.md` (with `references/`) and load *only* when relevant.
- **Noise blockers** (`.claudeignore` + `.claude/settings.json`) prevent reading `node_modules/`, lockfiles, build artifacts, and secrets into context.
- **Utility scripts** trim noisy logs and enforce real token budgets in CI.

## Weaknesses Fixed

| # | Common Claude Failure Mode | How This Kit Fixes It |
|---|---|---|
| 1 | Token waste / reading entire huge files | Grep-first + line-range reads + `.claudeignore` + `token-optimizer` skill |
| 2 | Verbose filler & reprinting unchanged code | Zero-filler protocol + `/lite` ultra-terse mode |
| 3 | Hallucinated APIs, flags, paths & versions | Manifest/source-first verification + `UNVERIFIED` labels + `anti-hallucination-verify` |
| 4 | Sycophancy (blindly agreeing with flawed ideas) | Independent premise check + `anti-sycophancy-reviewer` skill |
| 5 | Over-engineering & scope creep | YAGNI + minimal diffs + `minimal-diff-architect` skill |
| 6 | Shotgun debugging & infinite retry loops | Root-cause order + **2-strike STOP rule** + `root-cause-debugger` + `/fix` |
| 7 | False "fixed!" claims without testing | Verification ladder + honest `PASS`/`FAIL`/`NOT TESTED` + `test-and-verify-gate` |
| 8 | Breaking unrelated callers / regressions | Blast-radius `rg` inventory before edits + `safe-refactoring` + `/refactor` |
| 9 | Context amnesia & constraint drift | Compact `HANDOFF.md` checkpoints + `context-handoff` + `/handoff` |
| 10 | Stubs, `// TODO`, fake mocks & silent `catch {}` | Zero-stub / fail-loudly rule |
| 11 | Security blind spots & secret leaks | `.claude/settings.json` deny list + `security-edge-audit` + `/audit` |
| 12 | Destructive ops without confirmation | Confirm-first tier (`rm -rf`, `push --force`, `reset --hard`, DB drops) |
| 13 | Noisy logs flooding context | `scripts/trim-log.sh` + quiet command filters cheat-sheet |
| 14 | Messy vague user prompts burning retries | `prompt-refiner` skill (5-field tight spec) |
| 15 | Bloated repo-specific `CLAUDE.md` files | `claude-md-architect` skill + `scripts/token-estimate.py` |

## What's Inside

```text
claude-fix-kit/
├── CLAUDE.md                        # Default lean core (precision + token saver)
├── CLAUDE.strict.md                 # Extreme quota-saver variant
├── CLAUDE.team.md                   # Multi-contributor PR/review variant
├── .claudeignore                    # Blocks build/deps/lockfiles/secrets/binaries
├── .claude/
│   ├── settings.json                # Deny rules for secrets, lockfiles, build noise & dangerous rm/force-push
│   ├── rules/                       # Modular rules (token-budget, anti-hallucination, security-safety)
│   ├── commands/                    # /fix /lite /audit /verify /handoff /plan /refactor /diff-clean
│   └── skills/                      # 11 on-demand Skills (+ references/ for progressive disclosure)
├── templates/                       # HANDOFF.md, MEMORY.md, STACK-ADDONS.md, GITHUB-TOPICS.txt
├── scripts/
│   ├── install.sh                   # Project or ~/.claude/ installer (Linux/macOS/WSL/Termux)
│   ├── uninstall.sh                 # Safe remover (preserves custom CLAUDE.md & backups)
│   ├── token-estimate.py            # Zero-dep token budget & frontmatter auditor
│   ├── trim-log.sh                  # Log slicer (strips ANSI, dupes, vendor frames)
│   └── pack-skill.sh                # Zip individual skills for standalone upload
└── .github/workflows/validate.yml   # CI check (JSON, bash -n, py_compile, token budget)
```

## Actual Token Footprint (Estimated via `scripts/token-estimate.py`)

| Component | Lines | Est. Tokens | Loaded When |
|---|---:|---:|---|
| `CLAUDE.md` (default) | 67 | ~1,241 | Always-on |
| `CLAUDE.strict.md` (extreme saver) | 26 | ~352 | Always-on (with `--strict`) |
| `CLAUDE.team.md` (team variant) | 39 | ~564 | Always-on (with `--team`) |
| 11 Skill metadata (`name` + `description`) | — | ~359 | Always-on index |
| `.claude/rules/*.md` (3 modular files) | 31 | ~504 | **Opt-in** (`--with-rules` / `--rules-only`, skipped by default to avoid duplication) |
| 11 Skill bodies (`SKILL.md`) | 279 | ~3,882 total | **On-demand only** (individual skill: ~244–522 tokens) |

*Heuristic estimate (~4 chars/token blend), not an exact model tokenizer count.*

## Quick Start

### 1. Preview first (safe dry run)
```bash
chmod +x scripts/*.sh
./scripts/install.sh --project /path/to/your-repo --dry-run
```

### 2. Install into a project
```bash
./scripts/install.sh --project /path/to/your-repo
# Extreme token saver variant:
./scripts/install.sh --project /path/to/your-repo --strict --force
# Team / multi-dev variant:
./scripts/install.sh --project /path/to/your-repo --team --force
# Keep your own CLAUDE.md and add only the modular rules:
./scripts/install.sh --project /path/to/your-repo --rules-only
```

### 3. Install globally (all projects)
```bash
./scripts/install.sh --global
```
*(Existing files are skipped unless `--force` is passed; `--force` automatically creates `.bak.<timestamp>` backups.)*

### 4. Audit token overhead anytime
```bash
python3 scripts/token-estimate.py .
```

### 5. Trim noisy logs before feeding them to Claude
```bash
npm test 2>&1 | ./scripts/trim-log.sh
./scripts/trim-log.sh build.log 60
```

### 6. Pack individual skills as standalone `.zip` files
```bash
./scripts/pack-skill.sh token-optimizer
# or all 11 skills:
./scripts/pack-skill.sh --all
```

## Slash Commands Included

- `/fix <bug>` — root-cause-first minimal fix with 2-strike anti-loop rule
- `/lite` — switch session into ultra-terse token-saver mode
- `/audit [target]` — candid bug/security/perf/bloat table review
- `/verify [scope]` — run narrowest test/lint/build and report exact status
- `/handoff` — save compact `HANDOFF.md` before `/clear` or `/compact`
- `/plan <task>` — short risk-aware plan before editing any file
- `/refactor <target>` — caller-inventoried atomic refactor
- `/diff-clean` — strip leftover debug logs, stubs, and unrelated churn

## Honesty Note on Token Savings

Token savings depend heavily on your repository size, language, and workflow — there is no universal magic percentage. The real gains come from avoiding full-file reads, blocking lockfiles/`node_modules`/`build/`, slicing logs, stopping retry loops after 2 failed guesses, and cutting output filler.

## Contributing & License

Pull requests welcome! CI automatically checks JSON validity, shell syntax, Python syntax, `SKILL.md` frontmatter, and token budgets. Released under the [MIT License](LICENSE).
