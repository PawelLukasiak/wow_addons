-- PartyBlacklist: saved list, group scan, party shout, /bl
local PB = PartyBlacklist
PB.version = GetAddOnMetadata("PartyBlacklist", "Version") or "?"

local MAX_REASON = 120        -- bytes; keeps the whole message below the 255 byte chat limit
local SCAN_DELAY = 1          -- names of new members need a moment to arrive
local LOGIN_DELAY = 5         -- the roster can be empty right after a loading screen

PB.L = setmetatable({}, { __index = function(_, k)
  local lang = PartyBlacklistDB and PartyBlacklistDB.lang or "pl"
  return (PB.Locales[lang] or PB.Locales.en)[k] or k
end })
local L = PB.L

function PB:Print(msg)
  DEFAULT_CHAT_FRAME:AddMessage("|cffff3333Party|r|cffffd100Blacklist|r: " .. msg)
end

---------------------------------------------------------------------------
-- names and text
---------------------------------------------------------------------------
-- string.lower only handles ASCII; also fold two-byte Latin-1 letters
local function lower(s)
  return (s:lower():gsub("\195([\128-\158])", function(c)
    if c == "\151" then return nil end -- multiplication sign
    return "\195" .. string.char(c:byte() + 32)
  end))
end

-- "Name", "Name-Realm" or name + realm -> list key, display name
local function identify(name, realm)
  name = strtrim(name or "")
  if not realm or realm == "" then
    local n, r = name:match("^([^%-]+)%-(.+)$")
    if n then name, realm = n, r end
  end
  if name == "" or name:find("[%s|%d]") then return nil end
  name = lower(name):gsub("^%l", string.upper)
  local home = GetRealmName()
  if not realm or realm == "" or lower(realm) == lower(home) then
    return lower(name .. "-" .. home), name
  end
  return lower(name .. "-" .. realm), name .. "-" .. realm
end

-- no links, colours or line breaks (they break SendChatMessage), cut on a UTF-8 boundary
local function cleanReason(s)
  s = (s or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|H.-|h(.-)|h", "%1"):gsub("|r", "")
  s = strtrim((s:gsub("|", "/"):gsub("%c", " ")))
  if #s > MAX_REASON then
    local n = MAX_REASON
    while n > 0 and s:byte(n + 1) >= 128 and s:byte(n + 1) < 192 do n = n - 1 end
    s = s:sub(1, n)
  end
  return s
end

---------------------------------------------------------------------------
-- list
---------------------------------------------------------------------------
-- calls fn(name, realm) for everyone else in the group
local function eachMember(fn)
  local raid = GetNumRaidMembers()
  local prefix, count = "party", GetNumPartyMembers()
  if raid > 0 then prefix, count = "raid", raid end
  for i = 1, count do
    local unit = prefix .. i
    if not UnitIsUnit(unit, "player") then fn(UnitName(unit)) end
  end
end

local function inGroup(key)
  local found = false
  eachMember(function(name, realm)
    if name and identify(name, realm) == key then found = true end
  end)
  return found
end

function PB:Changed()
  if PB.Refresh then PB.Refresh() end
end

-- returns true when the entry was saved
function PB:Add(name, reason, realm)
  local key, display = identify(name, realm)
  if not key then self:Print(L.NO_NAME) return false end
  if key == identify(UnitName("player")) then self:Print(L.SELF) return false end
  local list = PartyBlacklistDB.list
  local old = list[key]
  reason = reason and cleanReason(reason) or (old and old.reason) or ""
  list[key] = { name = display, reason = reason, added = old and old.added or time() }
  self:Print((old and L.UPDATED or L.ADDED):format(display))
  -- do not shout about someone you are adding in the middle of a run
  if not old and inGroup(key) then
    PartyBlacklistCharDB.announced[key] = true
    self:Print(L.IN_GROUP)
  end
  self:Changed()
  return true
end

function PB:AddTarget(reason)
  if not UnitIsPlayer("target") then self:Print(L.NO_NAME) return false end
  local name, realm = UnitName("target")
  return self:Add(name, reason, realm)
end

function PB:Remove(name)
  local key, display = identify(name)
  if not key then self:Print(L.NO_NAME) return end
  local entry = PartyBlacklistDB.list[key]
  if not entry then self:Print(L.NOT_FOUND:format(display)) return end
  PartyBlacklistDB.list[key] = nil
  PartyBlacklistCharDB.announced[key] = nil
  self:Print(L.REMOVED:format(entry.name))
  self:Changed()
end

function PB:Sorted()
  local out = {}
  for _, e in pairs(PartyBlacklistDB.list) do out[#out + 1] = e end
  table.sort(out, function(a, b) return a.name < b.name end)
  return out
end

---------------------------------------------------------------------------
-- warning
---------------------------------------------------------------------------
function PB:BuildMessage(entry)
  local msg = L.SHOUT:format(entry.name)
  if PartyBlacklistDB.showReason and entry.reason ~= "" then
    msg = msg .. L.SHOUT_REASON:format(entry.reason)
  end
  return msg
end

local function warn(entry)
  local text = L.WARN:format(entry.name)
  PB:Print("|cffff3333" .. text .. "|r" .. (entry.reason ~= "" and L.SHOUT_REASON:format(entry.reason) or ""))
  RaidNotice_AddMessage(RaidWarningFrame, L.WARN_SCREEN:format(entry.name), ChatTypeInfo["RAID_WARNING"])
  PlaySound("RaidWarning")
  -- party only: in raids and battlegrounds the warning stays private
  if PartyBlacklistDB.shout and GetNumRaidMembers() == 0 and GetNumPartyMembers() > 0 then
    SendChatMessage(PB:BuildMessage(entry), "PARTY")
  end
end

local timer = CreateFrame("Frame")
timer:Hide()
local scanAt

local function scheduleScan(delay, restart)
  if scanAt and not restart then return end
  scanAt = GetTime() + delay
  timer:Show()
end

function PB:Scan()
  local announced = PartyBlacklistCharDB.announced
  local present, unknown = {}, false
  eachMember(function(name, realm)
    if not name or name == UNKNOWNOBJECT then unknown = true return end
    local key = identify(name, realm)
    if not key then return end
    present[key] = true
    local entry = PartyBlacklistDB.list[key]
    if entry and not announced[key] then
      announced[key] = true
      warn(entry)
    end
  end)
  if unknown then scheduleScan(SCAN_DELAY) return end
  -- whoever left the group is announced again next time
  for key in pairs(announced) do
    if not present[key] then announced[key] = nil end
  end
end

timer:SetScript("OnUpdate", function(self)
  if GetTime() < scanAt then return end
  scanAt = nil
  self:Hide()
  PB:Scan()
end)

---------------------------------------------------------------------------
-- events
---------------------------------------------------------------------------
local events = CreateFrame("Frame", "PartyBlacklistEventFrame")
events:RegisterEvent("ADDON_LOADED")
events:SetScript("OnEvent", function(self, event, arg1)
  if event == "ADDON_LOADED" then
    if arg1 ~= "PartyBlacklist" then return end
    self:UnregisterEvent("ADDON_LOADED")
    PartyBlacklistDB = PartyBlacklistDB or {}
    local db = PartyBlacklistDB
    db.lang = db.lang or "pl"
    db.list = db.list or {}
    if db.shout == nil then db.shout = true end
    if db.showReason == nil then db.showReason = true end
    PartyBlacklistCharDB = PartyBlacklistCharDB or {}
    PartyBlacklistCharDB.announced = PartyBlacklistCharDB.announced or {}
    self:RegisterEvent("PLAYER_LOGIN")
    self:RegisterEvent("PLAYER_ENTERING_WORLD")
    self:RegisterEvent("PARTY_MEMBERS_CHANGED")
    self:RegisterEvent("RAID_ROSTER_UPDATE")
  elseif event == "PLAYER_LOGIN" then
    PB:Print(L.LOADED:format(PB.version, #PB:Sorted()))
  elseif event == "PLAYER_ENTERING_WORLD" then
    scheduleScan(LOGIN_DELAY, true)
  else
    scheduleScan(SCAN_DELAY)
  end
end)

---------------------------------------------------------------------------
-- commands
---------------------------------------------------------------------------
function PB:SetOption(key, value)
  PartyBlacklistDB[key] = value
  if key == "shout" then self:Print(value and L.SHOUT_ON or L.SHOUT_OFF)
  else self:Print(value and L.REASON_ON or L.REASON_OFF) end
  self:Changed()
end

function PB:SetLang(lang)
  PartyBlacklistDB.lang = lang
  self:Print(L.LANG_SET)
  self:Changed()
end

SLASH_PARTYBLACKLIST1 = "/bl"
SLASH_PARTYBLACKLIST2 = "/czarnalista"
SLASH_PARTYBLACKLIST3 = "/partyblacklist"
SlashCmdList["PARTYBLACKLIST"] = function(msg)
  local cmd, rest = strtrim(msg or ""):match("^(%S*)%s*(.*)$")
  cmd = cmd:lower()
  local name, reason = rest:match("^(%S+)%s*(.*)$")
  if reason == "" then reason = nil end
  if cmd == "" then
    PB:ToggleWindow()
  elseif cmd == "add" or cmd == "dodaj" then
    if name then PB:Add(name, reason) else PB:AddTarget() end
  elseif cmd == "target" or cmd == "cel" then
    PB:AddTarget(rest ~= "" and rest or nil)
  elseif cmd == "del" or cmd == "remove" or cmd == "usun" then
    PB:Remove(name)
  elseif cmd == "list" or cmd == "lista" then
    local list = PB:Sorted()
    if #list == 0 then PB:Print(L.EMPTY) return end
    PB:Print(L.LIST:format(#list))
    for _, e in ipairs(list) do
      PB:Print("  |cffffd100" .. e.name .. "|r" .. (e.reason ~= "" and " - " .. e.reason or ""))
    end
  elseif cmd == "test" then
    PB:Print(PB:BuildMessage(PB:Sorted()[1] or { name = "Test", reason = "test" }))
  elseif cmd == "shout" then
    PB:SetOption("shout", not PartyBlacklistDB.shout)
  elseif cmd == "reason" then
    PB:SetOption("showReason", not PartyBlacklistDB.showReason)
  elseif cmd == "lang" then
    local lang = rest:lower()
    if not PB.Locales[lang] then lang = PartyBlacklistDB.lang == "pl" and "en" or "pl" end
    PB:SetLang(lang)
  else
    for _, line in ipairs(L.HELP) do PB:Print(line) end
  end
end
