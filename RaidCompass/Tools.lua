-- RaidCompass: raid leader tools (announce, pull timer, ready check, buff check, deaths, marks)
local RC = RaidCompass
local L = RC.L

---------------------------------------------------------------------------
-- Announcements
---------------------------------------------------------------------------
local function prefix()
  return RaidCompassDB.announceHeader and "[RaidCompass] " or ""
end

function RC:AnnounceBoss(kind)
  local inst = self:SelectedInstance()
  if not inst then return end
  local boss = self:SelectedBoss()
  local it = self:T(inst)

  if kind == "trivia" then
    local pool = {}
    if boss and self:T(boss).trivia then
      for _, s in ipairs(self:T(boss).trivia) do pool[#pool + 1] = s end
    end
    for _, s in ipairs(it.trivia or {}) do pool[#pool + 1] = s end
    if #pool == 0 then return end
    self:Send(prefix() .. L.FUN_FACT .. " " .. pool[math.random(#pool)])
    return
  end

  if not boss then -- instance overview: send leader tips
    local lines = { prefix() .. it.name .. ":" }
    for i, s in ipairs(it.tips or {}) do lines[#lines + 1] = i .. ") " .. s end
    self:Send(lines)
    return
  end

  local bt = self:T(boss)
  if kind == "rw" then
    self:Send(bt.name .. ": " .. (bt.keys[1] or ""), self:ResolveChannel(true))
    return
  end

  if kind == "tank" or kind == "heal" or kind == "dps" then
    local label = (kind == "tank" and L.TANK) or (kind == "heal" and L.HEAL) or L.DPS
    if not bt[kind] or bt[kind] == "" then return end
    local text = bt[kind]:gsub("\n", " ")
    self:Send(prefix() .. bt.name .. " - " .. label .. ": " .. text)
    return
  end

  local lines = { prefix() .. bt.name .. ":" }
  for i, s in ipairs(bt.keys) do lines[#lines + 1] = i .. ") " .. s end
  self:Send(lines)
end

---------------------------------------------------------------------------
-- Route through the instance: always on /p, in the language of the clicked button
---------------------------------------------------------------------------
-- the instance we are in (or the wing of the same zone picked in the guide), else the selected one
function RC:RouteInstance()
  local sel = self:SelectedInstance()
  local cur = self.currentInstance and self.instByKey[self.currentInstance]
  if IsInInstance() and cur and not self:InstanceMatchesZone(sel, GetRealZoneText()) then return cur end
  return sel
end

-- which step names this boss? The full name first, then single words of it that are not titles
-- and do not belong to another boss of the instance ("Vazruden the Herald" is just Vazruden in a route)
local TITLES = {}
for w in ("Lord Lady High King Queen Prince Princess Baron Baroness Captain General Commander Overlord " ..
  "Warlord Warchief Priest Priestess Master Grand Archmage Ambassador Keeper Blood Dark Guard Council " ..
  "Instructor Doctor Chief Ancient Stone Black Shadow Hunter Fire Iron"):gmatch("%a+") do TITLES[w] = true end

local function firstStep(steps, needle)
  for i, s in ipairs(steps) do
    if s:find(needle, 1, true) then return i end
  end
end
function RC:FindRouteStep(inst, boss)
  local route = self.routes[inst.key]
  if not route then return nil end
  if route.at and route.at[boss.key] then return route.at[boss.key] end
  local step = firstStep(route.en, boss.en.name)
  if step then return step end
  for word in boss.en.name:gmatch("[%a'%-]+") do
    if #word >= 4 and not TITLES[word] then
      local shared = false
      for _, b in ipairs(inst.bosses) do
        if b ~= boss and b.en.name:find(word, 1, true) then shared = true end
      end
      step = not shared and firstStep(route.en, word)
      if step then return step end
    end
  end
end

-- the way to a boss: its step and the steps right before it that lead there without another boss
function RC:BossRoute(boss)
  local inst = boss.inst
  local route = self.routes[inst.key]
  local last = self:FindRouteStep(inst, boss)
  if not last then return nil end
  local taken = {}
  for _, b in ipairs(inst.bosses) do
    local i = self:FindRouteStep(inst, b)
    if i then taken[i] = true end
  end
  local first = last
  while first > 1 and not taken[first - 1] do first = first - 1 end
  local steps, out = route[self:Lang()] or route.en, {}
  for i = first, last do out[#out + 1] = steps[i] end
  return out
end

local ROUTE_COOLDOWN = 10
local lastRoute = {}
function RC:SendRoute(lang)
  local inst = self:RouteInstance()
  local steps = inst and self.routes[inst.key] and self.routes[inst.key][lang]
  if not steps then return end
  local lines = { prefix() .. (lang == "pl" and "Droga: " or "Route: ") .. (inst[lang] or inst.en).name }
  for i, s in ipairs(steps) do lines[#lines + 1] = i .. ") " .. s end
  -- party members are counted for your own subgroup in a raid too, and /p goes there
  if GetNumPartyMembers() == 0 then
    self:Print(L.ROUTE_NO_PARTY)
    self:Send(lines, "LOCAL")
    return
  end
  local id, now = inst.key .. lang, GetTime()
  if lastRoute[id] and now - lastRoute[id] < ROUTE_COOLDOWN then -- double click: don't flood the party
    self:Print(L.ROUTE_WAIT)
    return
  end
  lastRoute[id] = now
  self:Send(lines, "PARTY")
end

---------------------------------------------------------------------------
-- Pull timer (chat countdown)
---------------------------------------------------------------------------
RC.pullTimers = nil

function RC:CancelPull(silent)
  if not self.pullTimers then return false end
  for _, t in ipairs(self.pullTimers) do self:Cancel(t) end
  self.pullTimers = nil
  if not silent then self:Send(L.PULL_CANCELLED, self:ResolveChannel(true)) end
  self:Fire("PULL_CHANGED")
  return true
end

function RC:StartPull(sec)
  if self:CancelPull() then return end -- second click cancels
  sec = math.floor(tonumber(sec) or RaidCompassDB.pullTime or 10)
  if sec < 3 then sec = 3 elseif sec > 60 then sec = 60 end
  local warn = self:ResolveChannel(true)
  local chat = self:ResolveChannel(false)
  self.pullTimers = {}
  self.pullEnd = GetTime() + sec
  self:Send(string.format(L.PULL_IN, sec), warn)
  for i = math.min(5, sec - 1), 1, -1 do
    table.insert(self.pullTimers, self:After(sec - i, function() self:Send(tostring(i), chat) end))
  end
  table.insert(self.pullTimers, self:After(sec, function()
    self.pullTimers = nil
    self:Send(L.PULL_NOW, warn)
    self:Fire("PULL_CHANGED")
  end))
  self:Fire("PULL_CHANGED")
end

---------------------------------------------------------------------------
-- Ready check
---------------------------------------------------------------------------
function RC:ReadyCheck()
  if self:InGroup() and self:IsLeaderOrAssist() then
    DoReadyCheck()
  else
    self:Print(L.NEED_LEAD)
  end
end

---------------------------------------------------------------------------
-- Raid marks on target
---------------------------------------------------------------------------
function RC:MarkTarget(icon)
  if not UnitExists("target") then self:Print(L.NO_TARGET) return end
  SetRaidTarget("target", icon or 0)
end

---------------------------------------------------------------------------
-- Buff check
---------------------------------------------------------------------------
-- spell IDs are converted to localized names with GetSpellInfo, so it works on any client language
local BUFFS = {
  { id = "fort", label = "BUFF_FORT", class = { PRIEST = true }, spells = { 48161, 48162, 69377 } },
  { id = "motw", label = "BUFF_MOTW", class = { DRUID = true }, spells = { 48469, 48470, 69381 } },
  { id = "kings", label = "BUFF_KINGS", class = { PALADIN = true }, spells = { 20217, 25898, 69378 } },
  { id = "int", label = "BUFF_INT", class = { MAGE = true }, spells = { 42995, 43002, 61024, 61316 } },
  { id = "flask", label = "BUFF_FLASK", spells = { 53760, 53755, 53758, 54212, 53752, 62380 } },
  { id = "food", label = "BUFF_FOOD", spells = { 19705 } },
}

local function buffNames(def)
  if def.names then return def.names end
  local names = {}
  for _, id in ipairs(def.spells) do
    local n = GetSpellInfo(id)
    if n then names[n] = true end
  end
  def.names = names
  return names
end

function RC:GetComposition()
  local comp = { classes = {}, total = 0, dead = 0, offline = 0, groups = {} }
  local n = GetNumRaidMembers()
  if n > 0 then
    for i = 1, n do
      local name, _, subgroup, _, _, classFile, _, online, isDead = GetRaidRosterInfo(i)
      if name then
        comp.total = comp.total + 1
        comp.classes[classFile or "?"] = (comp.classes[classFile or "?"] or 0) + 1
        if not online then comp.offline = comp.offline + 1 end
        if isDead then comp.dead = comp.dead + 1 end
        comp.groups[subgroup] = (comp.groups[subgroup] or 0) + 1
      end
    end
  else
    for unit in self:GroupUnits() do
      local _, classFile = UnitClass(unit)
      comp.total = comp.total + 1
      comp.classes[classFile or "?"] = (comp.classes[classFile or "?"] or 0) + 1
      if not UnitIsConnected(unit) then comp.offline = comp.offline + 1 end
      if UnitIsDeadOrGhost(unit) then comp.dead = comp.dead + 1 end
    end
  end
  return comp
end

-- returns { {label=, missing={names}} ... } for buffs the raid can provide
function RC:ScanBuffs()
  local comp = self:GetComposition()
  local result = {}
  for _, def in ipairs(BUFFS) do
    local available = true
    if def.class then
      available = false
      for cls in pairs(def.class) do
        if comp.classes[cls] then available = true end
      end
    end
    if available then
      local names = buffNames(def)
      local missing = {}
      for unit, uname in self:GroupUnits() do
        if UnitIsConnected(unit) and not UnitIsDeadOrGhost(unit) then
          local has = false
          for i = 1, 40 do
            local bname = UnitBuff(unit, i)
            if not bname then break end
            if names[bname] then has = true break end
          end
          if not has then missing[#missing + 1] = uname end
        end
      end
      result[#result + 1] = { label = L[def.label], missing = missing }
    end
  end
  return result
end

function RC:BuffCheck(report)
  local result = self:ScanBuffs()
  local lines, allOk = {}, true
  for _, r in ipairs(result) do
    if #r.missing > 0 then
      allOk = false
      table.sort(r.missing)
      lines[#lines + 1] = string.format(L.BUFF_MISSING, r.label, #r.missing, table.concat(r.missing, ", "))
    end
  end
  if allOk then lines = { L.BUFF_ALL_OK } end
  if report and self:InGroup() then
    table.insert(lines, 1, prefix() .. L.BUFF_CHECK)
    self:Send(lines)
  else
    for _, l in ipairs(lines) do self:Print(l) end
  end
  return result
end

---------------------------------------------------------------------------
-- Death report (first deaths of the last / current encounter)
---------------------------------------------------------------------------
function RC:GetDeathLog()
  local enc = self.encounter
  if enc then
    return { boss = self:BossId(enc.boss), result = "active", duration = GetTime() - enc.start,
      deaths = enc.deaths, total = #enc.deaths }
  end
  local last = RaidCompassCharDB.lastDeaths
  if last and last.boss then return last end
end

function RC:FormatDeathLog(log, max)
  local inst, bossKey = log.boss:match("^([^:]+):(.+)$")
  local boss = self:GetBoss(inst, bossKey)
  local bname = boss and self:T(boss).name or log.boss
  local result = (log.result == "kill" and L.RESULT_KILL) or (log.result == "active" and L.RESULT_ACTIVE) or L.RESULT_WIPE
  local header = string.format(L.DEATHS_HEADER, bname, result, self:FormatTime(log.duration), log.total or #log.deaths)
  local parts = {}
  for i, d in ipairs(log.deaths) do
    if i > (max or 5) then break end
    local cause = d.spell and (" - " .. d.spell) or ""
    parts[#parts + 1] = string.format("%d. %s %s%s", i, d.name, self:FormatTime(d.t), cause)
  end
  return header, parts
end

function RC:ReportDeaths(report)
  local log = self:GetDeathLog()
  if not log then self:Print(L.NO_DEATHS) return end
  local header, parts = self:FormatDeathLog(log, 5)
  if report and self:InGroup() then
    local lines = { prefix() .. header }
    if #parts > 0 then lines[#lines + 1] = table.concat(parts, ", ") end
    self:Send(lines)
  else
    self:Print(header)
    for _, p in ipairs(parts) do self:Print("  " .. p) end
  end
end
