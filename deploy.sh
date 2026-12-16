#!/bin/bash
# Copies addons from this repo into the WoW 3.3.5a AddOns folder.
# Usage: ./deploy.sh [AddonName ...]   (no args = every addon folder with a .toc)
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"
WOW_DIR="${WOW_DIR:-/Users/Pawel/Projects/wow}"
DEST="$WOW_DIR/Interface/AddOns"
[ -d "$DEST" ] || { echo "AddOns folder not found: $DEST (set WOW_DIR)"; exit 1; }

if [ $# -gt 0 ]; then addons=("$@"); else
  addons=()
  for d in "$REPO"/*/; do n="$(basename "$d")"; [ -f "$d/$n.toc" ] && addons+=("$n"); done
fi

for a in "${addons[@]}"; do
  [ -f "$REPO/$a/$a.toc" ] || { echo "skip $a (no $a.toc)"; continue; }
  if [ -f "$REPO/tools/validate.lua" ] && [ "$a" = "RaidCompass" ] && command -v lua >/dev/null; then
    (cd "$REPO" && lua tools/validate.lua >/dev/null) || { echo "validation failed for $a"; exit 1; }
  fi
  rsync -a --delete --exclude '.DS_Store' "$REPO/$a/" "$DEST/$a/"
  echo "deployed $a -> $DEST/$a"
done
