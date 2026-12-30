-- Offline smoke test: loads RaidCompass with a stubbed WoW 3.3.5 API and runs scenarios.
-- Usage (repo root): lua tools/test_addon.lua
local root = "RaidCompass/"
local failures = 0
local function check(cond, msg)
  if cond then print("  ok   " .. msg) else failures = failures + 1; print("  FAIL " .. msg) end
end

---------------------------------------------------------------------------
-- Lua 5.1 / WoW globals
---------------------------------------------------------------------------
unpack = unpack or table.unpack
wipe = function(t) for k in pairs(t) do t[k] = nil end return t end
tinsert, tremove = table.insert, table.remove
strtrim = function(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
strsplit = function(sep, s)
  local out = {}
  for piece in (s .. sep):gmatch("(.-)" .. sep) do out[#out + 1] = piece end
  return unpack(out)
end
bit = { band = function(a, b) local r, p = 0, 1 while a > 0 and b > 0 do
    if a % 2 == 1 and b % 2 == 1 then r = r + p end a, b, p = math.floor(a / 2), math.floor(b / 2), p * 2 end return r end,
  bor = function(...) local r = 0 for _, v in ipairs({ ... }) do
    local a, b, p, res = r, v, 1, 0
    while a > 0 or b > 0 do if a % 2 == 1 or b % 2 == 1 then res = res + p end a, b, p = math.floor(a / 2), math.floor(b / 2), p * 2 end
    r = res end return r end }
math.atan2 = math.atan2 or math.atan
geterrorhandler = function() return function(e) failures = failures + 1; print("  ERROR (handler): " .. tostring(e)) end end

local now = 1000
GetTime = function() return now end
time = os.time
date = os.date

---------------------------------------------------------------------------
-- widget stubs
---------------------------------------------------------------------------
local allFrames = {}
local Widget = {}
local function newWidget(kind, name, parent)
  local w = setmetatable({ _kind = kind, _name = name, _parent = parent, _scripts = {}, _shown = true,
    _w = 100, _h = 20, _text = nil, _events = {} }, Widget)
  if name then _G[name] = w end
  table.insert(allFrames, w)
  return w
end
local methods = {}
Widget.__index = function(t, k)
  if methods[k] then return methods[k] end
  if type(k) == "string" and k:match("^[A-Z]") then
    return function() return nil end -- any unknown method is a no-op
  end
end
function methods:SetScript(s, f) self._scripts[s] = f end
function methods:GetScript(s) return self._scripts[s] end
function methods:HookScript(s, f) local old = self._scripts[s]; self._scripts[s] = function(...) if old then old(...) end f(...) end end
function methods:RegisterEvent(e) self._events[e] = true end
function methods:Show() local was = self._shown; self._shown = true if not was and self._scripts.OnShow then self._scripts.OnShow(self) end end
function methods:Hide() local was = self._shown; self._shown = false if was and self._scripts.OnHide then self._scripts.OnHide(self) end end
function methods:IsShown() return self._shown end
function methods:IsVisible() return self._shown end
function methods:SetWidth(w) self._w = w end
function methods:SetHeight(h) self._h = h end
function methods:GetWidth() return self._w end
function methods:GetHeight()
  if self._kind == "FontString" and self._text then
    local lines = 1 for _ in tostring(self._text):gmatch("\n") do lines = lines + 1 end return lines * 14
  end
  return self._h
end
function methods:GetStringHeight() return self:GetHeight() end
function methods:SetText(t) self._text = t end
function methods:GetText() return self._text end
function methods:GetName() return self._name end
function methods:GetParent() return self._parent end
function methods:GetEffectiveScale() return 1 end
function methods:GetLeft() return 100 end
function methods:GetTop() return 500 end
function methods:GetCenter() return 200, 200 end
function methods:GetFrameLevel() return 1 end
function methods:GetPoint() return "CENTER", nil, "CENTER", 0, 0 end
function methods:GetChecked() return self._checked end
function methods:SetChecked(v) self._checked = v end
function methods:GetFontString() return self._fs end
function methods:SetTexture(t, ...) self._tex = t end
function methods:CreateTexture() return newWidget("Texture", nil, self) end
function methods:CreateFontString() local fs = newWidget("FontString", nil, self) return fs end
function methods:SetFont(f, size) self._font = f end
function methods:SetTexCoord(...)
  for i = 1, select("#", ...) do
    local v = select(i, ...)
    assert(type(v) == "number" and v == v, "SetTexCoord got non-number/NaN")
  end
end
function methods:SetPoint(...)
  for i = 1, select("#", ...) do
    local v = select(i, ...)
    if type(v) == "number" then assert(v == v and v ~= math.huge and v ~= -math.huge, "SetPoint got NaN/inf") end
  end
end
function methods:SetValue(v) self._value = v if self._scripts.OnValueChanged then self._scripts.OnValueChanged(self, v) end end
function methods:Click(button) if self._scripts.OnClick then self._scripts.OnClick(self, button or "LeftButton") end end

CreateFrame = function(kind, name, parent, template)
  local f = newWidget(kind, name, parent)
  if template == "UIPanelScrollFrameTemplate" and name then newWidget("Slider", name .. "ScrollBar", f) end
  if template == "InterfaceOptionsCheckButtonTemplate" and name then newWidget("FontString", name .. "Text", f) end
  if template == "OptionsSliderTemplate" and name then
    newWidget("FontString", name .. "Text", f); newWidget("FontString", name .. "Low", f); newWidget("FontString", name .. "High", f)
  end
  return f
end
CreateFont = function(name) return newWidget("Font", name) end
UIParent = newWidget("Frame", "UIParent")
Minimap = newWidget("Frame", "Minimap")
WorldMapFrame = newWidget("Frame", "WorldMapFrame"); WorldMapFrame._shown = false
DEFAULT_CHAT_FRAME = newWidget("Frame")
local chatLog = {}
DEFAULT_CHAT_FRAME.AddMessage = function(_, msg) chatLog[#chatLog + 1] = msg end
GameTooltip = newWidget("GameTooltip", "GameTooltip")
UISpecialFrames = {}
SlashCmdList = {}
StaticPopupDialogs = {}
StaticPopup_Show = function() return nil end
EasyMenu = function(menu) for _, e in ipairs(menu) do assert(e.text, "menu entry without text") end end
-- dropdown: initialize builds level 1, then every submenu (value) at level 2, and clicks each leaf
MENU_BUTTONS = {}
UIDropDownMenu_AddButton = function(info, level)
  assert(info.text, "dropdown button without text")
  table.insert(MENU_BUTTONS, { info = info, level = level })
end
UIDropDownMenu_Initialize = function(frame, init) frame.initialize = init end
ToggleDropDownMenu = function(level, value, frame)
  MENU_BUTTONS = {}
  frame.initialize(frame, 1)
  local top = MENU_BUTTONS
  MENU_LEAVES = 0
  for _, b in ipairs(top) do
    if b.info.hasArrow then
      MENU_BUTTONS = {}
      UIDROPDOWNMENU_MENU_VALUE = b.info.value
      frame.initialize(frame, 2)
      for _, c in ipairs(MENU_BUTTONS) do
        MENU_LEAVES = MENU_LEAVES + 1
        if c.info.func then c.info.func() end
      end
    end
  end
  MENU_TOP = #top
end
CloseDropDownMenus = function() end
InterfaceOptions_AddCategory = function() end
InterfaceOptionsFrame_OpenToCategory = function(p) p:Show() end
RAID_CLASS_COLORS = setmetatable({}, { __index = function() return { r = 1, g = 0.5, b = 0 } end })
LOCALIZED_CLASS_NAMES_MALE = setmetatable({}, { __index = function(_, k) return k end })
OKAY, CANCEL, CLOSE, MELEE = "Okay", "Cancel", "Close", "Melee"
COMBATLOG_OBJECT_TYPE_PLAYER = 0x400
COMBATLOG_OBJECT_AFFILIATION_MINE, COMBATLOG_OBJECT_AFFILIATION_PARTY, COMBATLOG_OBJECT_AFFILIATION_RAID = 1, 2, 4

---------------------------------------------------------------------------
-- game state stubs
---------------------------------------------------------------------------
local state = {
  raid = {}, inInstance = true, instType = "raid", mapFile = "IcecrownCitadel", level = 1,
  playerPos = { 0.4, 0.5 }, combat = false, target = nil, leader = true,
}
GetNumRaidMembers = function() return #state.raid end
GetNumPartyMembers = function() return state.party or 0 end
IsRaidLeader = function() return state.leader end
IsRaidOfficer = function() return false end
IsPartyLeader = function() return false end
UnitIsPartyLeader = function() return false end
GetRaidRosterInfo = function(i)
  local r = state.raid[i]
  if r then return r.name, r.rank, 1, 80, r.class, r.class, "ICC", true, r.dead end
end
local function unitInfo(unit)
  if unit == "player" then return { name = "Tester", class = "PALADIN" } end
  local i = tonumber(unit:match("^raid(%d+)$") or "")
  return i and state.raid[i]
end
UnitName = function(u) local r = unitInfo(u) return r and r.name end
UnitClass = function(u) local r = unitInfo(u) return r and r.class, r and r.class end
UnitIsUnit = function(a, b) return UnitName(a) == UnitName(b) end
UnitExists = function(u) if u == "target" then return state.target ~= nil end return unitInfo(u) ~= nil end
UnitGUID = function(u) if u == "target" then return state.target end end
UnitAffectingCombat = function(u) return state.combat end
UnitIsDeadOrGhost = function(u) local r = unitInfo(u) return r and r.dead end
UnitIsConnected = function() return true end
UnitBuff = function(u, i) if i == 1 then return "Blessing of Kings" end end
GetSpellInfo = function(id) if id == 20217 then return "Blessing of Kings" end return "Spell" .. id end
GetPlayerMapPosition = function(u)
  if u == "player" then return state.playerPos[1], state.playerPos[2] end
  return 0.45, 0.55
end
GetPlayerFacing = function() return state.facing or 1.2 end
GetMapInfo = function() return state.mapFile end
GetAddOnMetadata = function(addon, field)
  local toc = io.open("RaidCompass/RaidCompass.toc"):read("*a")
  return toc:match("## " .. field .. ":%s*([^\r\n]+)")
end
GetCurrentMapDungeonLevel = function() return state.level end
DungeonUsesTerrainMap = function() return false end
SetMapToCurrentZone = function() end
IsInInstance = function() return state.inInstance, state.instType end
GetRealZoneText = function() return state.zone or "Icecrown Citadel" end
GetCursorPosition = function() return 150, 450 end
MouseIsOver = function() return true end
IsMouseButtonDown = function() return false end
IsShiftKeyDown, IsControlKeyDown = function() return false end, function() return false end
local sent, addonSent = {}, {}
SendChatMessage = function(msg, ch) assert(#msg <= 255, "chat message too long: " .. #msg); sent[#sent + 1] = ch .. ": " .. msg end
SendAddonMessage = function(p, msg, ch) assert(#p <= 16); addonSent[#addonSent + 1] = msg end
DoReadyCheck = function() sent[#sent + 1] = "READYCHECK" end
SetRaidTarget = function() end

---------------------------------------------------------------------------
-- load the addon in TOC order
---------------------------------------------------------------------------
local toc = io.open(root .. "RaidCompass.toc"):read("*a")
for line in toc:gmatch("[^\r\n]+") do
  if line:match("%.lua$") then
    local path = root .. line:gsub("\\", "/")
    local chunk, err = loadfile(path)
    if not chunk then error(err) end
    chunk()
  end
end
local RC = RaidCompass
local eventFrame = RaidCompassEventFrame

local function fire(event, ...)
  eventFrame._scripts.OnEvent(eventFrame, event, ...)
end
-- run the scheduler/OnUpdate frames forward in time
local function advance(sec)
  local step = 0.1
  for _ = 1, math.floor(sec / step) do
    now = now + step
    for _, f in ipairs(allFrames) do
      if f._shown and f._scripts.OnUpdate then f._scripts.OnUpdate(f, step) end
    end
  end
end

print("== load")
fire("ADDON_LOADED", "RaidCompass")
fire("PLAYER_LOGIN")
check(#RC.instances == 80, "80 instances registered (" .. #RC.instances .. ")")
check(RC.npcIndex[36597] and RC.npcIndex[36597].key == "lichking", "Lich King indexed by NPC id")
check(RC:GetNPCID("0xF130003E9C0012AB") == 16028, "GUID parser -> Patchwerk 16028")
check(RC:GetNPCID("0x0000000000123456") == nil, "GUID parser ignores players")

print("== zone detection")
state.raid = {
  { name = "Tester", class = "PALADIN", rank = 2 }, { name = "Tank", class = "WARRIOR", rank = 1 },
  { name = "Healer", class = "PRIEST", rank = 0 }, { name = "Mage", class = "MAGE", rank = 0 },
}
fire("PLAYER_ENTERING_WORLD")
advance(1.5)
check(RC.currentInstance == "ICC", "detected ICC from map file")
check(RC.sel.inst == "ICC" and RC.sel.boss == "marrowgar", "auto-selected first ICC boss")
check(RC.mapFrame:IsShown(), "mini map opened on raid entry")

print("== guide UI (both languages, all tabs, all bosses)")
RC:ToggleGuide()
for _, lang in ipairs({ "pl", "en" }) do
  RaidCompassDB.lang = lang
  RC:Fire("LANG_CHANGED")
  for _, inst in ipairs(RC.instances) do
    RC:Select(inst.key, nil, "user")
    for _, boss in ipairs(inst.bosses) do
      RC:Select(inst.key, boss.key, "user")
      for _, tab in ipairs({ "tactics", "roles", "leader", "trivia", "stats" }) do
        RaidCompassDB.guide.tab = tab
        RC:UpdateGuide()
      end
      RaidCompassDB.map.tipMode = "keys"
      RC:UpdateMapTips()
    end
  end
end
check(RaidCompassGuide:IsShown(), "guide renders every boss/tab without errors")
RaidCompassDB.lang = "pl"
RC:Fire("LANG_CHANGED")
for _, b in ipairs(allFrames) do -- click every tool button once
  if b._kind == "Button" and b._scripts.OnClick and b._parent == RaidCompassGuide then
    b:Click("LeftButton"); b:Click("RightButton")
  end
end
advance(15)
check(true, "clicked all guide buttons")

print("== map")
RC:Select("ICC", "marrowgar", "user")
advance(1)
RC.mapFrame.map._scripts.OnMouseWheel(RC.mapFrame.map, 1)
advance(0.5)
RC.mapFrame.map._scripts.OnMouseUp(RC.mapFrame.map, "RightButton")
RC:AddPin(RC:CurrentMapKey(), 0.5, 0.5, 3, "Stack tutaj", "Tester")
advance(0.5)
check(#RaidCompassDB.pins["IcecrownCitadel:1"] == 1, "pin added")
RC:RemovePinNear("IcecrownCitadel:1", 0.505, 0.5)
check(#RaidCompassDB.pins["IcecrownCitadel:1"] == 0, "pin removed")
RaidCompassDB.map.width = 400; RC:LayoutMap(); advance(0.3)
for _, m in ipairs({ "tank", "heal", "dps", "lead", "keys" }) do RaidCompassDB.map.tipMode = m RC:UpdateMapTips() end
state.mapFile = nil; RC:RefreshMapTextures(true); advance(0.3)
state.mapFile = "IcecrownCitadel"; RC:RefreshMapTextures(true); advance(0.3)

print("== encounter: kill")
sent = {}
state.combat = true
local markGUID = "0xF13000" .. string.format("%04X", 36612) .. "000001"
fire("COMBAT_LOG_EVENT_UNFILTERED", 0, "SWING_DAMAGE", markGUID, "Lord Marrowgar", 0, "0x0000000000000002", "Tank", 0x514, 5000)
check(RC.encounter and RC.encounter.boss.key == "marrowgar", "encounter started from combat log")
advance(30)
fire("COMBAT_LOG_EVENT_UNFILTERED", 0, "SPELL_DAMAGE", markGUID, "Lord Marrowgar", 0, "0x0000000000000003", "Healer", 0x514, 69146, "Coldflame", 16, 9000)
fire("COMBAT_LOG_EVENT_UNFILTERED", 0, "UNIT_DIED", nil, nil, 0, "0x0000000000000003", "Healer", 0x514)
check(#RC.encounter.deaths == 1 and RC.encounter.deaths[1].spell == "Coldflame", "death recorded with cause")
advance(60)
fire("COMBAT_LOG_EVENT_UNFILTERED", 0, "UNIT_DIED", nil, nil, 0, markGUID, "Lord Marrowgar", 0xa48)
check(RC.encounter == nil, "encounter ended on boss death")
check(RC:IsKilled(RC:GetBoss("ICC", "marrowgar")), "Marrowgar marked killed")
check(RaidCompassDB.stats["ICC:marrowgar"].kills == 1, "kill counted")
check(RaidCompassDB.bossPos["IcecrownCitadel:1"]["ICC:marrowgar"] ~= nil, "boss position learned")
state.combat = false
advance(4)
check(RC.sel.boss == "deathwhisper", "auto-advanced to next boss")
RC:ReportDeaths(true)
advance(2)

print("== encounter: wipe and surrender boss")
state.combat = true
state.target = "0xF13000" .. string.format("%04X", 36855) .. "000002"
fire("PLAYER_TARGET_CHANGED")
check(RC.encounter and RC.encounter.boss.key == "deathwhisper", "encounter started from target")
advance(40)
for _, r in ipairs(state.raid) do r.dead = true end
state.combat = false
fire("PLAYER_REGEN_ENABLED")
advance(3)
check(RC.encounter == nil and RaidCompassDB.stats["ICC:deathwhisper"].wipes == 1, "wipe counted")
for _, r in ipairs(state.raid) do r.dead = false end
state.combat = true
state.target = "0xF13000" .. string.format("%04X", 36789) .. "000003" -- Valithria (kill = {})
fire("PLAYER_TARGET_CHANGED")
advance(60)
state.combat = false
fire("PLAYER_REGEN_ENABLED")
advance(3)
check(RC:IsKilled(RC:GetBoss("ICC", "valithria")), "surrender-type boss counted as kill when raid alive")

print("== tools")
sent = {}
RC:StartPull(5)
advance(6)
local pullMsgs = table.concat(sent, " / ")
check(pullMsgs:find("Pull za 5") and pullMsgs:find("PULL!"), "pull countdown sent: " .. pullMsgs)
sent = {}
RC:StartPull(10); advance(2); RC:StartPull(10); advance(12)
check(table.concat(sent, "/"):find("anulowany") and not table.concat(sent, "/"):find("PULL!"), "pull cancel works")
sent = {}
RC:BuffCheck(true)
advance(3)
check(table.concat(sent, "/"):find("Fortitude"), "buff check reports missing Fortitude")
check(not table.concat(sent, "/"):find("Kings %("), "Kings present -> not reported")
sent = {}
RC:Select("ICC", "lichking", "user")
RC:AnnounceBoss("keys"); RC:AnnounceBoss("rw"); RC:AnnounceBoss("trivia"); RC:AnnounceBoss("tank")
advance(5)
check(#sent >= 5, "boss announcement sent (" .. #sent .. " lines)")
check(sent[2] and sent[2]:find("^RAID_WARNING") == nil, "regular lines go to RAID")
RaidCompassDB.stripPL = true
sent = {}
RC:AnnounceBoss("keys"); advance(5)
check(not table.concat(sent):find("[\196\197]"), "stripPL removes Polish characters")
RaidCompassDB.stripPL = false
RC:ReadyCheck()

print("== sync")
addonSent = {}
RC:Select("ULD", "yogg", "user")
check(addonSent[#addonSent] == "SEL\tULD\tyogg", "leader selection broadcast")
fire("CHAT_MSG_ADDON", "RaidCompass", "SEL\tNAXX\tpatchwerk", "RAID", "Tank")
check(RC.sel.inst == "NAXX" and RC.sel.boss == "patchwerk", "follows selection from assistant")
fire("CHAT_MSG_ADDON", "RaidCompass", "SEL\tICC\tlichking", "RAID", "Mage")
check(RC.sel.boss == "patchwerk", "ignores selection from normal member")
fire("CHAT_MSG_ADDON", "RaidCompass", "PIN\tIcecrownCitadel:1\t0.3\t0.3\t2\tHeal stack", "RAID", "Tank")
check(#RaidCompassDB.pins["IcecrownCitadel:1"] == 1, "pin received from assistant")
RC:ShareMap()

print("== slash commands")
for _, cmd in ipairs({ "", "", "map", "map", "lang en", "lang pl", "next", "prev", "announce", "buffs", "deaths",
  "reset", "options", "resetpos", "help", "pull 5" }) do
  SlashCmdList.RAIDCOMPASS(cmd)
end
advance(10)
check(true, "all slash commands ran")

print("== instance menu and long boss lists")
RC:ToggleGuide() RC:ToggleGuide()
if not RaidCompassGuide:IsShown() then RC:ToggleGuide() end
local instButton
for _, b in ipairs(allFrames) do
  if b._kind == "Button" and b._parent == RaidCompassGuide and b._text and b._text:find("ChatFrameExpandArrow", 1, true) then instButton = b end
end
check(instButton ~= nil, "instance selector found")
instButton:Click()
check(MENU_TOP == 6, "menu has 6 categories (" .. tostring(MENU_TOP) .. ")")
check(MENU_LEAVES == #RC.instances, "every instance reachable from the menu (" .. tostring(MENU_LEAVES) .. ")")
local biggest
for _, inst in ipairs(RC.instances) do
  if not biggest or #inst.bosses > #biggest.bosses then biggest = inst end
end
RC:Select(biggest.key, biggest.bosses[#biggest.bosses].key, "user")
check(true, "selected last boss of the longest list: " .. biggest.key .. " (" .. #biggest.bosses .. ")")

print("== 5-man dungeons")
state.raid = {}
state.instType = "party"
state.mapFile = nil
state.zone = "Scarlet Monastery"
RC:Select("SMCATH", nil, "user")
fire("PLAYER_ENTERING_WORLD")
advance(1.5)
check(RC.currentInstance == "SMCATH", "shared zone keeps the chosen SM wing")
state.zone = "Utgarde Keep"
fire("ZONE_CHANGED_NEW_AREA")
advance(1.5)
check(RC.currentInstance == "UK" and RC.sel.inst == "UK", "detected Utgarde Keep by zone")
local uk = RC.instByKey.UK
RC:SetKilled(uk.bosses[1], true)
RaidCompassCharDB.killed.UK[uk.bosses[1].key] = time() - 7200
state.zone = "Dalaran"; state.inInstance = false
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
state.zone = "Utgarde Keep"; state.inInstance = true
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
check(not RC:IsKilled(uk.bosses[1]), "stale dungeon kill marks cleared on a new run")
RC:SetKilled(uk.bosses[1], true)
state.zone = "Dalaran"; state.inInstance = false
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
state.zone = "Utgarde Keep"; state.inInstance = true
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
check(RC:IsKilled(uk.bosses[1]), "fresh dungeon kill marks kept after re-entering")
RaidCompassDB.guide.tab = "roles"
RC:UpdateGuide()
RC:AnnounceBoss("tank")
check(true, "roles tab and role announce work without role notes")

print("== instance without its own map: schematic or slim note")
state.zone = "Zul'Farrak"; state.mapFile = "Kalimdor"; state.level = 0
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
check(RC.currentInstance == "ZF", "detected Zul'Farrak by zone")
RC:ShowMap(true) advance(1)
check(RC.mapFrame.mapKey == "layout:ZF", "Zul'Farrak shows its schematic (" .. tostring(RC.mapFrame.mapKey) .. ")")
check(RC.mapFrame.map:GetHeight() > 100, "schematic uses the full map area")
local shownLabels = 0
for _, f in ipairs(allFrames) do
  if f._kind == "FontString" and f._shown and type(f._text) == "string" and f._text:find("Antu'sul", 1, true) then shownLabels = shownLabels + 1 end
end
check(shownLabels > 0, "boss names drawn on the schematic")
check(RC:CurrentMapKey() == "layout:ZF", "pins and sharing use the schematic key")
RC:AddPin(RC:CurrentMapKey(), 0.5, 0.5, 2, "tu", "Tester")
check(#RaidCompassDB.pins["layout:ZF"] == 1, "pin on the schematic")
RC:Select("SFK", nil, "user") advance(0.5)
check(RC.mapFrame.mapKey == "layout:ZF", "inside ZF the map stays on ZF even if another instance is picked")
RC:Select("ZF", nil, "user") advance(0.5)
for _, inst in ipairs(RC.instances) do
  if RC.layouts[inst.key] then
    RC:Select(inst.key, nil, "user")
    RC.mapFrame.map._scripts.OnMouseWheel(RC.mapFrame.map, 1)
    RC.mapFrame.map._scripts.OnMouseWheel(RC.mapFrame.map, -1)
  end
end
check(true, "every schematic renders, also zoomed")
state.zone = "Utgarde Keep"; state.mapFile = "Northrend"; state.level = 0
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
check(RC.mapFrame.mapKey == nil, "no map and no schematic -> slim note")
check(RC.mapFrame.map:GetHeight() == 60, "map area collapses to a slim note")
state.zone = "Utgarde Keep"; state.mapFile = "UtgardeKeep"; state.level = 1
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
check(RC.mapFrame.mapKey == "UtgardeKeep:1", "instance with a map draws it again")
check(RC.mapFrame.map:GetHeight() > 100, "map area restored to full size")

print("== teleport from a city into an old instance")
state.inInstance = false; state.zone = "Dalaran"; state.mapFile = "Dalaran"; state.level = 1; state.playerPos = { 0.5, 0.5 }
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
check(RC.mapFrame.mapKey == "Dalaran:1", "city map outside")
-- teleported: zone is the instance, but the client still reports the city map and no position
state.inInstance = true; state.instType = "party"; state.zone = "Zul'Farrak"; state.playerPos = { 0, 0 }
state.facing = RC.layouts.ZF.facing
fire("PLAYER_ENTERING_WORLD") advance(1.5)
check(RC.mapFrame.mapKey == "layout:ZF", "stale city map ignored, schematic shown (" .. tostring(RC.mapFrame.mapKey) .. ")")
check(RC:CurrentMapKey() == "layout:ZF", "pins use the schematic, not the city")
state.facing = RC.layouts.ZF.facing + 0.8
RC:UpdateMapPositions()
check(math.abs(RC.mapFrame.debug.view.rot - 0.8) < 1e-9, "schematic rotates after a teleport")
-- a real instance map with a floor that gives no position is still kept
state.zone = "Icecrown Citadel"; state.instType = "raid"; state.mapFile = "IcecrownCitadel"; state.level = 2
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
check(RC.mapFrame.mapKey == "IcecrownCitadel:2", "own instance map kept without a position")
state.playerPos = { 0.4, 0.5 }; state.level = 1

print("== rotating map (schematics only)")
local dbg = RC.mapFrame.debug
local function shownCount(list) local n = 0 for _, t in ipairs(list) do if t._shown then n = n + 1 end end return n end
state.inInstance = false; state.zone = "Dalaran"
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
state.inInstance = true; state.instType = "party"; state.zone = "Zul'Farrak"; state.mapFile = "Kalimdor"; state.level = 0
local zero = RC.layouts.ZF.facing -- direction a player faces when entering
state.facing = zero
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
check(RC.mapFrame.mapKey == "layout:ZF", "Zul'Farrak schematic shown")
check(math.abs((RaidCompassCharDB.entry.facing or -1) - zero) < 1e-9, "entering an instance stores the facing as zero")
check(RaidCompassCharDB.entry.name == "Zul'Farrak", "zero is tied to the instance")
RC:UpdateMapPositions()
check(math.abs(dbg.view.rot) < 1e-9, "no rotation right after entering")
check(RC.mapFrame.map:GetHeight() == RC.mapFrame.map:GetWidth(), "rotating schematic uses a square window")
state.facing = zero + math.pi / 2
RC:UpdateMapPositions()
check(math.abs(dbg.view.rot - math.pi / 2) < 1e-9, "turning 90 degrees rotates the schematic 90 degrees")
local w = RC.mapFrame.map:GetWidth()
local lx, ly = dbg.rawPixel(0.3, 0.5)
check(math.abs(lx - w / 2) < 0.01 and ly < w / 2, "schematic turns the right way (left -> up)")
local mx, my, fx, fy = dbg.cursorToMap()
local bx, by = dbg.rawPixel(mx, my)
check(math.abs(bx - fx) < 1e-6 and math.abs(by - fy) < 1e-6, "clicks on a rotated schematic hit the right spot")
for _, z in ipairs({ 1, 1, 1, -1, -1, -1 }) do
  RC.mapFrame.map._scripts.OnMouseWheel(RC.mapFrame.map, z)
  state.facing = state.facing + 0.37
  RC:UpdateMapPositions()
end
check(true, "rotated schematic survives zoom and turning")
RC.lastInstanceName = nil
state.facing = 2.5
fire("PLAYER_ENTERING_WORLD") advance(1.5)
check(math.abs(RaidCompassCharDB.entry.facing - zero) < 1e-9, "reload in the same instance keeps the zero")
state.inInstance = false; state.zone = "Tanaris"
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
state.inInstance = true; state.zone = "Zul'Farrak"; state.facing = 3
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
check(math.abs(RaidCompassCharDB.entry.facing - 3) < 1e-9, "re-entering sets a new zero")
RC:UpdateMapPositions()
check(math.abs(dbg.view.rot - (3 - zero)) < 1e-9, "schematic uses the real direction of the entrance, not a late zero")
check(shownCount(dbg.floor) > 50 and shownCount(dbg.path) > 20, "corridors and the way are drawn")
local function brightDots() local n = 0 for _, d in ipairs(dbg.path) do if d._shown and d:GetWidth() == 5 then n = n + 1 end end return n end
RC:Select("ZF", nil, "user") RC:UpdateMapPositions()
check(brightDots() == 0, "no leg is highlighted without a boss")
RC:Select("ZF", "ukorz", "user") RC:UpdateMapPositions()
check(brightDots() > 3, "the way to the selected boss is highlighted")
state.facing = 4
SlashCmdList["RAIDCOMPASS"]("north")
check(math.abs(RaidCompassCharDB.entry.facing - 4) < 1e-9, "/rc north takes the current facing as zero")
RC:UpdateMapPositions()
check(math.abs(dbg.view.rot) < 1e-9, "a zero set by hand wins")
-- real in-game maps never rotate
state.zone = "Utgarde Keep"; state.mapFile = "UtgardeKeep"; state.level = 1
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
state.facing = 5.5
RC:UpdateMapPositions()
check(RC.mapFrame.mapKey == "UtgardeKeep:1", "real map shown")
check(dbg.view.rot == 0 and shownCount(dbg.tiles) > 0, "real maps do not rotate")
check(RC.mapFrame.map:GetHeight() < RC.mapFrame.map:GetWidth(), "real map keeps its normal shape")
-- switching rotation off: schematic stays upright
RaidCompassDB.map.rotate = false
state.zone = "Zul'Farrak"; state.mapFile = "Kalimdor"; state.level = 0
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
RC:UpdateMapPositions()
check(dbg.view.rot == 0 and RC.mapFrame.map:GetHeight() < RC.mapFrame.map:GetWidth(), "rotation off: upright schematic")
RaidCompassDB.map.rotate = true
print("== review regressions")
-- world map window open: the mini map must not follow the browsed zone
state.inInstance = true; state.instType = "party"; state.zone = "Zul'Farrak"; state.mapFile = "Kalimdor"; state.level = 0; state.playerPos = { 0, 0 }
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
check(RC.mapFrame.mapKey == "layout:ZF", "in ZF before opening the world map")
WorldMapFrame._shown = true
state.mapFile = "Barrens"; state.playerPos = { 0.3, 0.3 }
RC:RefreshMapTextures() RC:UpdateMapPositions() advance(6)
check(RC.mapFrame.mapKey == "layout:ZF", "browsing the world map does not replace the mini map")
WorldMapFrame._shown = false
state.mapFile = "Kalimdor"; state.playerPos = { 0, 0 }
RC:RefreshMapTextures()
check(RC.mapFrame.mapKey == "layout:ZF", "still ZF after closing the world map")
-- stale map of another known instance (teleport out of ICC into an old instance)
state.mapFile = "IcecrownCitadel"; state.level = 1
RC:RefreshMapTextures()
check(RC.mapFrame.mapKey == "layout:ZF", "stale map of another instance ignored")
-- Scarlet Monastery: another wing of the same zone may be shown, and it rotates
state.inInstance = false; state.zone = "Tirisfal Glades"; state.mapFile = "Tirisfal"
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
state.inInstance = true; state.zone = "Scarlet Monastery"; state.mapFile = "Tirisfal"; state.facing = 0
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
local smKey = RC.mapFrame.mapKey
check(smKey and smKey:find("^layout:SM"), "Scarlet Monastery schematic (" .. tostring(smKey) .. ")")
local other = (smKey == "layout:SMLIB") and "SMARM" or "SMLIB"
RC:Select(other, nil, "user") advance(0.5)
check(RC.mapFrame.mapKey == "layout:" .. other, "another SM wing can be shown from the guide")
state.facing = RC.layouts[other].facing + 0.5
RC:UpdateMapPositions()
check(math.abs(RC.mapFrame.debug.view.rot - 0.5) < 1e-9, "SM wing rotates around its own entrance direction")
-- outside instances a schematic picked in the guide never rotates
state.inInstance = false; state.zone = "Tanaris"; state.mapFile = "Kalimdor"
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
RC:Select("ZF", nil, "user") advance(0.5)
state.facing = 3
RC:UpdateMapPositions()
check(RC.mapFrame.mapKey == "layout:ZF" and RC.mapFrame.debug.view.rot == 0, "schematic outside an instance stays upright")
state.playerPos = { 0.4, 0.5 }

print("== way to a boss")
RaidCompassDB.lang = "pl"
for _, inst in ipairs(RC.instances) do
  for _, b in ipairs(inst.bosses) do
    local way = RC:BossRoute(b)
    if not way or #way == 0 then check(false, "way to " .. inst.key .. "/" .. b.key) end
  end
end
check(RC:FindRouteStep(RC.instByKey.DMW, RC.instByKey.DMW.bossByKey.immolthar) == 6, "a fixed step wins over the first mention")
RC:Select("ZF", RC.instByKey.ZF.bosses[1].key, "user") advance(0.5)
RC:UpdateMapTips()
local wayShown = (RC.mapFrame.tipsText:GetText() or ""):find(RC:BossRoute(RC:SelectedBoss())[1], 1, true)
check(wayShown, "the way to the selected boss is under the map")

print("== Dalaran map left under a schematic")
state.inInstance = false; state.zone = "Dalaran"; state.mapFile = "Dalaran"; state.level = 1; state.playerPos = { 0.5, 0.5 }
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
RC:RefreshMapTextures(true) RC:UpdateMapPositions()
local function tilesShown()
  local n = 0
  for _, tile in ipairs(RC.mapFrame.debug.tiles) do if tile:IsShown() then n = n + 1 end end
  return n
end
check(tilesShown() > 0, "Dalaran map is drawn in Dalaran")
state.inInstance = true; state.instType = "party"; state.zone = "Hellfire Ramparts"; state.level = 0; state.playerPos = { 0, 0 }
fire("PLAYER_ENTERING_WORLD") fire("ZONE_CHANGED_NEW_AREA") advance(3)
RC:UpdateMapPositions()
check(RC.mapFrame.mapKey == "layout:RAMPS", "schematic of Hellfire Ramparts")
check(tilesShown() == 0, "no city map under the schematic")
check(RC.mapFrame.map:GetHeight() == RC.mapFrame.map:GetWidth(), "square window while rotating")
local entryName = RaidCompassCharDB.entry.name
RaidCompassCharDB.entry.name = nil RC:LayoutMap() -- laid out before the entrance was saved
RaidCompassCharDB.entry.name = entryName RC:UpdateMapPositions()
check(RC.mapFrame.map:GetHeight() == RC.mapFrame.map:GetWidth(), "window turns square once the entrance is known")
RaidCompassDB.map.tipMode = "heal"
RC:Select("RAMPS", RC.instByKey.RAMPS.bosses[1].key, "user") RC:UpdateMapTips()
check(RC.mapFrame.tipsText:GetText():find(RC:BossRoute(RC:SelectedBoss())[1], 1, true), "the way is shown in the role modes too")
RaidCompassDB.map.tipMode = "keys"

print("== route on /p")
state.raid = {}; state.party = 4
state.inInstance = true; state.instType = "party"; state.zone = "Zul'Farrak"; state.mapFile = "Kalimdor"; state.level = 0; state.playerPos = { 0, 0 }
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
local function routeSent(click)
  advance(6) sent = {} click() advance(6)
  return sent
end
RaidCompassDB.channel = "SAY" -- the channel option must not matter
local buttons = RC.mapFrame.routeButtons
local r = routeSent(function() buttons.pl:Click() end)
check(#r == #RC.routes.ZF.pl + 1 and r[1]:find("Droga: Zul'Farrak", 1, true) ~= nil, "map button sends the Polish route")
local allParty = true
for _, m in ipairs(r) do if not m:find("^PARTY: ") then allParty = false end end
check(allParty, "every line goes to /p")
check(#routeSent(function() buttons.pl:Click() end) == #r, "can be repeated after the cooldown")
sent = {} buttons.pl:Click() buttons.pl:Click() advance(5)
check(#sent == 0, "clicks during the cooldown send nothing")
r = routeSent(function() RaidCompassDB.lang = "pl" buttons.en:Click() end)
check(r[1]:find("Route: Zul'Farrak", 1, true) and r[2]:find(RC.routes.ZF.en[1], 1, true), "English button is English in a Polish client")
RC:Select("SFK", nil, "user")
check(RC:RouteInstance().key == "ZF", "inside an instance the route is for that instance")
state.party = 0
check(#routeSent(function() SlashCmdList["RAIDCOMPASS"]("route pl") end) == 0, "without a party nothing is sent to chat")
state.party = 4
state.inInstance = false; state.zone = "Tanaris"
fire("ZONE_CHANGED_NEW_AREA") advance(1.5)
for _, inst in ipairs(RC.instances) do
  RC:Select(inst.key, nil, "user")
  for _, l in ipairs({ "pl", "en" }) do
    r = routeSent(function() RC:SendRoute(l) end)
    if #r ~= #RC.routes[inst.key][l] + 1 then check(false, "route " .. inst.key .. " " .. l .. " sent as " .. #r .. " lines") end
  end
end
check(true, "routes of all instances sent, one chat line per step")
RaidCompassDB.channel = "AUTO"; state.party = 0

check(RC.version == "1.6.0", "version read from the TOC (" .. tostring(RC.version) .. ")")

print(string.format("\n%s (%d failures)", failures == 0 and "ALL TESTS PASSED" or "TESTS FAILED", failures))
os.exit(failures == 0 and 0 or 1)
