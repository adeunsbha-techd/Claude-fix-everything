#!/usr/bin/env bash
set -euo pipefail

# Smart log slicer to save tokens before pasting errors to Claude.
# Usage:
#   npm test 2>&1 | ./scripts/trim-log.sh
#   ./scripts/trim-log.sh build.log 60

FILE="${1:-}"
MAX_LINES="${2:-80}"

if [ -n "$FILE" ] && [ -f "$FILE" ]; then
  INPUT_CMD=(cat "$FILE")
else
  if [ -n "$FILE" ] && [[ "$FILE" =~ ^[0-9]+$ ]]; then
    MAX_LINES="$FILE"
  fi
  INPUT_CMD=(cat)
fi

"${INPUT_CMD[@]}" \
  | tr '\r' '\n' \
  | sed -E 's/\x1B\[[0-9;]*[[:alpha:]]//g' \
  | awk '
      # Skip blank spam & noisy progress percentages
      /^[[:space:]]*$/ { empty++; if (empty > 1) next; print; next }
      { empty=0 }
      /^[[:space:]]*[0-9]+%([[:space:]]|$)/ { next }
      # Collapse consecutive duplicate lines
      $0 == prev { dup++; next }
      {
        if (dup > 0) {
          printf "  [... repeated %d more time(s) ...]\n", dup
          dup = 0
        }
        prev = $0
        # Drop deep vendor stack noise while keeping app frames
        if ($0 ~ /node_modules\// && $0 ~ /^[[:space:]]+at /) {
          nm++
          next
        }
        if (nm > 0) {
          printf "  [... %d vendor stack frame(s) omitted ...]\n", nm
          nm = 0
        }
        print
      }
      END {
        if (dup > 0) printf "  [... repeated %d more time(s) ...]\n", dup
        if (nm > 0) printf "  [... %d vendor stack frame(s) omitted ...]\n", nm
      }
    ' \
  | tail -n "$MAX_LINES"
