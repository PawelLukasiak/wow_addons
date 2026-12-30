-- RaidCompass: core (namespace, saved variables, events, scheduler, helpers)
RaidCompass = RaidCompass or {}
local RC = RaidCompass

-- single source of truth: "## Version" in RaidCompass.toc (bump it with every change)
RC.version = (GetAddOnMetadata and GetAddOnMetadata("RaidCompass", "Version")) or "?"
RC.instances = RC.instances or {}
RC.instByKey = {}
RC.npcIndex = {}
RC.PREFIX = "RaidCompass"

---------------------------------------------------------------------------
-- Defaults / saved variables
---------------------------------------------------------------------------
local DEFAULTS = {
  lang = "pl",
  stripPL = false,          -- remove Polish diacritics (if your font lacks them)
  autoSelect = true,        -- auto-select instance/boss from zone, target and combat
  autoOpenMap = true,       -- open the mini map when entering a supported raid
  autoOpenMapDungeon = false, -- same for 5-man dungeons
  syncAccept = true,        -- accept selection/pins from raid leader/assists
  syncSend = true,          -- as leader, broadcast my selection to the raid
  pullTime = 10,
  channel = "AUTO",         -- AUTO, RAID, PARTY, SAY, GUILD, OFFICER, LOCAL
  announceHeader = true,
  map = {
    shown = true, locked = false, scale = 1, alpha = 1, width = 280,
    showRaid = true, showTips = true, tipMode = "keys", zoom = 1,
    rotate = true,            -- turn the map with the character (zero = facing at instance entry)
  },
  guide = { tab = "tactics" },
  minimap = { angle = 215, hide = false },
  bossPos = {},
  pins = {},
  stats = {},
}

local CHAR_DEFAULTS = {
  killed = {},
  entry = {},               -- { name = instance name, facing = radians } at the last instance entry
  lastDeaths = {},
}

local function copyDefaults(src, dst)
  if type(dst) ~= "table" then dst = {} end
  for k, v in pairs(src) do
    if type(v) == "table" then
      dst[k] = copyDefaults(v, dst[k])
    elseif dst[k] == nil then
      dst[k] = v
    end
  end
  return dst
end

---------------------------------------------------------------------------
-- Localization proxy:  RC.L.KEY  -> string in the current language
---------------------------------------------------------------------------
RC.L = setmetatable({}, {
  __index = function(_, key)
    local lang = (RaidCompassDB and RaidCompassDB.lang) or "pl"
    local t = RC.Locales and (RC.Locales[lang] or RC.Locales.en)
    local s = (t and t[key]) or (RC.Locales and RC.Locales.en[key]) or key
    return RC:Fix(s)
  end,
})

function RC:Lang()
  return (RaidCompassDB and RaidCompassDB.lang) or "pl"
end

-- Polish diacritics -> ASCII (UTF-8 aware, plain replacements)
local PL_MAP = {
  ["ą"] = "a", ["ć"] = "c", ["ę"] = "e", ["ł"] = "l", ["ń"] = "n", ["ó"] = "o",
  ["ś"] = "s", ["ź"] = "z", ["ż"] = "z", ["Ą"] = "A", ["Ć"] = "C", ["Ę"] = "E",
  ["Ł"] = "L", ["Ń"] = "N", ["Ó"] = "O", ["Ś"] = "S", ["Ź"] = "Z", ["Ż"] = "Z",
}
function RC:StripPL(s)
  if type(s) ~= "string" then return s end
  return (s:gsub("[\195\196\197][\128-\191]", function(c) return PL_MAP[c] or c end))
end

-- Text for addon widgets (uses Arial Narrow which has Polish glyphs)
function RC:Fix(s)
  if RaidCompassDB and RaidCompassDB.stripPL then return self:StripPL(s) end
  return s
end

-- Text for Blizzard widgets using Friz Quadrata (tooltips, popups): always ASCII
function RC:Safe(s)
  return self:StripPL(s)
end

-- Localized sub-table of an instance or boss definition
function RC:T(def)
  if not def then return nil end
  return def[self:Lang()] or def.en
end

---------------------------------------------------------------------------
-- Fonts (Arial Narrow supports Polish characters)
---------------------------------------------------------------------------
local FONT = "Fonts\\ARIALN.TTF"
local function makeFont(name, size, flags, r, g, b)
  local f = CreateFont(name)
  f:SetFont(FONT, size, flags or "")
  f:SetTextColor(r or 1, g or 1, b or 1)
  f:SetShadowColor(0, 0, 0, 1)
  f:SetShadowOffset(1, -1)
  return f
end
RC.fonts = {
  normal = makeFont("RaidCompassFontNormal", 13),
  small = makeFont("RaidCompassFontSmall", 12),
  tiny = makeFont("RaidCompassFontTiny", 10, "OUTLINE"),
  header = makeFont("RaidCompassFontHeader", 14, nil, 1, 0.82, 0),
  title = makeFont("RaidCompassFontTitle", 15, "OUTLINE", 1, 0.82, 0),
  button = makeFont("RaidCompassFontButton", 12, nil, 1, 0.82, 0),
  buttonHL = makeFont("RaidCompassFontButtonHL", 12, nil, 1, 1, 1),
  buttonDis = makeFont("RaidCompassFontButtonDis", 12, nil, 0.5, 0.5, 0.5),
}

---------------------------------------------------------------------------
-- Instance registry
---------------------------------------------------------------------------
-- schematic maps for instances that have no map in the 3.3.5a client (see Layouts/*.lua)
RC.layouts = RC.layouts or {}
function RC:RegisterLayout(key, def)
  self.layouts[key] = def
end

function RC:RegisterInstance(def)
  table.insert(self.instances, def)
end

function RC:BuildIndex()
  table.sort(self.instances, function(a, b) return (a.order or 99) < (b.order or 99) end)
  wipe(self.instByKey)
  wipe(self.npcIndex)
  for _, inst in ipairs(self.instances) do
    self.instByKey[inst.key] = inst
    inst.bossByKey = {}
    for bi, boss in ipairs(inst.bosses) do
      boss.index = bi
      boss.inst = inst
      inst.bossByKey[boss.key] = boss
      for _, id in ipairs(boss.npc or {}) do
        self.npcIndex[id] = boss
      end
      if not boss.kill then boss.kill = boss.npc or {} end
    end
  end
end

function RC:GetBoss(instKey, bossKey)
  local inst = self.instByKey[instKey]
  return inst and inst.bossByKey[bossKey]
end

function RC:BossId(boss)
  return boss.inst.key .. ":" .. boss.key
end

-- NPC id from a 3.3.5 GUID ("0xF130003E9C0012AB" -> 0x3E9C)
function RC:GetNPCID(guid)
  if not guid then return nil end
  local unitType = tonumber(guid:sub(5, 5), 16)
  if not unitType then return nil end
  unitType = unitType % 8
  if unitType ~= 3 and unitType ~= 5 then return nil end -- creature / vehicle
  return tonumber(guid:sub(9, 12), 16)
end

---------------------------------------------------------------------------
-- Simple callback bus
---------------------------------------------------------------------------
RC.callbacks = {}
function RC:On(name, fn)
  self.callbacks[name] = self.callbacks[name] or {}
  table.insert(self.callbacks[name], fn)
end
function RC:Fire(name, ...)
  local list = self.callbacks[name]
  if not list then return end
  for _, fn in ipairs(list) do
    local ok, err = pcall(fn, ...)
    if not ok then geterrorhandler()(err) end
  end
end

---------------------------------------------------------------------------
-- Events
---------------------------------------------------------------------------
local eventFrame = CreateFrame("Frame", "RaidCompassEventFrame")
RC.eventFrame = eventFrame
local handlers = {}
function RC:RegisterEvent(event, fn)
  if not handlers[event] then
    handlers[event] = {}
    pcall(eventFrame.RegisterEvent, eventFrame, event) -- unknown events must not break loading
  end
  table.insert(handlers[event], fn)
end
eventFrame:SetScript("OnEvent", function(_, event, ...)
  local list = handlers[event]
  if not list then return end
  for i = 1, #list do
    local ok, err = pcall(list[i], event, ...)
    if not ok then geterrorhandler()(err) end
  end
end)

---------------------------------------------------------------------------
-- Scheduler (no C_Timer in 3.3.5)
---------------------------------------------------------------------------
local timers = {}
local timerFrame = CreateFrame("Frame")
timerFrame:Hide()
timerFrame:SetScript("OnUpdate", function(self)
  local now = GetTime()
  local i = 1
  while i <= #timers do
    local t = timers[i]
    if t.cancelled then
      table.remove(timers, i)
    elseif now >= t.at then
      table.remove(timers, i)
      local ok, err = pcall(t.fn)
      if not ok then geterrorhandler()(err) end
    else
      i = i + 1
    end
  end
  if #timers == 0 then self:Hide() end
end)

function RC:After(delay, fn)
  local t = { at = GetTime() + delay, fn = fn }
  table.insert(timers, t)
  timerFrame:Show()
  return t
end

function RC:Cancel(t)
  if t then t.cancelled = true end
end

---------------------------------------------------------------------------
-- Group helpers
---------------------------------------------------------------------------
function RC:InRaid() return GetNumRaidMembers() > 0 end
function RC:InParty() return GetNumRaidMembers() == 0 and GetNumPartyMembers() > 0 end
function RC:InGroup() return GetNumRaidMembers() > 0 or GetNumPartyMembers() > 0 end

function RC:IsLeader()
  if self:InRaid() then return IsRaidLeader() and true or false end
  if self:InParty() then return IsPartyLeader() and true or false end
  return true
end

function RC:IsLeaderOrAssist()
  if self:InRaid() then return (IsRaidLeader() or IsRaidOfficer()) and true or false end
  return self:IsLeader()
end

-- iterate group units: for unit, name in RC:GroupUnits() do ... end (includes player)
function RC:GroupUnits()
  local units = {}
  local n = GetNumRaidMembers()
  if n > 0 then
    for i = 1, n do units[#units + 1] = "raid" .. i end
  else
    units[1] = "player"
    for i = 1, GetNumPartyMembers() do units[#units + 1] = "party" .. i end
  end
  local i = 0
  return function()
    i = i + 1
    local u = units[i]
    if u then return u, UnitName(u) end
  end
end

function RC:ClassColor(classFile)
  local c = classFile and RAID_CLASS_COLORS[classFile]
  if c then return c.r, c.g, c.b end
  return 0.7, 0.7, 0.7
end

---------------------------------------------------------------------------
-- Output: local print and chat announcements
---------------------------------------------------------------------------
function RC:Print(msg, ...)
  if select("#", ...) > 0 then msg = string.format(msg, ...) end
  DEFAULT_CHAT_FRAME:AddMessage("|cff33ccffRaid|r|cffffd100Compass|r: " .. tostring(msg))
end

local CHANNELS = { "AUTO", "RAID", "PARTY", "SAY", "GUILD", "OFFICER", "LOCAL" }
RC.CHANNELS = CHANNELS

function RC:ResolveChannel(warning)
  local ch = RaidCompassDB.channel or "AUTO"
  if ch == "AUTO" then
    if self:InRaid() then
      if warning and self:IsLeaderOrAssist() then return "RAID_WARNING" end
      return "RAID"
    elseif self:InParty() then
      return "PARTY"
    end
    return "LOCAL"
  end
  if ch == "RAID" and warning and self:InRaid() and self:IsLeaderOrAssist() then return "RAID_WARNING" end
  if ch == "RAID" and not self:InRaid() then return self:InParty() and "PARTY" or "LOCAL" end
  if ch == "PARTY" and not self:InGroup() then return "LOCAL" end
  return ch
end

-- split a UTF-8 string into chunks <= maxBytes on word boundaries
local function splitChat(text, maxBytes)
  local out, cur = {}, ""
  for word in text:gmatch("%S+") do
    if cur == "" then
      cur = word
    elseif #cur + 1 + #word <= maxBytes then
      cur = cur .. " " .. word
    else
      out[#out + 1] = cur
      cur = word
    end
    while #cur > maxBytes do -- very long single word: cut at a UTF-8 boundary
      local cut = maxBytes
      while cut > 1 and cur:byte(cut + 1) and cur:byte(cut + 1) >= 128 and cur:byte(cut + 1) < 192 do
        cut = cut - 1
      end
      out[#out + 1] = cur:sub(1, cut)
      cur = cur:sub(cut + 1)
    end
  end
  if cur ~= "" then out[#out + 1] = cur end
  return out
end

local sendQueue, sending = {}, false
local function pump()
  local item = table.remove(sendQueue, 1)
  if not item then sending = false return end
  if item.channel == "LOCAL" then
    RC:Print(item.text)
  else
    SendChatMessage(item.text, item.channel)
  end
  RC:After(0.35, pump)
end

-- Send lines to chat. channel: explicit channel or nil (resolved from options)
function RC:Send(lines, channel)
  if type(lines) == "string" then lines = { lines } end
  channel = channel or self:ResolveChannel(false)
  for _, line in ipairs(lines) do
    local text = tostring(line):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""):gsub("|", "/")
    if RaidCompassDB.stripPL then text = self:StripPL(text) end
    for _, chunk in ipairs(splitChat(text, 250)) do
      sendQueue[#sendQueue + 1] = { text = chunk, channel = channel }
    end
  end
  if not sending then
    sending = true
    pump()
  end
end

---------------------------------------------------------------------------
-- Selection (current instance + boss shown in map/guide)
---------------------------------------------------------------------------
RC.sel = { inst = nil, boss = nil }

-- bossKey may be nil (= instance overview). source: "user", "auto", "sync"
function RC:Select(instKey, bossKey, source)
  local inst = self.instByKey[instKey]
  if not inst then return end
  if bossKey and not inst.bossByKey[bossKey] then bossKey = nil end
  if self.sel.inst == instKey and self.sel.boss == bossKey then return end
  self.sel.inst, self.sel.boss = instKey, bossKey
  RaidCompassCharDB.lastSel = { inst = instKey, boss = bossKey }
  self:Fire("SELECTION_CHANGED", instKey, bossKey, source)
end

function RC:SelectedInstance() return self.instByKey[self.sel.inst] end
function RC:SelectedBoss()
  local inst = self:SelectedInstance()
  return inst and self.sel.boss and inst.bossByKey[self.sel.boss]
end

-- step through bosses of the selected instance (dir = 1 / -1)
function RC:SelectStep(dir)
  local inst = self:SelectedInstance()
  if not inst then return end
  local boss = self:SelectedBoss()
  local idx = boss and boss.index or 0
  idx = idx + dir
  if idx < 1 then idx = #inst.bosses end
  if idx > #inst.bosses then idx = 1 end
  self:Select(inst.key, inst.bosses[idx].key, "user")
end

function RC:IsKilled(boss)
  local k = RaidCompassCharDB.killed[boss.inst.key]
  return k and k[boss.key] and true or false
end

function RC:SetKilled(boss, value)
  local db = RaidCompassCharDB.killed
  db[boss.inst.key] = db[boss.inst.key] or {}
  db[boss.inst.key][boss.key] = value and time() or nil
  self:Fire("KILLS_CHANGED", boss)
end

function RC:ResetKills(instKey)
  if instKey then RaidCompassCharDB.killed[instKey] = nil else wipe(RaidCompassCharDB.killed) end
  self:Fire("KILLS_CHANGED")
end

function RC:FirstAliveBoss(inst)
  for _, b in ipairs(inst.bosses) do
    if not self:IsKilled(b) then return b end
  end
  return inst.bosses[1]
end

function RC:FormatTime(sec)
  if not sec then return "-" end
  sec = math.floor(sec + 0.5)
  return string.format("%d:%02d", math.floor(sec / 60), sec % 60)
end

---------------------------------------------------------------------------
-- UI helpers shared by frames
---------------------------------------------------------------------------
RC.BACKDROP = {
  bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
  edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
  tile = true, tileSize = 16, edgeSize = 14,
  insets = { left = 3, right = 3, top = 3, bottom = 3 },
}

function RC:CreateButton(parent, text, width, height, name)
  local b = CreateFrame("Button", name, parent, "UIPanelButtonTemplate")
  b:SetWidth(width or 80)
  b:SetHeight(height or 22)
  b:SetNormalFontObject(self.fonts.button)
  b:SetHighlightFontObject(self.fonts.buttonHL)
  b:SetDisabledFontObject(self.fonts.buttonDis)
  b:SetText(text or "")
  return b
end

function RC:SetTooltip(frame, titleFn, bodyFn)
  frame:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    local title = type(titleFn) == "function" and titleFn(self) or titleFn
    GameTooltip:AddLine(RC:Safe(title or ""), 1, 0.82, 0)
    local body = type(bodyFn) == "function" and bodyFn(self) or bodyFn
    if body and body ~= "" then GameTooltip:AddLine(RC:Safe(body), 1, 1, 1, true) end
    GameTooltip:Show()
  end)
  frame:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

---------------------------------------------------------------------------
-- Startup
---------------------------------------------------------------------------
RC:RegisterEvent("ADDON_LOADED", function(_, name)
  if name ~= "RaidCompass" then return end
  RaidCompassDB = copyDefaults(DEFAULTS, RaidCompassDB)
  RaidCompassCharDB = copyDefaults(CHAR_DEFAULTS, RaidCompassCharDB)
  -- forget kill marks older than 7 days (raid lockouts are weekly)
  local now = time()
  for ik, list in pairs(RaidCompassCharDB.killed) do
    for bk, t in pairs(list) do
      if type(t) ~= "number" or now - t > 7 * 24 * 3600 then list[bk] = nil end
    end
    if not next(list) then RaidCompassCharDB.killed[ik] = nil
    end
  end
  RC:BuildIndex()
  local last = RaidCompassCharDB.lastSel
  if last and RC.instByKey[last.inst] then
    RC.sel.inst, RC.sel.boss = last.inst, last.boss
  elseif RC.instances[1] then
    RC.sel.inst = RC.instances[1].key
    RC.sel.boss = RC.instances[1].bosses[1].key
  end
  RC:Fire("DB_READY")
end)

RC:RegisterEvent("PLAYER_LOGIN", function()
  RC:Fire("LOGIN")
  RC:Print(RC.L.LOADED, RC.version)
end)

---------------------------------------------------------------------------
-- Slash commands
---------------------------------------------------------------------------
SLASH_RAIDCOMPASS1 = "/rc"
SLASH_RAIDCOMPASS2 = "/raidcompass"
SlashCmdList["RAIDCOMPASS"] = function(msg)
  msg = strtrim(msg or "")
  local cmd, rest = msg:match("^(%S*)%s*(.-)$")
  cmd = (cmd or ""):lower()
  if cmd == "" or cmd == "guide" then
    RC:ToggleGuide()
  elseif cmd == "map" then
    RC:ToggleMap()
  elseif cmd == "lang" then
    local l = rest:lower()
    if l ~= "pl" and l ~= "en" then l = (RC:Lang() == "pl") and "en" or "pl" end
    RaidCompassDB.lang = l
    RC:Fire("LANG_CHANGED")
    RC:Print(RC.L.LANG_SET)
  elseif cmd == "pull" then
    RC:StartPull(tonumber(rest) or RaidCompassDB.pullTime)
  elseif cmd == "buffs" then
    RC:BuffCheck(rest == "report")
  elseif cmd == "deaths" then
    RC:ReportDeaths(rest == "report")
  elseif cmd == "next" then
    RC:SelectStep(1)
  elseif cmd == "prev" then
    RC:SelectStep(-1)
  elseif cmd == "announce" then
    RC:AnnounceBoss("keys")
  elseif cmd == "route" or cmd == "droga" then
    local l = rest:lower()
    RC:SendRoute((l == "pl" or l == "en") and l or RC:Lang())
  elseif cmd == "reset" then
    RC:ResetKills(RC.sel.inst)
    RC:Print(RC.L.KILLS_RESET)
  elseif cmd == "options" or cmd == "config" then
    RC:OpenOptions()
  elseif cmd == "north" or cmd == "zero" then
    RC:SetEntryFacing(true)
  elseif cmd == "resetpos" then
    RC:ResetPositions()
  else
    for _, line in ipairs(RC.L.HELP_LINES) do RC:Print(line) end
  end
end
