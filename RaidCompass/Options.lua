-- RaidCompass: Interface > AddOns options panel
local RC = RaidCompass
local L = RC.L

local panel = CreateFrame("Frame", "RaidCompassOptions", UIParent)
panel.name = "RaidCompass"
panel:Hide()

local title = panel:CreateFontString(nil, "ARTWORK")
title:SetFontObject(RC.fonts.title)
title:SetPoint("TOPLEFT", 16, -16)
title:SetText("|cff33ccffRaid|r|cffffd100Compass|r " .. RC.version)

local subtitle = panel:CreateFontString(nil, "ARTWORK")
subtitle:SetFontObject(RC.fonts.small)
subtitle:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -6)
subtitle:SetWidth(560)
subtitle:SetJustifyH("LEFT")

local widgets = {}
local counter = 0

-- path like "map.locked" -> get/set inside RaidCompassDB
local function getOpt(path)
  local t = RaidCompassDB
  for part in path:gmatch("[^%.]+") do
    if type(t) ~= "table" then return nil end
    t = t[part]
  end
  return t
end
local function setOpt(path, value)
  local t = RaidCompassDB
  local parts = {}
  for part in path:gmatch("[^%.]+") do parts[#parts + 1] = part end
  for i = 1, #parts - 1 do t = t[parts[i]] end
  t[parts[#parts]] = value
end

local function checkbox(labelKey, path, x, y, onChange)
  counter = counter + 1
  local name = "RaidCompassOptCheck" .. counter
  local cb = CreateFrame("CheckButton", name, panel, "InterfaceOptionsCheckButtonTemplate")
  cb:SetPoint("TOPLEFT", panel, "TOPLEFT", x, y)
  cb.label = _G[name .. "Text"]
  cb.label:SetFontObject(RC.fonts.normal)
  cb:SetScript("OnClick", function(self)
    setOpt(path, self:GetChecked() and true or false)
    if onChange then onChange() end
    RC:Fire("OPTIONS_CHANGED")
  end)
  cb.refresh = function()
    cb.label:SetText(L[labelKey])
    cb:SetChecked(getOpt(path) and true or false)
  end
  widgets[#widgets + 1] = cb
  return cb
end

local function slider(labelKey, path, minV, maxV, step, x, y, fmt)
  counter = counter + 1
  local name = "RaidCompassOptSlider" .. counter
  local s = CreateFrame("Slider", name, panel, "OptionsSliderTemplate")
  s:SetPoint("TOPLEFT", panel, "TOPLEFT", x, y)
  s:SetWidth(220)
  s:SetMinMaxValues(minV, maxV)
  s:SetValueStep(step)
  _G[name .. "Low"]:SetText(minV)
  _G[name .. "High"]:SetText(maxV)
  local text = _G[name .. "Text"]
  text:SetFontObject(RC.fonts.normal)
  s:SetScript("OnValueChanged", function(self, value)
    value = math.floor(value / step + 0.5) * step
    if s.updating then return end
    setOpt(path, value)
    text:SetText(L[labelKey] .. ": " .. string.format(fmt or "%s", value))
    RC:Fire("OPTIONS_CHANGED")
  end)
  s.refresh = function()
    local v = getOpt(path) or minV
    s.updating = true
    s:SetValue(v)
    s.updating = false
    text:SetText(L[labelKey] .. ": " .. string.format(fmt or "%s", v))
  end
  widgets[#widgets + 1] = s
  return s
end

local col1, col2 = 16, 320
checkbox("OPT_AUTOSELECT", "autoSelect", col1, -70)
checkbox("OPT_AUTOOPEN", "autoOpenMap", col1, -98)
checkbox("OPT_AUTOOPEN_DUNGEON", "autoOpenMapDungeon", col1, -126)
checkbox("OPT_SYNC_ACCEPT", "syncAccept", col1, -154)
checkbox("OPT_SYNC_SEND", "syncSend", col1, -182)
checkbox("OPT_HEADER", "announceHeader", col1, -210)
checkbox("OPT_MAP_ROTATE", "map.rotate", col2, -182, function() RC:LayoutMap() end)
checkbox("OPT_STRIP", "stripPL", col2, -210, function() RC:Fire("LANG_CHANGED") end)

checkbox("OPT_MAP_LOCK", "map.locked", col2, -70)
checkbox("OPT_MAP_RAID", "map.showRaid", col2, -98)
checkbox("OPT_MAP_TIPS", "map.showTips", col2, -126)
checkbox("OPT_MINIMAP_HIDE", "minimap.hide", col2, -154, function() RC:UpdateMinimapButton() end)

slider("OPT_MAP_WIDTH", "map.width", 180, 700, 10, col1 + 4, -260)
slider("OPT_MAP_SCALE", "map.scale", 0.5, 2, 0.05, col2 + 4, -260, "%.2f")
slider("OPT_MAP_ALPHA", "map.alpha", 0.2, 1, 0.05, col1 + 4, -310, "%.2f")
slider("OPT_PULL", "pullTime", 3, 30, 1, col2 + 4, -310)

local langBtn = RC:CreateButton(panel, "", 160, 24)
langBtn:SetPoint("TOPLEFT", panel, "TOPLEFT", col1 + 4, -360)
langBtn:SetScript("OnClick", function()
  RaidCompassDB.lang = (RC:Lang() == "pl") and "en" or "pl"
  RC:Fire("LANG_CHANGED")
  panel.refresh()
end)

local resetKills = RC:CreateButton(panel, "", 160, 24)
resetKills:SetPoint("LEFT", langBtn, "RIGHT", 10, 0)
resetKills:SetScript("OnClick", function() RC:ResetKills() RC:Print(L.KILLS_RESET) end)

local resetPos = RC:CreateButton(panel, "", 160, 24)
resetPos:SetPoint("LEFT", resetKills, "RIGHT", 10, 0)
resetPos:SetScript("OnClick", function() RC:ResetPositions() end)

local help = panel:CreateFontString(nil, "ARTWORK")
help:SetFontObject(RC.fonts.small)
help:SetPoint("TOPLEFT", langBtn, "BOTTOMLEFT", 0, -16)
help:SetWidth(580)
help:SetJustifyH("LEFT")

panel.refresh = function()
  subtitle:SetText(L.OPT_SUBTITLE)
  for _, w in ipairs(widgets) do w.refresh() end
  langBtn:SetText(L.OPT_LANG)
  resetKills:SetText(L.OPT_RESET_KILLS)
  resetPos:SetText(L.OPT_RESET_POS)
  local lines = {}
  for _, l in ipairs(L.HELP_LINES) do lines[#lines + 1] = RC:Fix(l) end
  help:SetText(table.concat(lines, "\n"))
end
panel:SetScript("OnShow", panel.refresh)

InterfaceOptions_AddCategory(panel)

function RC:OpenOptions()
  InterfaceOptionsFrame_OpenToCategory(panel)
  InterfaceOptionsFrame_OpenToCategory(panel) -- second call works around a Blizzard bug
end

RC:On("LANG_CHANGED", function() if panel:IsShown() then panel.refresh() end end)
