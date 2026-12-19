#!/usr/bin/env bash
set -euo pipefail

# Pack one skill (or all skills) into standalone .zip archive(s) for easy upload.
# Usage:
#   ./scripts/pack-skill.sh token-optimizer
#   ./scripts/pack-skill.sh --all

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SKILLS_DIR="$REPO_ROOT/.claude/skills"
OUT_DIR="$REPO_ROOT/dist"

command -v zip >/dev/null 2>&1 || {
  echo "Error: 'zip' command not found. Install it or use Python's zipfile module." >&2
  exit 1
}

mkdir -p "$OUT_DIR"

pack_one() {
  local name="$1"
  if [ ! -d "$SKILLS_DIR/$name" ]; then
    echo "Error: skill not found: $name" >&2
    exit 1
  fi
  (cd "$SKILLS_DIR" && zip -rq "$OUT_DIR/${name}.zip" "$name")
  echo "PACKED: dist/${name}.zip"
}

if [ "${1:-}" = "--all" ]; then
  for d in "$SKILLS_DIR"/*; do
    [ -d "$d" ] && pack_one "$(basename "$d")"
  done
elif [ -n "${1:-}" ]; then
  pack_one "$1"
else
  echo "Usage: ./scripts/pack-skill.sh <skill-name> | --all" >&2
  exit 1
fi
