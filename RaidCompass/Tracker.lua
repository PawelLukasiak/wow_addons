-- RaidCompass: zone / boss detection, encounter timer, kills, wipes and death log
local RC = RaidCompass
local L = RC.L

RC.currentInstance = nil     -- instance key the player is in (or nil)
RC.encounter = nil           -- active encounter { boss, start, deaths = {}, dead = {} }

local band = bit.band
local PLAYER_FLAG = COMBATLOG_OBJECT_TYPE_PLAYER or 0x400
local GROUP_FLAGS = bit.bor(COMBATLOG_OBJECT_AFFILIATION_MINE or 1,
  COMBATLOG_OBJECT_AFFILIATION_PARTY or 2, COMBATLOG_OBJECT_AFFILIATION_RAID or 4)

---------------------------------------------------------------------------
-- Map helpers (shared with the map frame)
---------------------------------------------------------------------------
-- Make sure the world map API points at the player's current zone.
-- Never touches the map while the world map window is open.
function RC:RefreshCurrentMap()
  if WorldMapFrame and WorldMapFrame:IsShown() then return false end
  SetMapToCurrentZone()
  return true
end

-- Continent / world maps are useless in a mini map. Inside an instance that has no map of
-- its own (all Classic and TBC instances in 3.3.5a) SetMapToCurrentZone() falls back to the
-- continent, so treat those as "no map".
local CONTINENT_MAPS = { world = true, cosmic = true, azeroth = true, kalimdor = true,
  expansion01 = true, northrend = true }

function RC:GetMapState()
  local mapFile = GetMapInfo()
  local level = GetCurrentMapDungeonLevel and GetCurrentMapDungeonLevel() or 0
  if not mapFile or mapFile == "" or CONTINENT_MAPS[mapFile:lower()] then return nil, 0 end
  -- Inside an instance with no map of its own the client keeps the previous map, e.g. the
  -- city you teleported from. Accept a map only if it gives us a position, or it is a known
  -- map of the instance we are in (some floors of real instance maps have no position).
  if IsInInstance() then
    local x, y = GetPlayerMapPosition("player")
    if not x or (x == 0 and y == 0) then
      local byMap = self:FindInstanceByMap(mapFile)
      local byZone = self:FindInstanceByZone(GetRealZoneText())
      if not byMap or byZone ~= byMap then return nil, 0 end
    end
  end
  return mapFile, level or 0
end

---------------------------------------------------------------------------
-- Instance detection
---------------------------------------------------------------------------
function RC:FindInstanceByMap(mapFile)
  if not mapFile then return nil end
  local lower = mapFile:lower()
  for _, inst in ipairs(self.instances) do
    for _, m in ipairs(inst.maps or {}) do
      if m:lower() == lower then return inst end
    end
  end
end

function RC:InstanceMatchesZone(inst, zone)
  if not inst or not zone or zone == "" then return false end
  if inst.en.name == zone or (inst.pl and inst.pl.name == zone) then return true end
  for _, z in ipairs(inst.zones or {}) do
    if z == zone then return true end
  end
  return false
end

function RC:FindInstanceByZone(zone)
  if not zone or zone == "" then return nil end
  -- several instances can share one zone name (Scarlet Monastery wings, Dire Maul,
  -- Blackrock Spire): keep the user's current choice if it is one of them
  local first
  for _, inst in ipairs(self.instances) do
    local match = inst.en.name == zone or (inst.pl and inst.pl.name == zone)
    for _, z in ipairs(inst.zones or {}) do
      if z == zone then match = true end
    end
    if match then
      if inst.key == self.sel.inst then return inst end
      first = first or inst
    end
  end
  return first
end

function RC:IsDungeon(inst)
  return inst and type(inst.cat) == "string" and inst.cat:sub(-2) == "_d" or false
end

-- 5-man dungeons have no weekly lockout: start a fresh run when the old marks are stale
local DUNGEON_MARK_TTL = 3600
function RC:RefreshDungeonKills(inst)
  if not self:IsDungeon(inst) then return end
  local list = RaidCompassCharDB.killed[inst.key]
  if not list then return end
  local newest, all = 0, true
  for _, b in ipairs(inst.bosses) do
    local t = list[b.key]
    if type(t) == "number" then
      if t > newest then newest = t end
    else
      all = false
    end
  end
  if all or time() - newest > DUNGEON_MARK_TTL then self:ResetKills(inst.key) end
end

function RC:DetectInstance()
  local inInstance, instanceType = IsInInstance()
  local found
  if inInstance then
    self:RefreshCurrentMap()
    found = self:FindInstanceByZone(GetRealZoneText()) or self:FindInstanceByMap((self:GetMapState()))
  end
  local key = found and found.key or nil
  if key ~= self.currentInstance then
    self.currentInstance = key
    self:Fire("INSTANCE_CHANGED", key)
    if found then self:RefreshDungeonKills(found) end
    if found and RaidCompassDB.autoSelect then
      local boss = self:FirstAliveBoss(found)
      self:Select(found.key, boss and boss.key, "auto")
    end
    if found and instanceType == "raid" and RaidCompassDB.autoOpenMap then
      self:ShowMap(true)
    elseif found and instanceType == "party" and RaidCompassDB.autoOpenMapDungeon then
      self:ShowMap(true)
    end
  end
end

for _, ev in ipairs({ "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA" }) do
  RC:RegisterEvent(ev, function() RC:After(1, function() RC:DetectInstance() end) end)
end

---------------------------------------------------------------------------
-- Map rotation: the facing at the moment of entering an instance is "zero"
---------------------------------------------------------------------------
-- force = true: take the current facing as zero right now (menu, /rc north)
function RC:SetEntryFacing(force)
  local facing = GetPlayerFacing and GetPlayerFacing()
  if not facing then return false end
  local entry = RaidCompassCharDB.entry
  entry.facing = facing
  entry.name = IsInInstance() and GetRealZoneText() or nil
  entry.manual = force or nil -- a zero set by hand wins over the known direction of the entrance
  if force then self:Print(self.L.ROTATE_ZERO_SET) end
  self:Fire("ENTRY_FACING_CHANGED")
  return true
end

-- called after every loading screen / zone change
function RC:CheckInstanceEntry()
  local inInstance = IsInInstance()
  local name = inInstance and GetRealZoneText() or false
  local prev = self.lastInstanceName
  self.lastInstanceName = name
  if not name then return end
  local entry = RaidCompassCharDB.entry
  -- first check after login or /reload: still in the same instance, keep the saved zero
  if prev == nil and entry.name == name and entry.facing then return end
  if prev ~= name then self:SetEntryFacing(false) end
end

-- rotation of the map in radians (clockwise on screen), 0 when switched off
function RC:MapRotation()
  if not RaidCompassDB.map.rotate then return 0 end
  local entry = RaidCompassCharDB.entry
  local facing = GetPlayerFacing and GetPlayerFacing()
  if not facing then return 0 end
  -- schematics know which way the entrance faces, so they are right even after /reload or a late zero
  local lay = self.mapFrame and self.mapFrame.layout
  local zero = not entry.manual and lay and lay.facing or entry.facing
  if not zero then return 0 end
  return facing - zero
end

-- checked a moment after the loading screen, when zone name and facing are settled
for _, ev in ipairs({ "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA" }) do
  RC:RegisterEvent(ev, function() RC:After(1, function() RC:CheckInstanceEntry() end) end)
end

---------------------------------------------------------------------------
-- Boss detection from units
---------------------------------------------------------------------------
local function bossFromUnit(unit)
  if not UnitExists(unit) then return nil end
  local id = RC:GetNPCID(UnitGUID(unit))
  return id and RC.npcIndex[id]
end

local function autoSelectBoss(boss)
  if not boss or not RaidCompassDB.autoSelect then return end
  local sel = RC:SelectedBoss()
  if sel == boss then return end
  RC:Select(boss.inst.key, boss.key, "auto")
end

RC:RegisterEvent("PLAYER_TARGET_CHANGED", function()
  local boss = bossFromUnit("target")
  if boss then
    autoSelectBoss(boss)
    if UnitAffectingCombat("target") and UnitAffectingCombat("player") then
      RC:StartEncounter(boss)
    end
  end
end)

RC:RegisterEvent("INSTANCE_ENCOUNTER_ENGAGE_UNIT", function()
  for i = 1, 4 do
    local boss = bossFromUnit("boss" .. i)
    if boss then
      autoSelectBoss(boss)
      if UnitAffectingCombat("player") then RC:StartEncounter(boss) end
      return
    end
  end
end)

---------------------------------------------------------------------------
-- Encounters
---------------------------------------------------------------------------
function RC:StartEncounter(boss)
  if self.encounter then return end
  self.encounter = { boss = boss, start = GetTime(), deaths = {}, deadNpc = {}, lastHit = {} }
  autoSelectBoss(boss)
  -- learn the boss position on the map if we don't know it yet
  self:LearnBossPosition(boss, false)
  self:Fire("ENCOUNTER_START", boss)
end

local function saveDeaths(enc, result)
  local list = {}
  for i, d in ipairs(enc.deaths) do
    if i > 10 then break end
    list[i] = d
  end
  RaidCompassCharDB.lastDeaths = {
    boss = RC:BossId(enc.boss), result = result, duration = GetTime() - enc.start,
    deaths = list, total = #enc.deaths, when = time(),
  }
end

function RC:EndEncounter(result)
  local enc = self.encounter
  if not enc then return end
  self.encounter = nil
  local boss = enc.boss
  local id = self:BossId(boss)
  local stats = RaidCompassDB.stats[id] or { kills = 0, wipes = 0 }
  RaidCompassDB.stats[id] = stats
  local duration = GetTime() - enc.start
  saveDeaths(enc, result)
  local name = self:T(boss).name
  if result == "kill" then
    stats.kills = (stats.kills or 0) + 1
    stats.last = duration
    local newBest = not stats.best or duration < stats.best
    if newBest then stats.best = duration end
    self:SetKilled(boss, true)
    self:LearnBossPosition(boss, true)
    self:Print(L.MSG_KILL, name, self:FormatTime(duration),
      newBest and L.NEW_BEST or self:FormatTime(stats.best), #enc.deaths)
    if RaidCompassDB.autoSelect then
      local nextBoss = self:FirstAliveBoss(boss.inst)
      if nextBoss and nextBoss ~= boss then
        self:After(3, function() self:Select(boss.inst.key, nextBoss.key, "auto") end)
      end
    end
  elseif duration > 15 then
    stats.wipes = (stats.wipes or 0) + 1
    self:Print(L.MSG_WIPE, name, self:FormatTime(duration), stats.wipes)
  end
  self:Fire("ENCOUNTER_END", boss, result, duration)
end

local function anyoneInCombat()
  for unit in RC:GroupUnits() do
    if UnitAffectingCombat(unit) then return true end
  end
  return false
end

local function deadRatio()
  local dead, total = 0, 0
  for unit in RC:GroupUnits() do
    total = total + 1
    if UnitIsDeadOrGhost(unit) then dead = dead + 1 end
  end
  return total > 0 and dead / total or 0
end

local function checkEnd()
  local enc = RC.encounter
  if not enc then return end
  if UnitAffectingCombat("player") or anyoneInCombat() then
    RC:After(2, checkEnd)
    return
  end
  -- bosses that surrender (kill = {}) never die: if most of the raid is alive, count it as a kill
  if #enc.boss.kill == 0 and deadRatio() < 0.5 and GetTime() - enc.start > 20 then
    RC:EndEncounter("kill")
  else
    RC:EndEncounter("wipe")
  end
end

RC:RegisterEvent("PLAYER_REGEN_ENABLED", function()
  if RC.encounter then RC:After(2, checkEnd) end
end)

-- leaving the instance ends a running encounter
RC:On("INSTANCE_CHANGED", function()
  if RC.encounter then RC:EndEncounter("wipe") end
end)

local function checkKill(enc, boss)
  local kill = boss.kill
  if #kill == 0 then return false end
  if boss.killAll then
    for _, id in ipairs(kill) do
      if not enc.deadNpc[id] then return false end
    end
    return true
  end
  for _, id in ipairs(kill) do
    if enc.deadNpc[id] then return true end
  end
  return false
end

---------------------------------------------------------------------------
-- Combat log
---------------------------------------------------------------------------
local DAMAGE_EVENTS = {
  SWING_DAMAGE = true, RANGE_DAMAGE = true, SPELL_DAMAGE = true,
  SPELL_PERIODIC_DAMAGE = true, DAMAGE_SHIELD = true, ENVIRONMENTAL_DAMAGE = true,
}
local ENGAGE_EVENTS = {
  SWING_DAMAGE = true, RANGE_DAMAGE = true, SPELL_DAMAGE = true, SPELL_PERIODIC_DAMAGE = true,
  SPELL_CAST_SUCCESS = true, SPELL_AURA_APPLIED = true, SWING_MISSED = true, SPELL_MISSED = true,
}

RC:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED", function(_, timestamp, event, srcGUID, srcName, srcFlags,
                                                       dstGUID, dstName, dstFlags, ...)
  local enc = RC.encounter

  if event == "UNIT_DIED" then
    local id = RC:GetNPCID(dstGUID)
    if id and not enc and RC.npcIndex[id] and UnitAffectingCombat("player") then
      RC:StartEncounter(RC.npcIndex[id]) -- boss died before we noticed the pull
      enc = RC.encounter
    end
    if id and enc then
      enc.deadNpc[id] = true
      if RC.npcIndex[id] == enc.boss and checkKill(enc, enc.boss) then
        RC:EndEncounter("kill")
      end
    elseif enc and dstName and band(dstFlags or 0, PLAYER_FLAG) > 0 and band(dstFlags or 0, GROUP_FLAGS) > 0 then
      if not enc.dead then enc.dead = {} end
      if not enc.dead[dstName] then -- ignore duplicate events
        enc.dead[dstName] = true
        local hit = enc.lastHit[dstName]
        table.insert(enc.deaths, {
          name = dstName, t = GetTime() - enc.start,
          spell = hit and hit.spell, src = hit and hit.src,
        })
        RC:Fire("DEATH", dstName)
      end
    end
    return
  end

  -- remember the last damage taken by group members (for the death log)
  if enc and DAMAGE_EVENTS[event] and dstName and band(dstFlags or 0, GROUP_FLAGS) > 0
      and band(dstFlags or 0, PLAYER_FLAG) > 0 then
    local spell
    if event == "SWING_DAMAGE" then
      spell = MELEE or "Melee"
    elseif event == "ENVIRONMENTAL_DAMAGE" then
      spell = (select(1, ...)) or "Environment"
    else
      local _, spellName = ...
      spell = spellName
    end
    local h = enc.lastHit[dstName]
    if not h then h = {}; enc.lastHit[dstName] = h end
    h.spell, h.src = spell, srcName
  end

  -- encounter start: boss shows up in combat while we are fighting
  if not enc and ENGAGE_EVENTS[event] then
    local boss
    local id = RC:GetNPCID(srcGUID)
    boss = id and RC.npcIndex[id]
    if not boss then
      id = RC:GetNPCID(dstGUID)
      boss = id and RC.npcIndex[id]
    end
    if boss and UnitAffectingCombat("player") then
      RC:StartEncounter(boss)
    end
  end
end)

---------------------------------------------------------------------------
-- Boss positions (learned automatically, can be set manually on the map)
---------------------------------------------------------------------------
-- instance whose schematic to draw when the client has no map: the selected instance,
-- else the one we are in
-- Inside an instance: the one we are in (or another wing of the same zone picked in the
-- guide, e.g. Scarlet Monastery). Outside: the selected instance.
function RC:LayoutInstance()
  local sel = self:SelectedInstance()
  local cur = self.currentInstance and self.instByKey[self.currentInstance]
  if IsInInstance() and cur then
    if sel and sel ~= cur and self.layouts[sel.key] and self:InstanceMatchesZone(sel, GetRealZoneText()) then
      return sel
    end
    return self.layouts[cur.key] and cur or nil
  end
  if sel and self.layouts[sel.key] then return sel end
end

function RC:CurrentMapKey()
  local mapFile, level = self:GetMapState()
  if not mapFile then
    local inst = self:LayoutInstance()
    return inst and ("layout:" .. inst.key) or nil
  end
  return mapFile .. ":" .. level
end

function RC:LearnBossPosition(boss, overwrite)
  if not self:RefreshCurrentMap() then return end -- world map open: positions refer to the browsed zone
  local key = self:CurrentMapKey()
  if not key then return end
  local inst = self:FindInstanceByMap((self:GetMapState()))
  if inst ~= boss.inst then return end
  local x, y = GetPlayerMapPosition("player")
  if not x or (x == 0 and y == 0) then return end
  RaidCompassDB.bossPos[key] = RaidCompassDB.bossPos[key] or {}
  local id = self:BossId(boss)
  local existing = RaidCompassDB.bossPos[key][id]
  if existing and (existing.manual or not overwrite) then return end
  -- a boss lives on one map level only: forget positions on other levels
  for k, list in pairs(RaidCompassDB.bossPos) do
    if k ~= key and list[id] and not list[id].manual then list[id] = nil end
  end
  RaidCompassDB.bossPos[key][id] = { x = x, y = y }
  self:Fire("MAPDATA_CHANGED")
end

function RC:SetBossPosition(boss, mapKey, x, y, manual)
  if not mapKey then return end
  local id = self:BossId(boss)
  for _, list in pairs(RaidCompassDB.bossPos) do list[id] = nil end
  RaidCompassDB.bossPos[mapKey] = RaidCompassDB.bossPos[mapKey] or {}
  RaidCompassDB.bossPos[mapKey][id] = { x = x, y = y, manual = manual and true or nil }
  self:Fire("MAPDATA_CHANGED")
end

function RC:ClearBossPosition(boss)
  local id = self:BossId(boss)
  for _, list in pairs(RaidCompassDB.bossPos) do list[id] = nil end
  self:Fire("MAPDATA_CHANGED")
end

---------------------------------------------------------------------------
-- Pins (map notes)
---------------------------------------------------------------------------
function RC:AddPin(mapKey, x, y, icon, text, author, silent)
  if not mapKey then return end
  RaidCompassDB.pins[mapKey] = RaidCompassDB.pins[mapKey] or {}
  local list = RaidCompassDB.pins[mapKey]
  -- replace a pin at (almost) the same spot
  for i, p in ipairs(list) do
    if math.abs(p.x - x) < 0.005 and math.abs(p.y - y) < 0.005 then table.remove(list, i) break end
  end
  table.insert(list, { x = x, y = y, icon = icon or 1, text = text or "", author = author })
  if #list > 40 then table.remove(list, 1) end
  self:Fire("MAPDATA_CHANGED")
  if not silent then self:SyncPin(mapKey, list[#list]) end
end

function RC:RemovePinNear(mapKey, x, y, radius)
  local list = mapKey and RaidCompassDB.pins[mapKey]
  if not list then return end
  local best, bestD
  for i, p in ipairs(list) do
    local d = (p.x - x) ^ 2 + (p.y - y) ^ 2
    if not bestD or d < bestD then best, bestD = i, d end
  end
  if best and bestD <= (radius or 0.03) ^ 2 then
    table.remove(list, best)
    self:Fire("MAPDATA_CHANGED")
    return true
  end
end

function RC:ClearPins(mapKey, silent)
  if mapKey then RaidCompassDB.pins[mapKey] = nil end
  self:Fire("MAPDATA_CHANGED")
  if not silent then self:SyncClearPins(mapKey) end
end
