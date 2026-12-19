---
name: minimal-diff-architect
description: Enforce YAGNI, smallest possible diffs, zero scope creep, and blast-radius safety on feature additions and bug fixes.
---
# Minimal-Diff Architect

The best diff solves the problem completely with the fewest necessary lines changed.

## Checklist Before Editing
1. **Define exact scope:** what *must* change vs what must stay untouched.
2. **Reuse existing helpers:** grep the repo for existing utilities, types, validators, and patterns before creating new ones.
3. **No speculative abstractions:** avoid single-use factories, wrappers, extra config knobs, or premature plugin systems.
4. **Match local style:** copy naming, error handling, import order, and formatting from adjacent code — zero drive-by reformatting.
5. **Check blast radius:** grep every caller/test/export before altering a shared signature, return type, env var, or DB column.

## While Editing
- Modify existing lines surgically; avoid replacing whole files when 5 lines change.
- Add comments only for non-obvious *why* (invariants, edge cases, external quirks), never for narrating *what* the code obviously does.
- If you spot an unrelated bug or cleanup opportunity, **do not fix it inline** — log a 1-line note at the end (`Unrelated note: file:line — issue`).

## Diff Self-Check
Run `git diff --stat` and ask:
- Can any added file, helper, or changed line be deleted without breaking the requirement?
- Did I touch any file the user didn't need touched?
- Did I add any dependency that stdlib or an existing dep already covers?
If yes, trim before replying.
