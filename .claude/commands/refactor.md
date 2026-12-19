---
description: Safe multi-file refactor with blast-radius inventory
---
Refactor target: $ARGUMENTS

1. Inventory every reference/caller/test/export with `rg -n` first.
2. Confirm behavior preservation (no silent API changes, no bundled feature tweaks).
3. Update definition, all callers, exports, and tests atomically.
4. Re-grep old symbol names to prove zero dangling references.
5. Run narrowest build/typecheck/test suite and report `PASS`/`FAIL`/`NOT TESTED` + `git diff --stat`.
