---
description: Minimal, risk-aware execution plan before writing code
---
Task: $ARGUMENTS

Do NOT edit files yet. Search repo minimally (`rg`/`glob`, manifests only) and output a crisp plan (max 25 lines):
1. **Goal & Constraints** (explicit must / must-not).
2. **Files to touch** (`path` — 1-line change). Leave unrelated files untouched.
3. **Callers / Risks** (shared APIs, migrations, edge cases, unknowns labeled `UNVERIFIED`).
4. **Steps** (numbered, smallest verifiable chunks).
5. **Verify command** (narrowest build/test command).
6. **Confirm needed?** (`No` or 1 crisp question if ambiguous/destructive).
