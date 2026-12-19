#!/usr/bin/env bash
set -euo pipefail

# claude-fix-kit installer
# Works on Linux, macOS, WSL, Git Bash, and Termux.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

TARGET=""
MODE="project"     # project | global
VARIANT="default"  # default | strict | team
DRY_RUN=0
FORCE=0
BACKUP=1
WITH_IGNORE=1
WITH_SETTINGS=1
WITH_RULES=0       # off by default to avoid duplicating CLAUDE.md tokens
RULES_ONLY=0

usage() {
  cat <<'EOF'
Usage: ./scripts/install.sh [options]

Options:
  --project <dir>   Install into target project directory (default: current dir)
  --global          Install into ~/.claude/ (CLAUDE.md, commands, skills)
  --strict          Use CLAUDE.strict.md (~352 est. tokens, extreme token saver)
  --team            Use CLAUDE.team.md (multi-contributor PR/review rules)
  --with-rules      Also install modular .claude/rules/*.md (optional; overlaps CLAUDE.md)
  --rules-only      Install ONLY .claude/rules/*.md (great if keeping your own CLAUDE.md)
  --no-ignore       Skip copying .claudeignore (project mode only)
  --no-settings     Skip copying .claude/settings.json
  --no-backup       Do not create .bak backups when overwriting
  --force           Overwrite existing files (backups still created unless --no-backup)
  --dry-run         Show actions without modifying any files
  -h, --help        Show this help
EOF
}

while [ $# -gt 0 ]; do
  case "$1" in
    --project)
      [ $# -ge 2 ] || { echo "Error: --project requires a directory" >&2; exit 1; }
      TARGET="$2"; MODE="project"; shift 2 ;;
    --global)
      MODE="global"; shift ;;
    --strict)
      VARIANT="strict"; shift ;;
    --team)
      VARIANT="team"; shift ;;
    --with-rules)
      WITH_RULES=1; shift ;;
    --rules-only)
      RULES_ONLY=1; WITH_RULES=1; shift ;;
    --no-ignore)
      WITH_IGNORE=0; shift ;;
    --no-settings)
      WITH_SETTINGS=0; shift ;;
    --no-backup)
      BACKUP=0; shift ;;
    --force)
      FORCE=1; shift ;;
    --dry-run)
      DRY_RUN=1; shift ;;
    -h|--help)
      usage; exit 0 ;;
    *)
      echo "Unknown option: $1" >&2; usage; exit 1 ;;
  esac
done

case "$VARIANT" in
  default) CLAUDE_SRC="$REPO_ROOT/CLAUDE.md" ;;
  strict)  CLAUDE_SRC="$REPO_ROOT/CLAUDE.strict.md" ;;
  team)    CLAUDE_SRC="$REPO_ROOT/CLAUDE.team.md" ;;
esac

if [ "$MODE" = "global" ]; then
  DEST_ROOT="$HOME/.claude"
  CLAUDE_DEST="$DEST_ROOT/CLAUDE.md"
  CLAUDE_DIR="$DEST_ROOT"
else
  TARGET="${TARGET:-$PWD}"
  DEST_ROOT="$(cd "$TARGET" 2>/dev/null && pwd || echo "$TARGET")"
  CLAUDE_DEST="$DEST_ROOT/CLAUDE.md"
  CLAUDE_DIR="$DEST_ROOT/.claude"
fi

STAMP="$(date +%Y%m%d%H%M%S)"

run_cmd() {
  if [ "$DRY_RUN" -eq 1 ]; then
    echo "[dry-run] $*"
  else
    "$@"
  fi
}

copy_file() {
  local src="$1"
  local dst="$2"
  if [ -e "$dst" ]; then
    if [ "$FORCE" -eq 0 ]; then
      echo "SKIP (exists, use --force to overwrite): $dst"
      return 0
    fi
    if [ "$BACKUP" -eq 1 ]; then
      run_cmd cp "$dst" "${dst}.bak.${STAMP}"
      echo "BACKUP: ${dst}.bak.${STAMP}"
    fi
  fi
  run_cmd mkdir -p "$(dirname "$dst")"
  run_cmd cp "$src" "$dst"
  echo "COPY: $dst"
}

echo "=== claude-fix-kit install ==="
echo "Mode: $MODE | Variant: $VARIANT | Rules: $WITH_RULES | Target: $DEST_ROOT"
[ "$DRY_RUN" -eq 1 ] && echo "(Dry run: no files will be modified)"

if [ "$RULES_ONLY" -eq 1 ]; then
  for f in "$REPO_ROOT/.claude/rules/"*.md; do
    [ -f "$f" ] && copy_file "$f" "$CLAUDE_DIR/rules/$(basename "$f")"
  done
  echo "=== Done (rules only) ==="
  exit 0
fi

# Core CLAUDE.md
copy_file "$CLAUDE_SRC" "$CLAUDE_DEST"

# Modular rules (opt-in to prevent duplicating CLAUDE.md tokens)
if [ "$WITH_RULES" -eq 1 ]; then
  for f in "$REPO_ROOT/.claude/rules/"*.md; do
    [ -f "$f" ] && copy_file "$f" "$CLAUDE_DIR/rules/$(basename "$f")"
  done
fi

# Commands
for f in "$REPO_ROOT/.claude/commands/"*.md; do
  [ -f "$f" ] && copy_file "$f" "$CLAUDE_DIR/commands/$(basename "$f")"
done

# Skills (recursive, includes references/)
while IFS= read -r -d '' f; do
  rel="${f#"$REPO_ROOT/.claude/skills/"}"
  copy_file "$f" "$CLAUDE_DIR/skills/$rel"
done < <(find "$REPO_ROOT/.claude/skills" -type f -print0 | sort -z)

# Settings
if [ "$WITH_SETTINGS" -eq 1 ]; then
  copy_file "$REPO_ROOT/.claude/settings.json" "$CLAUDE_DIR/settings.json"
fi

# .claudeignore (project mode only)
if [ "$MODE" = "project" ] && [ "$WITH_IGNORE" -eq 1 ]; then
  copy_file "$REPO_ROOT/.claudeignore" "$DEST_ROOT/.claudeignore"
fi

echo "=== Done ==="
echo "Next: review $CLAUDE_DEST and optionally append your stack snippet from templates/STACK-ADDONS.md."
