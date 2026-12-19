---
name: safe-refactoring
description: Perform renames, extractions, dead-code removal, and multi-file migrations atomically without breaking callers or leaving dangling imports.
---
# Safe Refactoring

Behavior stays identical; structure gets cleaner.

## 5-Step Atomic Workflow
1. **Baseline:** confirm current tests/build pass (or record pre-existing failures so you don't chase ghosts).
2. **Full inventory:** run `rg -n` for the exact symbol, string literal references, dynamic imports, route paths, config keys, docs, and tests.
3. **Plan atomic edit:** list every file to update (definition + exports + callers + tests). Do NOT mix behavioral changes or new features into a refactor.
4. **Apply cleanly:** execute updates across all inventoried files in one cohesive pass. Preserve backwards-compat aliases/re-exports if external consumers exist (mark deprecated if needed).
5. **Prove zero drift:**
   - Re-grep old symbol name -> confirm zero dangling references.
   - Run static check + tests.
   - Review `git diff --stat` for unintended edits.

## Common Refactor Traps
- Missing string-based lookups (reflection, DI tokens, JSON keys, SQL columns, env vars, CSS class names).
- Creating circular imports when extracting helpers.
- Silently changing error types, return nullability, or async timing.
- Half-converting patterns (leaving both old and new patterns active without a migration note).
