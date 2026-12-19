#!/usr/bin/env bash
set -euo pipefail

# Removes claude-fix-kit files from a project or ~/.claude/
# Only deletes files whose names match this kit. Does not remove user backups.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

MODE="project"
TARGET=""
DRY_RUN=0

while [ $# -gt 0 ]; do
  case "$1" in
    --global) MODE="global"; shift ;;
    --project)
      [ $# -ge 2 ] || { echo "Error: --project requires a directory" >&2; exit 1; }
      TARGET="$2"; MODE="project"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    -h|--help)
      echo "Usage: ./scripts/uninstall.sh [--project <dir> | --global] [--dry-run]"
      exit 0 ;;
    *) echo "Unknown option: $1" >&2; exit 1 ;;
  esac
done

if [ "$MODE" = "global" ]; then
  CLAUDE_DIR="$HOME/.claude"
  DEST_ROOT="$HOME/.claude"
else
  TARGET="${TARGET:-$PWD}"
  DEST_ROOT="$TARGET"
  CLAUDE_DIR="$TARGET/.claude"
fi

rm_path() {
  local p="$1"
  [ -e "$p" ] || return 0
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "[dry-run] rm -rf $p"
  else
    rm -rf "$p"
    echo "REMOVED: $p"
  fi
}

echo "=== claude-fix-kit uninstall ($MODE: $DEST_ROOT) ==="

for f in "$REPO_ROOT/.claude/rules/"*.md; do
  [ -f "$f" ] && rm_path "$CLAUDE_DIR/rules/$(basename "$f")"
done

for f in "$REPO_ROOT/.claude/commands/"*.md; do
  [ -f "$f" ] && rm_path "$CLAUDE_DIR/commands/$(basename "$f")"
done

for d in "$REPO_ROOT/.claude/skills/"*; do
  [ -d "$d" ] && rm_path "$CLAUDE_DIR/skills/$(basename "$d")"
done

echo "Note: CLAUDE.md, .claude/settings.json, and .claudeignore were left untouched so custom edits are safe. Remove manually if desired."
