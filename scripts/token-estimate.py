#!/usr/bin/env python3
"""Zero-dependency token budget auditor for CLAUDE.md, rules, commands, and skills.

Uses conservative character/word heuristics (approx ~4 chars/token for English prose & code).
Counts are ESTIMATES, not exact tokenizer outputs, intended to catch context bloat early.
"""
from __future__ import annotations

import argparse
import pathlib
import re
import sys

ROOT_CLAUDE_BUDGET = 1500
STRICT_CLAUDE_BUDGET = 600
RULE_BUDGET = 400
COMMAND_BUDGET = 350
SKILL_DESC_MAX_CHARS = 220
SKILL_BODY_BUDGET = 900


def est_tokens(text: str) -> int:
    # Blended heuristic: ~4 chars/token is standard rough English/code baseline
    chars = len(text)
    words = len(text.split())
    by_chars = chars / 4.0
    by_words = words * 1.33
    return max(1, round((by_chars + by_words) / 2.0))


def parse_frontmatter(text: str) -> tuple[dict[str, str], str]:
    if not text.startswith("---\n"):
        return {}, text
    end = text.find("\n---\n", 4)
    if end == -1:
        return {}, text
    raw = text[4:end]
    body = text[end + 5:]
    meta: dict[str, str] = {}
    for line in raw.splitlines():
        m = re.match(r"^([a-zA-Z0-9_-]+):\s*(.+)$", line.strip())
        if m:
            meta[m.group(1)] = m.group(2).strip().strip('"').strip("'")
    return meta, body


def check_file(path: pathlib.Path, label: str, budget: int) -> tuple[int, int, str | None]:
    text = path.read_text(encoding="utf-8")
    lines = len(text.splitlines())
    toks = est_tokens(text)
    warn = None
    if toks > budget:
        warn = f"{label}: ~{toks} est. tokens exceeds budget {budget}"
    return lines, toks, warn


def main() -> int:
    parser = argparse.ArgumentParser(description="Audit token footprint of Claude kit files.")
    parser.add_argument("root", nargs="?", default=".", help="Repository root path")
    parser.add_argument("--strict-budget", action="store_true", help="Exit 1 if any budget warning triggers")
    args = parser.parse_args()

    root = pathlib.Path(args.root).resolve()
    warnings: list[str] = []
    rows: list[tuple[str, int, int, int]] = []

    always_on_tokens = 0

    for name, budget in [
        ("CLAUDE.md", ROOT_CLAUDE_BUDGET),
        ("CLAUDE.strict.md", STRICT_CLAUDE_BUDGET),
        ("CLAUDE.team.md", ROOT_CLAUDE_BUDGET),
    ]:
        p = root / name
        if p.is_file():
            ln, tk, w = check_file(p, name, budget)
            rows.append((name, ln, tk, budget))
            if name == "CLAUDE.md":
                always_on_tokens += tk
            if w:
                warnings.append(w)

    rules_dir = root / ".claude" / "rules"
    if rules_dir.is_dir():
        for p in sorted(rules_dir.glob("*.md")):
            rel = str(p.relative_to(root))
            ln, tk, w = check_file(p, rel, RULE_BUDGET)
            rows.append((rel, ln, tk, RULE_BUDGET))
            always_on_tokens += tk
            if w:
                warnings.append(w)

    cmds_dir = root / ".claude" / "commands"
    if cmds_dir.is_dir():
        for p in sorted(cmds_dir.glob("*.md")):
            rel = str(p.relative_to(root))
            ln, tk, w = check_file(p, rel, COMMAND_BUDGET)
            rows.append((rel, ln, tk, COMMAND_BUDGET))
            if w:
                warnings.append(w)

    skill_index_tokens = 0
    skill_bodies_total = 0
    skills_dir = root / ".claude" / "skills"
    if skills_dir.is_dir():
        for p in sorted(skills_dir.glob("*/SKILL.md")):
            text = p.read_text(encoding="utf-8")
            meta, body = parse_frontmatter(text)
            rel = str(p.relative_to(root))
            ln = len(text.splitlines())
            tk = est_tokens(text)
            rows.append((rel, ln, tk, SKILL_BODY_BUDGET))
            skill_bodies_total += tk

            if "name" not in meta or "description" not in meta:
                warnings.append(f"{rel}: missing required YAML frontmatter (name/description)")
            else:
                expected_name = p.parent.name
                if meta["name"] != expected_name:
                    warnings.append(f"{rel}: frontmatter name '{meta['name']}' != folder '{expected_name}'")
                desc = meta["description"]
                if len(desc) > SKILL_DESC_MAX_CHARS:
                    warnings.append(f"{rel}: description {len(desc)} chars > {SKILL_DESC_MAX_CHARS} max")
                skill_index_tokens += est_tokens(f"{meta['name']}: {desc}")
            if tk > SKILL_BODY_BUDGET:
                warnings.append(f"{rel}: ~{tk} est. tokens exceeds budget {SKILL_BODY_BUDGET}")

    print("File                                                  Lines   ~Tok  Budget")
    print("-" * 76)
    for rel, ln, tk, bgt in rows:
        flag = " !" if tk > bgt else ""
        print(f"{rel:<52} {ln:>5} {tk:>6} {bgt:>7}{flag}")

    print("-" * 76)
    rules_only = sum(tk for rel, _, tk, _ in rows if rel.startswith(".claude/rules/"))
    claude_only = always_on_tokens - rules_only
    print(f"Estimated default baseline (CLAUDE.md only):         ~{claude_only} tokens")
    print(f"Optional modular .claude/rules/ (if enabled):        ~{rules_only} tokens")
    print(f"Estimated skill index overhead (names+descriptions): ~{skill_index_tokens} tokens")
    print(f"On-demand skill bodies (loaded only when triggered): ~{skill_bodies_total} tokens total")
    print("Note: Token counts are rough heuristics (~4 chars/token blend), not exact model tokenizer outputs.")

    if warnings:
        print("\nWarnings:")
        for w in warnings:
            print(f"  - {w}")
        if args.strict_budget:
            return 1
    else:
        print("\nBudget & frontmatter check: OK")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
