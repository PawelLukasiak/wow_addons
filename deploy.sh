#!/bin/bash
# Copies addons from this repo into every WoW 3.3.5a copy on this Mac:
#   1. the game inside the macOS launcher (WoW.app) - this is the copy the launcher really runs,
#      so nothing has to be imported in the launcher by hand
#   2. the plain game folder (WOW_DIR)
# Usage: ./deploy.sh [AddonName ...]   (no args = every addon folder with a .toc)
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"
WOW_DIR="${WOW_DIR:-/Users/Pawel/Projects/wow}"
WOW_APP="${WOW_APP:-/Users/Pawel/Applications/WoW.app}"

# the launcher keeps its active game in Resources/games/<GAME from launcher.conf>
RES="$WOW_APP/Contents/Resources"
GAME="$(sed -n 's/^GAME=//p' "$RES/launcher.conf" 2>/dev/null || true)"
APP_ADDONS="$RES/games/${GAME:-main}/Interface/AddOns"

dests=()
if [ -d "$APP_ADDONS" ]; then dests+=("$APP_ADDONS")
else echo "WARNING: launcher game not found: $APP_ADDONS (set WOW_APP)" >&2; fi
if [ -d "$WOW_DIR/Interface/AddOns" ]; then dests+=("$WOW_DIR/Interface/AddOns")
else echo "WARNING: game folder not found: $WOW_DIR (set WOW_DIR)" >&2; fi
[ ${#dests[@]} -gt 0 ] || { echo "no game to copy to" >&2; exit 1; }

if [ $# -gt 0 ]; then addons=("$@"); else
  addons=()
  for d in "$REPO"/*/; do n="$(basename "$d")"; [ -f "$d/$n.toc" ] && addons+=("$n"); done
fi

# files loaded by a .toc: when this list changes, /reload is not enough
toc_files() { grep -v '^#' "$1" 2>/dev/null | tr -d '\r' | sed '/^[[:space:]]*$/d' || true; }

restart=0
for a in "${addons[@]}"; do
  [ -f "$REPO/$a/$a.toc" ] || { echo "skip $a (no $a.toc)"; continue; }
  if [ -f "$REPO/tools/validate.lua" ] && [ "$a" = "RaidCompass" ] && command -v lua >/dev/null; then
    (cd "$REPO" && lua tools/validate.lua >/dev/null) || { echo "validation failed for $a"; exit 1; }
  fi
  version="$(sed -n 's/^## Version: *//p' "$REPO/$a/$a.toc" | tr -d '\r')"
  for dest in "${dests[@]}"; do
    [ "$(toc_files "$REPO/$a/$a.toc")" = "$(toc_files "$dest/$a/$a.toc")" ] || restart=1
    rsync -a --delete --exclude '.DS_Store' "$REPO/$a/" "$dest/$a/"
    diff -rq -x '.DS_Store' "$REPO/$a" "$dest/$a" >/dev/null || { echo "copy of $a differs: $dest/$a" >&2; exit 1; }
    echo "deployed $a $version -> $dest/$a"
  done
done

if [ $restart -eq 1 ]; then echo "New addon files: restart the game (/reload is not enough)."
else echo "If the game is running: /reload is enough."; fi
