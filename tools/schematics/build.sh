#!/bin/bash
# Builds RaidCompass/Layouts/Schematics.lua from AzerothCore 3.3.5a spawn data.
# Usage: tools/schematics/build.sh [preview]   (preview: also PNG sheets in tools/schematics/work)
# Needs python3 with numpy, scipy, Pillow, and lua. Downloads about 40 MB once.
set -e
cd "$(dirname "$0")"
mkdir -p work/ac
cp gen.py load.py fix.json work/
B=https://raw.githubusercontent.com/azerothcore/azerothcore-wotlk/master/data/sql/base/db_world
for f in creature creature_template areatrigger_teleport waypoint_data gameobject gameobject_template creature_addon; do
  [ -s "work/ac/$f.sql" ] || curl -sfL -o "work/ac/$f.sql" "$B/$f.sql"
done
(cd ../.. && lua tools/schematics/dump.lua) > work/inst.json
cd work
[ -s d.pkl ] || python3 load.py
[ "$1" = preview ] && python3 gen.py sheet
python3 gen.py export ../../../RaidCompass/Layouts/Schematics.lua
