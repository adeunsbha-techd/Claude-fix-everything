---
name: context-handoff
description: Preserve state, constraints, and verified decisions across long sessions, /compact, or /clear without re-reading the entire repo.
---
# Context Handoff & Memory Discipline

Prevent amnesia, constraint drift, and repeated dead-ends in long conversations.

## When to Trigger
- Context is getting crowded (long tool logs, >15 back-and-forth turns, >3 major pivots).
- Switching subtasks or finishing a major milestone.
- Before running `/clear` or `/compact`.
- Responses start forgetting earlier negative constraints or re-proposing rejected approaches.

## Workflow
1. Write/update `HANDOFF.md` using the compact structure in `references/handoff-template.md` (strictly <=50 lines).
2. Capture **negative constraints verbatim** (e.g., "Do not add npm deps", "Keep Java 21 compat", "Do not touch auth middleware").
3. Record **dead ends already ruled out** (1 line each) so the next session never repeats them.
4. List **hot files only** (`path:lines — purpose`) and **skip list** (already checked, unchanged).
5. Put the **single exact next command/action** at the bottom.
6. Confirm file saved and tell the user to run `/clear`, then resume with: `Read HANDOFF.md and execute Next Step.`

## Persistent Project Knowledge (`MEMORY.md`)
Keep durable repo facts (build commands, weird env quirks, architecture rules) separate from ephemeral task state (`HANDOFF.md`). Do not commit personal `HANDOFF.md` (it is in `.gitignore`).
