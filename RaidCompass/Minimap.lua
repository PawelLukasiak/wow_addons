-- RaidCompass: minimap button
local RC = RaidCompass
local L = RC.L

local btn = CreateFrame("Button", "RaidCompassMinimapButton", Minimap)
btn:SetWidth(31)
btn:SetHeight(31)
btn:SetFrameStrata("MEDIUM")
btn:SetFrameLevel(8)
btn:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
btn:RegisterForClicks("LeftButtonUp", "RightButtonUp", "MiddleButtonUp")
btn:RegisterForDrag("LeftButton")

local icon = btn:CreateTexture(nil, "BACKGROUND")
icon:SetTexture("Interface\\Icons\\INV_Misc_Map_01")
icon:SetWidth(20)
icon:SetHeight(20)
icon:SetPoint("TOPLEFT", btn, "TOPLEFT", 7, -5)
icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

local border = btn:CreateTexture(nil, "OVERLAY")
border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
border:SetWidth(53)
border:SetHeight(53)
border:SetPoint("TOPLEFT")

local function updatePosition()
  local angle = math.rad(RaidCompassDB.minimap.angle or 215)
  local x, y = math.cos(angle) * 80, math.sin(angle) * 80
  btn:ClearAllPoints()
  btn:SetPoint("CENTER", Minimap, "CENTER", x, y)
end

btn:SetScript("OnDragStart", function(self)
  self:SetScript("OnUpdate", function()
    local mx, my = Minimap:GetCenter()
    local cx, cy = GetCursorPosition()
    local s = Minimap:GetEffectiveScale()
    cx, cy = cx / s, cy / s
    RaidCompassDB.minimap.angle = math.deg(math.atan2(cy - my, cx - mx))
    updatePosition()
  end)
end)
btn:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)

btn:SetScript("OnClick", function(_, button)
  if button == "RightButton" then
    RC:ToggleMap()
  elseif button == "MiddleButton" then
    RC:OpenOptions()
  else
    RC:ToggleGuide()
  end
end)

btn:SetScript("OnEnter", function(self)
  GameTooltip:SetOwner(self, "ANCHOR_LEFT")
  GameTooltip:AddLine("|cff33ccffRaid|r|cffffd100Compass|r")
  for _, line in ipairs(L.MINIMAP_TIP) do GameTooltip:AddLine(RC:Safe(line), 1, 1, 1) end
  GameTooltip:Show()
end)
btn:SetScript("OnLeave", function() GameTooltip:Hide() end)

function RC:UpdateMinimapButton()
  if RaidCompassDB.minimap.hide then btn:Hide() else btn:Show() updatePosition() end
end

RC:On("DB_READY", function() RC:UpdateMinimapButton() end)
