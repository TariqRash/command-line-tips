#!/bin/bash
# Rebuilds INDEX.md from the tip files.
{
  echo "# Index of tips"
  for d in git shell; do
    echo; echo "## $d"; echo
    for f in "$d"/*.md; do
      echo "- [$(head -1 "$f" | sed 's/^# //')]($f) — $(tail -1 "$f")"
    done
  done
} > INDEX.md
