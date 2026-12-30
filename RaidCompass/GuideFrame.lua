-- RaidCompass: guide window (boss list, tactics / roles / leader / trivia / stats tabs, raid tools)
local RC = RaidCompass
local L = RC.L

local W, H = 640, 470
local LIST_W = 180
local GOLD = "|cffffd100"
local GREY = "|cff9d9d9d"
local BULLET = "\226\128\162 "

local G = CreateFrame("Frame", "RaidCompassGuide", UIParent)
RC.guideFrame = G
G:Hide()
G:SetWidth(W)
G:SetHeight(H)
G:SetPoint("CENTER")
G:SetFrameStrata("HIGH")
G:SetToplevel(true)
G:SetClampedToScreen(true)
G:SetMovable(true)
G:EnableMouse(true)
G:RegisterForDrag("LeftButton")
G:SetScript("OnDragStart", G.StartMoving)
G:SetScript("OnDragStop", G.StopMovingOrSizing)
G:SetBackdrop({
  bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
  edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
  tile = true, tileSize = 32, edgeSize = 32,
  insets = { left = 11, right = 12, top = 12, bottom = 11 },
})
tinsert(UISpecialFrames, "RaidCompassGuide")

local titleText = G:CreateFontString(nil, "OVERLAY")
titleText:SetFontObject(RC.fonts.title)
titleText:SetPoint("TOPLEFT", G, "TOPLEFT", 20, -18)
titleText:SetText("|cff33ccffRaid|r|cffffd100Compass|r |cff9d9d9dv" .. RC.version .. "|r")

local close = CreateFrame("Button", nil, G, "UIPanelCloseButton")
close:SetPoint("TOPRIGHT", G, "TOPRIGHT", -6, -6)

local langBtn = RC:CreateButton(G, "PL", 40, 20)
langBtn:SetPoint("RIGHT", close, "LEFT", -2, 0)
langBtn:SetScript("OnClick", function()
  RaidCompassDB.lang = (RC:Lang() == "pl") and "en" or "pl"
  RC:Fire("LANG_CHANGED")
end)
RC:SetTooltip(langBtn, "Language / Jezyk", "PL / EN")

local optBtn = RC:CreateButton(G, "", 70, 20)
optBtn:SetPoint("RIGHT", langBtn, "LEFT", -4, 0)
optBtn:SetScript("OnClick", function() RC:OpenOptions() end)

local mapBtn = RC:CreateButton(G, "", 70, 20)
mapBtn:SetPoint("RIGHT", optBtn, "LEFT", -4, 0)
mapBtn:SetScript("OnClick", function() RC:ToggleMap() end)

---------------------------------------------------------------------------
-- instance selector
---------------------------------------------------------------------------
local instBtn = RC:CreateButton(G, "", LIST_W, 22)
instBtn:SetPoint("TOPLEFT", G, "TOPLEFT", 16, -42)
local instMenu = CreateFrame("Frame", "RaidCompassInstanceMenu", UIParent, "UIDropDownMenuTemplate")

-- categories in leveling order; instances without a category count as Wrath raids
RC.CATEGORIES = { "classic_d", "classic_r", "tbc_d", "tbc_r", "wotlk_d", "wotlk_r" }
function RC:InstanceCategory(inst) return inst.cat or "wotlk_r" end

local function instanceLabel(inst)
  local label = RC:Safe(RC:T(inst).name)
  if inst.level then label = label .. " " .. GREY .. "(" .. inst.level .. ")|r" end
  if inst.key == RC.currentInstance then label = label .. " |cff40ff40*|r" end
  return label
end

local function initInstMenu(frame, level)
  level = level or 1
  if level == 1 then
    local selCat = RC:SelectedInstance() and RC:InstanceCategory(RC:SelectedInstance())
    local curInst = RC.currentInstance and RC.instByKey[RC.currentInstance]
    local curCat = curInst and RC:InstanceCategory(curInst)
    for _, cat in ipairs(RC.CATEGORIES) do
      local n = 0
      for _, inst in ipairs(RC.instances) do
        if RC:InstanceCategory(inst) == cat then n = n + 1 end
      end
      if n > 0 then
        local text = RC:Safe(L["CAT_" .. cat])
        if cat == selCat then text = GOLD .. text .. "|r" end
        if cat == curCat then text = text .. " |cff40ff40*|r" end
        UIDropDownMenu_AddButton({ text = text, value = cat, hasArrow = true, notCheckable = true }, level)
      end
    end
  elseif level == 2 then
    local cat = UIDROPDOWNMENU_MENU_VALUE
    for _, inst in ipairs(RC.instances) do
      if RC:InstanceCategory(inst) == cat then
        local key = inst.key
        UIDropDownMenu_AddButton({
          text = instanceLabel(inst),
          checked = (key == RC.sel.inst),
          func = function()
            local i = RC.instByKey[key]
            local b = RC:FirstAliveBoss(i)
            RC:Select(key, b and b.key, "user")
            CloseDropDownMenus()
          end,
        }, level)
      end
    end
  end
end

instBtn:SetScript("OnClick", function(self)
  UIDropDownMenu_Initialize(instMenu, initInstMenu, "MENU")
  ToggleDropDownMenu(1, nil, instMenu, self, 0, 0)
end)

---------------------------------------------------------------------------
-- boss list
---------------------------------------------------------------------------
local listFrame = CreateFrame("Frame", nil, G)
listFrame:SetPoint("TOPLEFT", instBtn, "BOTTOMLEFT", 0, -4)
listFrame:SetWidth(LIST_W)
listFrame:SetHeight(320) -- must match LIST_H below
listFrame:SetBackdrop(RC.BACKDROP)
listFrame:SetBackdropColor(0, 0, 0, 0.5)
listFrame:SetBackdropBorderColor(0.4, 0.4, 0.4, 1)

local rows = {}
local ROW_H = 18
local LIST_H = 320
local VISIBLE = math.floor((LIST_H - 10) / ROW_H)
local listOffset = 0
local scrollList

local function getRow(i)
  local r = rows[i]
  if r then return r end
  r = CreateFrame("Button", nil, listFrame)
  r:SetHeight(ROW_H)
  r:SetPoint("TOPLEFT", listFrame, "TOPLEFT", 5, -5 - (i - 1) * ROW_H)
  r:SetPoint("RIGHT", listFrame, "RIGHT", -16, 0)
  r:EnableMouseWheel(true)
  r:SetScript("OnMouseWheel", function(_, delta) scrollList(-delta) end)
  r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
  r.sel = r:CreateTexture(nil, "BACKGROUND")
  r.sel:SetAllPoints()
  r.sel:SetTexture(1, 0.82, 0, 0.22)
  local hl = r:CreateTexture(nil, "HIGHLIGHT")
  hl:SetAllPoints()
  hl:SetTexture(1, 1, 1, 0.1)
  r.check = r:CreateTexture(nil, "OVERLAY")
  r.check:SetTexture("Interface\\RaidFrame\\ReadyCheck-Ready")
  r.check:SetWidth(14)
  r.check:SetHeight(14)
  r.check:SetPoint("RIGHT", r, "RIGHT", -2, 0)
  r.text = r:CreateFontString(nil, "OVERLAY")
  r.text:SetFontObject(RC.fonts.small)
  r.text:SetPoint("LEFT", r, "LEFT", 3, 0)
  r.text:SetPoint("RIGHT", r.check, "LEFT", -2, 0)
  r.text:SetJustifyH("LEFT")
  r:SetScript("OnClick", function(self, button)
    local inst = RC:SelectedInstance()
    if not inst then return end
    if not self.boss then
      RC:Select(inst.key, nil, "user")
    elseif button == "RightButton" then
      RC:SetKilled(self.boss, not RC:IsKilled(self.boss))
    else
      RC:Select(inst.key, self.boss.key, "user")
    end
  end)
  RC:SetTooltip(r, function(self) return self.boss and RC:T(self.boss).name or L.OVERVIEW end,
    function(self) return self.boss and L.ROW_TIP or nil end)
  rows[i] = r
  return r
end

-- entries: 0 = overview, 1..n = bosses; rows show entries listOffset .. listOffset+VISIBLE-1
local upBtn = CreateFrame("Button", nil, listFrame)
upBtn:SetWidth(16) upBtn:SetHeight(16)
upBtn:SetPoint("TOPRIGHT", listFrame, "TOPRIGHT", -2, -3)
upBtn:SetNormalTexture("Interface\\Buttons\\UI-ScrollBar-ScrollUpButton-Up")
upBtn:SetPushedTexture("Interface\\Buttons\\UI-ScrollBar-ScrollUpButton-Down")
upBtn:SetHighlightTexture("Interface\\Buttons\\UI-ScrollBar-ScrollUpButton-Highlight", "ADD")
upBtn:SetScript("OnClick", function() scrollList(-3) end)
local downBtn = CreateFrame("Button", nil, listFrame)
downBtn:SetWidth(16) downBtn:SetHeight(16)
downBtn:SetPoint("BOTTOMRIGHT", listFrame, "BOTTOMRIGHT", -2, 3)
downBtn:SetNormalTexture("Interface\\Buttons\\UI-ScrollBar-ScrollDownButton-Up")
downBtn:SetPushedTexture("Interface\\Buttons\\UI-ScrollBar-ScrollDownButton-Down")
downBtn:SetHighlightTexture("Interface\\Buttons\\UI-ScrollBar-ScrollDownButton-Highlight", "ADD")
downBtn:SetScript("OnClick", function() scrollList(3) end)
listFrame:EnableMouseWheel(true)
listFrame:SetScript("OnMouseWheel", function(_, delta) scrollList(-delta) end)

local function maxOffset(inst)
  return math.max(0, #inst.bosses + 1 - VISIBLE)
end

scrollList = function(delta)
  local inst = RC:SelectedInstance()
  if not inst then return end
  listOffset = math.max(0, math.min(maxOffset(inst), listOffset + delta))
  RC:UpdateGuideList(true)
end

local lastListInst
function RC:UpdateGuideList(keepScroll)
  local inst = self:SelectedInstance()
  if not inst then return end
  instBtn:SetText(self:Fix(self:T(inst).name) .. " |TInterface\\ChatFrame\\ChatFrameExpandArrow:12|t")
  local sel = self.sel.boss
  local selIndex = 0
  for i, boss in ipairs(inst.bosses) do
    if boss.key == sel then selIndex = i end
  end
  if inst.key ~= lastListInst then listOffset = 0 lastListInst = inst.key end
  if not keepScroll then -- keep the selected entry visible
    if selIndex < listOffset then listOffset = selIndex
    elseif selIndex > listOffset + VISIBLE - 1 then listOffset = selIndex - VISIBLE + 1 end
  end
  listOffset = math.max(0, math.min(maxOffset(inst), listOffset))

  for row = 1, VISIBLE do
    local entry = listOffset + row - 1
    local r = getRow(row)
    if entry == 0 then
      r.boss = nil
      r.text:SetText(GOLD .. self:Fix(L.OVERVIEW) .. "|r")
      r.check:Hide()
      if sel then r.sel:Hide() else r.sel:Show() end
      r:Show()
    elseif inst.bosses[entry] then
      local boss = inst.bosses[entry]
      r.boss = boss
      local killed = self:IsKilled(boss)
      r.text:SetText((killed and GREY or "|cffffffff") .. entry .. ". " .. self:Fix(self:T(boss).name) .. "|r")
      if killed then r.check:Show() else r.check:Hide() end
      if boss.key == sel then r.sel:Show() else r.sel:Hide() end
      r:Show()
    else
      r:Hide()
    end
  end
  if listOffset > 0 then upBtn:Show() else upBtn:Hide() end
  if listOffset < maxOffset(inst) then downBtn:Show() else downBtn:Hide() end
end

---------------------------------------------------------------------------
-- tabs
---------------------------------------------------------------------------
local TABS = { "tactics", "roles", "leader", "trivia", "stats" }
local tabButtons = {}
local contentLeft = 16 + LIST_W + 12

for i, key in ipairs(TABS) do
  local b = RC:CreateButton(G, key, 82, 22)
  b:SetPoint("TOPLEFT", G, "TOPLEFT", contentLeft + (i - 1) * 86, -42)
  b:SetScript("OnClick", function()
    RaidCompassDB.guide.tab = key
    RC:UpdateGuide()
  end)
  b.key = key
  tabButtons[i] = b
end

---------------------------------------------------------------------------
-- content (scrolling text)
---------------------------------------------------------------------------
local scroll = CreateFrame("ScrollFrame", "RaidCompassGuideScroll", G, "UIPanelScrollFrameTemplate")
scroll:SetPoint("TOPLEFT", G, "TOPLEFT", contentLeft, -72)
scroll:SetPoint("BOTTOMRIGHT", G, "BOTTOMRIGHT", -38, 82)
local contentBg = CreateFrame("Frame", nil, G)
contentBg:SetPoint("TOPLEFT", scroll, "TOPLEFT", -6, 6)
contentBg:SetPoint("BOTTOMRIGHT", scroll, "BOTTOMRIGHT", 28, -6)
contentBg:SetBackdrop(RC.BACKDROP)
contentBg:SetBackdropColor(0, 0, 0, 0.5)
contentBg:SetBackdropBorderColor(0.4, 0.4, 0.4, 1)
contentBg:SetFrameLevel(scroll:GetFrameLevel() - 1)

local child = CreateFrame("Frame", nil, scroll)
child:SetWidth(W - contentLeft - 50)
child:SetHeight(100)
scroll:SetScrollChild(child)

local body = child:CreateFontString(nil, "OVERLAY")
body:SetFontObject(RC.fonts.normal)
body:SetPoint("TOPLEFT", child, "TOPLEFT", 4, -4)
body:SetWidth(W - contentLeft - 58)
body:SetJustifyH("LEFT")
body:SetJustifyV("TOP")
body:SetSpacing(2)

local function heading(t, text)
  if #t > 0 then t[#t + 1] = " " end
  t[#t + 1] = GOLD .. text .. "|r"
end

local function paragraph(t, text)
  if text and text ~= "" then t[#t + 1] = text end
end

local function bullets(t, list)
  for _, s in ipairs(list or {}) do t[#t + 1] = BULLET .. s end
end

local function statsLine(boss)
  local s = RaidCompassDB.stats[RC:BossId(boss)]
  if not s then return GREY .. L.NO_STATS .. "|r" end
  return string.format(L.STATS_FMT, s.kills or 0, s.wipes or 0, RC:FormatTime(s.best), RC:FormatTime(s.last))
end

local function compositionText()
  if not RC:InGroup() then return GREY .. L.NOT_IN_GROUP .. "|r" end
  local comp = RC:GetComposition()
  local parts = {}
  for cls, n in pairs(comp.classes) do
    local r, g, b = RC:ClassColor(cls)
    local name = (LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[cls]) or cls
    parts[#parts + 1] = string.format("|cff%02x%02x%02x%s|r %d", r * 255, g * 255, b * 255, name, n)
  end
  table.sort(parts)
  return string.format(L.COMP_FMT, comp.total, comp.dead, comp.offline) .. "\n" .. table.concat(parts, ", ")
end

local function buildContent(tab)
  local inst = RC:SelectedInstance()
  if not inst then return "" end
  local it = RC:T(inst)
  local boss = RC:SelectedBoss()
  local t = {}

  if not boss then -- instance overview (same for every tab)
    t[#t + 1] = "|cffffffff" .. it.name .. "|r" ..
      (inst.level and ("  " .. GREY .. string.format(L.LEVEL_FMT, inst.level) .. "|r") or "")
    paragraph(t, it.info)
    local route = RC.routes[inst.key]
    if route then
      heading(t, L.ROUTE)
      for i, s in ipairs(route[RC:Lang()] or route.en) do t[#t + 1] = GOLD .. i .. ".|r " .. s end
    end
    heading(t, L.LEADER_TIPS)
    bullets(t, it.tips)
    heading(t, L.TRIVIA)
    bullets(t, it.trivia)
    heading(t, L.BOSSES)
    for i, b in ipairs(inst.bosses) do
      local mark = RC:IsKilled(b) and (" " .. GREY .. "(" .. L.KILLED .. ")|r") or ""
      t[#t + 1] = i .. ". " .. RC:T(b).name .. mark .. "  " .. GREY .. statsLine(b) .. "|r"
    end
    return table.concat(t, "\n")
  end

  local bt = RC:T(boss)
  t[#t + 1] = "|cffffffff" .. bt.name .. "|r  " .. GREY .. it.name .. "|r"

  if tab == "tactics" then
    local way = RC:BossRoute(boss)
    if way then
      heading(t, L.ROUTE_BOSS)
      bullets(t, way)
    end
    heading(t, L.KEYS)
    bullets(t, bt.keys)
    if bt.hard then
      heading(t, L.HARD)
      paragraph(t, bt.hard)
    end
    heading(t, L.LEAD)
    paragraph(t, bt.lead)
  elseif tab == "roles" then
    local noNotes = GREY .. L.NO_ROLE_NOTES .. "|r"
    heading(t, "|TInterface\\Icons\\Ability_Defend:14|t " .. L.TANK)
    paragraph(t, bt.tank or noNotes)
    heading(t, "|TInterface\\Icons\\Spell_Holy_FlashHeal:14|t " .. L.HEAL)
    paragraph(t, bt.heal or noNotes)
    heading(t, "|TInterface\\Icons\\Ability_DualWield:14|t " .. L.DPS)
    paragraph(t, bt.dps or noNotes)
  elseif tab == "leader" then
    heading(t, L.LEAD)
    paragraph(t, bt.lead)
    heading(t, L.COMPOSITION)
    t[#t + 1] = compositionText()
    heading(t, L.LEADER_TIPS)
    bullets(t, it.tips)
    heading(t, L.TOOLS)
    bullets(t, L.TOOLS_LINES)
  elseif tab == "trivia" then
    heading(t, L.TRIVIA)
    if bt.trivia and #bt.trivia > 0 then bullets(t, bt.trivia) else t[#t + 1] = GREY .. L.NO_TRIVIA .. "|r" end
    heading(t, it.name)
    bullets(t, it.trivia)
  elseif tab == "stats" then
    heading(t, L.STATS)
    t[#t + 1] = statsLine(boss)
    t[#t + 1] = RC:IsKilled(boss) and ("|cff40ff40" .. L.KILLED_THIS_WEEK .. "|r") or (GREY .. L.NOT_KILLED .. "|r")
    local log = RC:GetDeathLog()
    if log then
      local header, parts = RC:FormatDeathLog(log, 10)
      heading(t, L.LAST_DEATHS)
      t[#t + 1] = header
      for _, p in ipairs(parts) do t[#t + 1] = "   " .. p end
    end
    heading(t, it.name)
    for i, b in ipairs(inst.bosses) do
      t[#t + 1] = i .. ". " .. RC:T(b).name .. "  " .. GREY .. statsLine(b) .. "|r"
    end
  end
  return table.concat(t, "\n")
end

function RC:UpdateGuide()
  if not G:IsShown() then return end
  local tab = RaidCompassDB.guide.tab or "tactics"
  for _, b in ipairs(tabButtons) do
    b:SetText(L["TAB_" .. b.key:upper()])
    if b.key == tab then b:LockHighlight() else b:UnlockHighlight() end
    b:SetAlpha(self.sel.boss and 1 or 0.5)
  end
  langBtn:SetText(self:Lang() == "pl" and "PL" or "EN")
  optBtn:SetText(L.OPTIONS)
  mapBtn:SetText(L.MAP)
  self:UpdateGuideList()
  body:SetText(self:Fix(buildContent(tab)))
  child:SetHeight(body:GetHeight() + 12)
  scroll:UpdateScrollChildRect()
  self:UpdateToolButtons()
end

---------------------------------------------------------------------------
-- tool bar
---------------------------------------------------------------------------
local tools = {}
local function tool(key, width, onClick, tipKey)
  local b = RC:CreateButton(G, "", width, 22)
  b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
  b:SetScript("OnClick", onClick)
  b.key = key
  RC:SetTooltip(b, function() return L["BTN_" .. key] end, function() return L[tipKey] end)
  tools[#tools + 1] = b
  return b
end

local bAnnounce = tool("ANNOUNCE", 118, function(_, btn)
  if btn == "RightButton" then
    local tab = RaidCompassDB.guide.tab
    if tab == "roles" then
      RC:AnnounceBoss("tank") RC:AnnounceBoss("heal") RC:AnnounceBoss("dps")
    else
      RC:AnnounceBoss("rw")
    end
  else
    RC:AnnounceBoss("keys")
  end
end, "TIP_ANNOUNCE")
bAnnounce:SetPoint("BOTTOMLEFT", G, "BOTTOMLEFT", 18, 46)

local bRW = tool("RW", 100, function() RC:AnnounceBoss("rw") end, "TIP_RW")
bRW:SetPoint("LEFT", bAnnounce, "RIGHT", 4, 0)

local bFact = tool("FACT", 100, function() RC:AnnounceBoss("trivia") end, "TIP_FACT")
bFact:SetPoint("LEFT", bRW, "RIGHT", 4, 0)

local bChannel = tool("CHANNEL", 130, function(_, btn)
  local cur = RaidCompassDB.channel or "AUTO"
  local idx = 1
  for i, c in ipairs(RC.CHANNELS) do if c == cur then idx = i end end
  idx = idx + (btn == "RightButton" and -1 or 1)
  if idx > #RC.CHANNELS then idx = 1 elseif idx < 1 then idx = #RC.CHANNELS end
  RaidCompassDB.channel = RC.CHANNELS[idx]
  RC:UpdateToolButtons()
end, "TIP_CHANNEL")
bChannel:SetPoint("LEFT", bFact, "RIGHT", 4, 0)

local bRoutePL = tool("ROUTE_PL", 68, function() RC:SendRoute("pl") end, "TIP_ROUTE")
bRoutePL:SetPoint("LEFT", bChannel, "RIGHT", 4, 0)
local bRouteEN = tool("ROUTE_EN", 68, function() RC:SendRoute("en") end, "TIP_ROUTE")
bRouteEN:SetPoint("LEFT", bRoutePL, "RIGHT", 4, 0)

local bPull = tool("PULL", 92, function(_, btn)
  if btn == "RightButton" then RC:CancelPull() else RC:StartPull(RaidCompassDB.pullTime) end
end, "TIP_PULL")
bPull:SetPoint("BOTTOMLEFT", G, "BOTTOMLEFT", 18, 20)

local bReady = tool("READY", 92, function() RC:ReadyCheck() end, "TIP_READY")
bReady:SetPoint("LEFT", bPull, "RIGHT", 4, 0)

local bBuffs = tool("BUFFS", 92, function(_, btn) RC:BuffCheck(btn == "RightButton") end, "TIP_BUFFS")
bBuffs:SetPoint("LEFT", bReady, "RIGHT", 4, 0)

local bDeaths = tool("DEATHS", 92, function(_, btn) RC:ReportDeaths(btn == "RightButton") end, "TIP_DEATHS")
bDeaths:SetPoint("LEFT", bBuffs, "RIGHT", 4, 0)

-- raid target icons for the current target
local lastMark = bDeaths
for i = 8, 0, -1 do
  local m = CreateFrame("Button", nil, G)
  m:SetWidth(18)
  m:SetHeight(18)
  if i > 0 then
    m:SetNormalTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcon_" .. i)
  else
    m:SetNormalTexture("Interface\\Buttons\\UI-GroupLoot-Pass-Up")
  end
  m:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
  m:SetPoint("LEFT", lastMark, "RIGHT", (lastMark == bDeaths) and 8 or 2, 0)
  m:SetScript("OnClick", function() RC:MarkTarget(i) end)
  RC:SetTooltip(m, function() return i > 0 and L["ICON_" .. i] or L.CLEAR_MARK end, function() return L.TIP_MARK end)
  lastMark = m
end

function RC:UpdateToolButtons()
  for _, b in ipairs(tools) do b:SetText(L["BTN_" .. b.key]) end
  bPull:SetText(string.format(L.BTN_PULL_FMT, RaidCompassDB.pullTime or 10))
  if RC.pullTimers then bPull:SetText(L.BTN_PULL_CANCEL) end
  bChannel:SetText(L.BTN_CHANNEL .. ": " .. L["CH_" .. (RaidCompassDB.channel or "AUTO")])
end

---------------------------------------------------------------------------
-- events
---------------------------------------------------------------------------
G:SetScript("OnShow", function() RC:UpdateGuide() end)

function RC:ToggleGuide()
  if G:IsShown() then G:Hide() else G:Show() end
end

local function refresh() RC:UpdateGuide() end
RC:On("SELECTION_CHANGED", refresh)
RC:On("LANG_CHANGED", refresh)
RC:On("KILLS_CHANGED", refresh)
RC:On("ENCOUNTER_END", refresh)
RC:On("PULL_CHANGED", function() if G:IsShown() then RC:UpdateToolButtons() end end)
RC:On("OPTIONS_CHANGED", refresh)
RC:RegisterEvent("RAID_ROSTER_UPDATE", function()
  if G:IsShown() and RaidCompassDB.guide.tab == "leader" then refresh() end
end)
