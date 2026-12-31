#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
UPSTREAM="${1:-../pokeyellow}"
echo "=== PokeColours vs pret/pokeyellow comparison ==="
echo "local: $ROOT"
echo "upstream: $UPSTREAM"
if [ ! -d "$UPSTREAM" ]; then
  echo "status: SKIP (upstream not found at $UPSTREAM)"
  echo "hint: clone https://github.com/pret/pokeyellow next to this repo or pass path"
  exit 0
fi
# compare key structural dirs
for d in engine home data macros scripts; do
  if [ -d "$ROOT/$d" ] && [ -d "$UPSTREAM/$d" ]; then
    diff_count=$(diff -rq "$ROOT/$d" "$UPSTREAM/$d" 2>/dev/null | wc -l | tr -d ' ')
    echo "$d: $diff_count differing paths"
  fi
done
echo "status: OK (comparison completed)"
