#!/bin/bash
# Checks that every tip has a title, one bash code block and a description.
bad=0
for f in git/*.md shell/*.md; do
  head -1 "$f" | grep -q '^# ' || { echo "$f: missing title"; bad=1; }
  [ "$(grep -c '^```' "$f")" = 2 ] || { echo "$f: expected one code block"; bad=1; }
  [ -n "$(tail -1 "$f")" ] || { echo "$f: missing description"; bad=1; }
done
[ "$bad" = 0 ] && echo "All tips OK"
exit $bad
