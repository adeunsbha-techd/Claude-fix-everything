---
name: prompt-refiner
description: Compress vague, sprawling, or token-heavy prompts into crisp, unambiguous, actionable engineering specs that get better first-try answers.
---
# Prompt Refiner

Turn messy prompts into tight specs so the model hits the target on turn 1 instead of wasting 5 retry turns.

## Compression Formula (5 Fields)
```text
Goal: <1 concrete outcome>
Scope: <target file(s)/module; untouched areas>
Constraints: <stack/version, must / must-not, max size>
Context: <exact error line / minimal repro — NO full logs>
Done when: <exact test/build/output check>
```

## Rewrite Rules
- Strip filler stories, apologies, repeated asks, and raw 500-line dumps (keep only offending trace + surrounding 10 lines).
- Convert vague words ("better", "clean", "fix it", "optimize") into measurable targets ("reduce queries from N+1 to 1", "keep existing API signature", "pass `npm test`").
- Separate **must-have** vs **optional** so Claude doesn't over-engineer nice-to-haves.
- Output the refined prompt in a single copyable block + 1 line stating any missing info worth adding.
