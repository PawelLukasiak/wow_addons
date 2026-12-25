-- PartyBlacklist: list window (/bl)
local PB = PartyBlacklist
local L = PB.L

local ROWS, ROW_H = 12, 20
local FONT = "Fonts\\ARIALN.TTF" -- has Polish glyphs, unlike Friz Quadrata

local W = CreateFrame("Frame", "PartyBlacklistWindow", UIParent)
W:Hide()
W:SetWidth(480)
W:SetHeight(400)
W:SetPoint("CENTER")
W:SetFrameStrata("HIGH")
W:SetToplevel(true)
W:SetClampedToScreen(true)
W:SetMovable(true)
W:EnableMouse(true)
W:RegisterForDrag("LeftButton")
W:SetScript("OnDragStart", W.StartMoving)
W:SetScript("OnDragStop", W.StopMovingOrSizing)
W:SetBackdrop({
  bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
  edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
  tile = true, tileSize = 32, edgeSize = 32,
  insets = { left = 11, right = 12, top = 12, bottom = 11 },
})
tinsert(UISpecialFrames, "PartyBlacklistWindow")

local function text(parent, size, r, g, b)
  local fs = parent:CreateFontString(nil, "OVERLAY")
  fs:SetFont(FONT, size)
  fs:SetTextColor(r or 1, g or 1, b or 1)
  fs:SetJustifyH("LEFT")
  return fs
end

local function button(parent, width, onClick)
  local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
  b:SetWidth(width)
  b:SetHeight(20)
  b.label = text(b, 13, 1, 0.82, 0)
  b.label:SetPoint("CENTER")
  b:SetScript("OnClick", onClick)
  return b
end

local title = text(W, 17, 1, 0.82, 0)
title:SetPoint("TOPLEFT", 20, -18)

local close = CreateFrame("Button", nil, W, "UIPanelCloseButton")
close:SetPoint("TOPRIGHT", -6, -6)

local langBtn = button(W, 40, function()
  PB:SetLang(PartyBlacklistDB.lang == "pl" and "en" or "pl")
end)
langBtn:SetPoint("RIGHT", close, "LEFT", -2, 0)

---------------------------------------------------------------------------
-- add / edit
---------------------------------------------------------------------------
local function editBox(name, width, maxLetters)
  local e = CreateFrame("EditBox", name, W, "InputBoxTemplate")
  e:SetWidth(width)
  e:SetHeight(20)
  e:SetAutoFocus(false)
  e:SetFont(FONT, 13)
  e:SetMaxLetters(maxLetters)
  e:SetScript("OnEscapePressed", e.ClearFocus)
  return e
end

local nameLabel, reasonLabel = text(W, 12), text(W, 12)
local nameBox = editBox("PartyBlacklistNameBox", 110, 60)
local reasonBox = editBox("PartyBlacklistReasonBox", 165, 100)
nameLabel:SetPoint("TOPLEFT", 24, -48)
nameBox:SetPoint("TOPLEFT", 28, -62)
reasonBox:SetPoint("LEFT", nameBox, "RIGHT", 12, 0)
reasonLabel:SetPoint("BOTTOMLEFT", reasonBox, "TOPLEFT", -4, 2)

local function save()
  if PB:Add(nameBox:GetText(), reasonBox:GetText()) then
    nameBox:SetText("")
    reasonBox:SetText("")
    nameBox:ClearFocus()
    reasonBox:ClearFocus()
  end
end
nameBox:SetScript("OnEnterPressed", save)
reasonBox:SetScript("OnEnterPressed", save)
nameBox:SetScript("OnTabPressed", function() reasonBox:SetFocus() end)
reasonBox:SetScript("OnTabPressed", function() nameBox:SetFocus() end)

local targetBtn = button(W, 60, function()
  if not UnitIsPlayer("target") then PB:Print(L.NO_NAME) return end
  local name, realm = UnitName("target")
  if realm and realm ~= "" then name = name .. "-" .. realm end
  nameBox:SetText(name)
  reasonBox:SetFocus()
end)
targetBtn:SetPoint("LEFT", reasonBox, "RIGHT", 6, 0)
local saveBtn = button(W, 65, save)
saveBtn:SetPoint("LEFT", targetBtn, "RIGHT", 4, 0)

---------------------------------------------------------------------------
-- list
---------------------------------------------------------------------------
local empty = text(W, 13, 0.6, 0.6, 0.6)
empty:SetPoint("TOPLEFT", 26, -98)

local scroll = CreateFrame("ScrollFrame", "PartyBlacklistScroll", W, "FauxScrollFrameTemplate")
scroll:SetPoint("TOPLEFT", 20, -92)
scroll:SetWidth(415)
scroll:SetHeight(ROWS * ROW_H)
scroll:SetScript("OnVerticalScroll", function(self, offset)
  FauxScrollFrame_OnVerticalScroll(self, offset, ROW_H, PB.Refresh)
end)

local rows = {}
for i = 1, ROWS do
  local row = CreateFrame("Button", nil, W)
  row:SetWidth(410)
  row:SetHeight(ROW_H)
  row:SetPoint("TOPLEFT", 22, -92 - (i - 1) * ROW_H)
  row:SetFrameLevel(scroll:GetFrameLevel() + 2)
  row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight")
  row.name = text(row, 13, 1, 0.3, 0.3)
  row.name:SetPoint("LEFT", 4, 0)
  row.name:SetWidth(110)
  row.name:SetHeight(ROW_H)
  row.reason = text(row, 13)
  row.reason:SetPoint("LEFT", 118, 0)
  row.reason:SetWidth(155)
  row.reason:SetHeight(ROW_H)
  row.date = text(row, 12, 0.6, 0.6, 0.6)
  row.date:SetPoint("LEFT", 278, 0)
  row.del = button(row, 60, function() PB:Remove(row.entry.name) end)
  row.del:SetPoint("RIGHT", -2, 0)
  row:SetScript("OnClick", function(self) -- edit
    nameBox:SetText(self.entry.name)
    reasonBox:SetText(self.entry.reason)
  end)
  row:SetScript("OnEnter", function(self)
    if self.entry.reason == "" then return end
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText(self.entry.name)
    GameTooltip:AddLine(self.entry.reason, 1, 1, 1, 1)
    GameTooltipTextLeft2:SetFont(FONT, 13)
    GameTooltip:Show()
  end)
  row:SetScript("OnLeave", function()
    GameTooltipTextLeft2:SetFontObject(GameTooltipText) -- shared with every other tooltip
    GameTooltip:Hide()
  end)
  rows[i] = row
end

---------------------------------------------------------------------------
-- options
---------------------------------------------------------------------------
local function checkbox(option, x)
  local cb = CreateFrame("CheckButton", nil, W, "UICheckButtonTemplate")
  cb:SetWidth(24)
  cb:SetHeight(24)
  cb:SetPoint("BOTTOMLEFT", x, 20)
  cb.label = text(cb, 13)
  cb.label:SetPoint("LEFT", cb, "RIGHT", 2, 0)
  cb:SetScript("OnClick", function(self) PB:SetOption(option, self:GetChecked() and true or false) end)
  return cb
end
local shoutCheck = checkbox("shout", 20)
local reasonCheck = checkbox("showReason", 190)

function PB.Refresh()
  if not W:IsShown() then return end
  title:SetText(L.TITLE .. " |cff9d9d9dv" .. PB.version .. "|r")
  langBtn.label:SetText(PartyBlacklistDB.lang == "pl" and "EN" or "PL")
  nameLabel:SetText(L.NAME)
  reasonLabel:SetText(L.REASON)
  targetBtn.label:SetText(L.TARGET)
  saveBtn.label:SetText(L.ADD)
  shoutCheck.label:SetText(L.OPT_SHOUT)
  reasonCheck.label:SetText(L.OPT_REASON)
  shoutCheck:SetChecked(PartyBlacklistDB.shout)
  reasonCheck:SetChecked(PartyBlacklistDB.showReason)

  local list = PB:Sorted()
  empty:SetText(#list == 0 and L.EMPTY or "")
  FauxScrollFrame_Update(scroll, #list, ROWS, ROW_H)
  local offset = FauxScrollFrame_GetOffset(scroll)
  for i, row in ipairs(rows) do
    local e = list[i + offset]
    row.entry = e
    if e then
      row.name:SetText(e.name)
      row.reason:SetText(e.reason)
      row.date:SetText(date("%Y-%m-%d", e.added))
      row.del.label:SetText(L.DELETE)
      row:Show()
    else
      row:Hide()
    end
  end
end
W:SetScript("OnShow", PB.Refresh)

function PB:ToggleWindow()
  if W:IsShown() then W:Hide() else W:Show() end
end
