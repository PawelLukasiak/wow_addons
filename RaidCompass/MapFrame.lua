-- RaidCompass: mini map window (instance map, player arrow, raid, bosses, pins, quick tips)
local RC = RaidCompass
local L = RC.L

local MAP_W, MAP_H = 1002, 668      -- world map detail area in 3.3.5
local TILE = 256
local HEADER_H, PAD = 22, 5
local MEDIA = "Interface\\AddOns\\RaidCompass\\Media\\"
local RAID_ICON = "Interface\\TargetingFrame\\UI-RaidTargetingIcon_"

local M = CreateFrame("Frame", "RaidCompassMap", UIParent)
RC.mapFrame = M
M:Hide()
M:SetFrameStrata("MEDIUM")
M:SetClampedToScreen(true)
M:SetMovable(true)
M:EnableMouse(true)
M:SetBackdrop(RC.BACKDROP)
M:SetBackdropColor(0, 0, 0, 0.8)
M:SetBackdropBorderColor(0.4, 0.4, 0.4, 1)
M:SetWidth(290)
M:SetHeight(240)
M:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -200, -200)

M.zoom = 1
M.pinIcon = 1
M.mapKey = nil

---------------------------------------------------------------------------
-- small helpers
---------------------------------------------------------------------------
local function smallButton(parent, text, w)
  local b = CreateFrame("Button", nil, parent)
  b:SetWidth(w or 18)
  b:SetHeight(18)
  b:SetNormalFontObject(RC.fonts.button)
  b:SetHighlightFontObject(RC.fonts.buttonHL)
  b:SetText(text)
  local bg = b:CreateTexture(nil, "BACKGROUND")
  bg:SetAllPoints()
  bg:SetTexture(1, 1, 1, 0.08)
  local hl = b:CreateTexture(nil, "HIGHLIGHT")
  hl:SetAllPoints()
  hl:SetTexture(1, 1, 1, 0.15)
  return b
end

local function setRotation(tex, a)
  local c, s = math.cos(a), math.sin(a)
  local function corner(x, y)
    return 0.5 + (x * c + y * s), 0.5 - (-x * s + y * c)
  end
  local ulx, uly = corner(-0.5, 0.5)
  local llx, lly = corner(-0.5, -0.5)
  local urx, ury = corner(0.5, 0.5)
  local lrx, lry = corner(0.5, -0.5)
  tex:SetTexCoord(ulx, uly, llx, lly, urx, ury, lrx, lry)
end

---------------------------------------------------------------------------
-- header
---------------------------------------------------------------------------
local header = CreateFrame("Frame", nil, M)
header:SetPoint("TOPLEFT", M, "TOPLEFT", PAD, -3)
header:SetPoint("TOPRIGHT", M, "TOPRIGHT", -PAD, -3)
header:SetHeight(HEADER_H - 2)
header:EnableMouse(true)
header:RegisterForDrag("LeftButton")
header:SetScript("OnDragStart", function()
  if not RaidCompassDB.map.locked then M:StartMoving() end
end)
header:SetScript("OnDragStop", function()
  M:StopMovingOrSizing()
  local point, _, relPoint, x, y = M:GetPoint()
  RaidCompassDB.map.point = { point, relPoint, x, y }
end)
header:SetScript("OnMouseUp", function(_, button)
  if button == "RightButton" then RC:OpenMapMenu() end
end)

local closeBtn = smallButton(header, "x")
closeBtn:SetPoint("RIGHT", header, "RIGHT", 0, 0)
closeBtn:SetScript("OnClick", function() RC:ShowMap(false) end)
RC:SetTooltip(closeBtn, function() return L.CLOSE end)

local guideBtn = smallButton(header, "?")
guideBtn:SetPoint("RIGHT", closeBtn, "LEFT", -2, 0)
guideBtn:SetScript("OnClick", function() RC:ToggleGuide() end)
RC:SetTooltip(guideBtn, function() return L.OPEN_GUIDE end)

local announceBtn = smallButton(header, "!")
announceBtn:SetPoint("RIGHT", guideBtn, "LEFT", -2, 0)
announceBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
announceBtn:SetScript("OnClick", function(_, button)
  if button == "RightButton" then RC:AnnounceBoss("rw") else RC:AnnounceBoss("keys") end
end)
RC:SetTooltip(announceBtn, function() return L.ANNOUNCE end, function() return L.ANNOUNCE_TIP end)

local modeBtn = smallButton(header, "K")
modeBtn:SetPoint("RIGHT", announceBtn, "LEFT", -2, 0)
local MODES = { "keys", "tank", "heal", "dps", "lead" }
local MODE_LABEL = { keys = "K", tank = "T", heal = "H", dps = "D", lead = "L" }
modeBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
modeBtn:SetScript("OnClick", function(_, button)
  local cur = RaidCompassDB.map.tipMode or "keys"
  local idx = 1
  for i, m in ipairs(MODES) do if m == cur then idx = i end end
  idx = idx + (button == "RightButton" and -1 or 1)
  if idx > #MODES then idx = 1 elseif idx < 1 then idx = #MODES end
  RaidCompassDB.map.tipMode = MODES[idx]
  RaidCompassDB.map.showTips = true
  RC:UpdateMapTips()
end)
RC:SetTooltip(modeBtn, function() return L.TIP_MODE end, function() return L.TIP_MODE_TIP end)

local nextBtn = smallButton(header, ">")
nextBtn:SetPoint("RIGHT", modeBtn, "LEFT", -6, 0)
nextBtn:SetScript("OnClick", function() RC:SelectStep(1) end)
RC:SetTooltip(nextBtn, function() return L.NEXT_BOSS end)

local prevBtn = smallButton(header, "<")
prevBtn:SetPoint("RIGHT", nextBtn, "LEFT", -2, 0)
prevBtn:SetScript("OnClick", function() RC:SelectStep(-1) end)
RC:SetTooltip(prevBtn, function() return L.PREV_BOSS end)

local timerText = header:CreateFontString(nil, "OVERLAY")
timerText:SetFontObject(RC.fonts.header)
timerText:SetPoint("RIGHT", prevBtn, "LEFT", -6, 0)
timerText:SetJustifyH("RIGHT")

local title = header:CreateFontString(nil, "OVERLAY")
title:SetFontObject(RC.fonts.header)
title:SetPoint("LEFT", header, "LEFT", 2, 0)
title:SetPoint("RIGHT", timerText, "LEFT", -4, 0)
title:SetJustifyH("LEFT")
title:SetHeight(HEADER_H - 2)

---------------------------------------------------------------------------
-- map area
---------------------------------------------------------------------------
local map = CreateFrame("Frame", nil, M)
M.map = map
map:SetPoint("TOPLEFT", M, "TOPLEFT", PAD, -HEADER_H)
map:EnableMouse(true)
map:EnableMouseWheel(true)
local mapBg = map:CreateTexture(nil, "BACKGROUND")
mapBg:SetAllPoints()
mapBg:SetTexture(0, 0, 0, 0.6)

-- map tiles live on a canvas inside a scroll frame, which clips them to the map area
-- (a rotated or zoomed map is larger than the window)
local clip = CreateFrame("ScrollFrame", nil, map)
clip:SetAllPoints(map)
clip:SetFrameLevel(map:GetFrameLevel() + 1)
local canvas = CreateFrame("Frame", nil, clip)
canvas:SetWidth(280)
canvas:SetHeight(187)
clip:SetScrollChild(canvas)

local tiles = {}
for i = 1, 12 do
  local t = canvas:CreateTexture(nil, "ARTWORK")
  t:Hide()
  tiles[i] = t
end

local noMap = map:CreateFontString(nil, "OVERLAY")
noMap:SetFontObject(RC.fonts.small)
noMap:SetPoint("TOPLEFT", map, "TOPLEFT", 6, -5)
noMap:SetPoint("TOPRIGHT", map, "TOPRIGHT", -6, -5)
noMap:SetTextColor(0.7, 0.7, 0.7)

-- markers, names and the arrow sit above the tiles, clipped to the map area as well
local overlayClip = CreateFrame("ScrollFrame", nil, map)
overlayClip:SetAllPoints(map)
overlayClip:SetFrameLevel(map:GetFrameLevel() + 3)
local overlay = CreateFrame("Frame", nil, overlayClip)
overlay:SetWidth(280)
overlay:SetHeight(187)
overlayClip:SetScrollChild(overlay)

local arrow = overlay:CreateTexture(nil, "OVERLAY")
arrow:SetTexture("Interface\\Minimap\\MinimapArrow")
arrow:SetWidth(24)
arrow:SetHeight(24)
arrow:Hide()

-- route buttons: post the way through the instance on /p
local function routeButton(lang, text)
  local b = smallButton(map, text, 58)
  b:SetHeight(16)
  b:SetFrameLevel(map:GetFrameLevel() + 6) -- above the markers
  local shade = b:CreateTexture(nil, "BORDER")
  shade:SetAllPoints()
  shade:SetTexture(0, 0, 0, 0.6)
  b:SetScript("OnClick", function() RC:SendRoute(lang) end)
  RC:SetTooltip(b, function() return L["ROUTE_" .. lang:upper()] end, function() return L.TIP_ROUTE end)
  return b
end
local routePL = routeButton("pl", "Droga PL")
routePL:SetPoint("BOTTOMLEFT", map, "BOTTOMLEFT", 3, 3)
local routeEN = routeButton("en", "Route EN")
routeEN:SetPoint("LEFT", routePL, "RIGHT", 3, 0)
M.routeButtons = { pl = routePL, en = routeEN }

-- object pools
local dots, bossMarks, pinMarks = {}, {}, {}
local floorDots, pathDots, layoutTexts, nodeMarks = {}, {}, {}, {}

local schematicNote = map:CreateFontString(nil, "OVERLAY")
schematicNote:SetFontObject(RC.fonts.tiny)
schematicNote:SetPoint("TOPRIGHT", map, "TOPRIGHT", -3, -3)
schematicNote:SetTextColor(0.6, 0.55, 0.45)
schematicNote:Hide()

local function getDot(i)
  local d = dots[i]
  if not d then
    d = overlay:CreateTexture(nil, "ARTWORK")
    d:SetTexture(MEDIA .. "dot")
    d:SetWidth(9)
    d:SetHeight(9)
    dots[i] = d
  end
  return d
end

local function getBossMark(i)
  local m = bossMarks[i]
  if not m then
    m = {}
    m.ring = overlay:CreateTexture(nil, "BORDER")
    m.ring:SetTexture(MEDIA .. "ring")
    m.ring:SetWidth(26)
    m.ring:SetHeight(26)
    m.icon = overlay:CreateTexture(nil, "ARTWORK")
    m.icon:SetWidth(15)
    m.icon:SetHeight(15)
    m.text = overlay:CreateFontString(nil, "OVERLAY")
    m.text:SetFontObject(RC.fonts.tiny)
    m.label = overlay:CreateFontString(nil, "OVERLAY")
    m.label:SetFontObject(RC.fonts.tiny)
    m.label:SetJustifyH("LEFT")
    bossMarks[i] = m
  end
  return m
end

local function getPinMark(i)
  local p = pinMarks[i]
  if not p then
    p = {}
    p.icon = overlay:CreateTexture(nil, "OVERLAY")
    p.icon:SetWidth(14)
    p.icon:SetHeight(14)
    p.text = overlay:CreateFontString(nil, "OVERLAY")
    p.text:SetFontObject(RC.fonts.tiny)
    pinMarks[i] = p
  end
  return p
end

---------------------------------------------------------------------------
-- tips area
---------------------------------------------------------------------------
local tips = M:CreateFontString(nil, "OVERLAY")
tips:SetFontObject(RC.fonts.small)
M.tipsText = tips -- for tests
tips:SetJustifyH("LEFT")
tips:SetJustifyV("TOP")
tips:SetPoint("TOPLEFT", map, "BOTTOMLEFT", 2, -4)

local grip = CreateFrame("Button", nil, M)
grip:SetWidth(14)
grip:SetHeight(14)
grip:SetPoint("BOTTOMRIGHT", M, "BOTTOMRIGHT", -2, 2)
grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
grip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
grip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
grip:SetScript("OnMouseDown", function()
  if RaidCompassDB.map.locked then return end
  M.sizing = { x = GetCursorPosition(), w = RaidCompassDB.map.width }
end)
grip:SetScript("OnMouseUp", function() M.sizing = nil end)

---------------------------------------------------------------------------
-- layout
---------------------------------------------------------------------------
local view = { vx = 0, vy = 0, vw = MAP_W, vh = MAP_H, scale = 1, rot = 0, c = 1, s = 0, rotating = false }

-- rotating map: only our hand-made schematics (old instances without a player position);
-- square window, the whole schematic fits in it at any angle
local function rotatingMode()
  if not (RaidCompassDB.map.rotate and M.mapKey and M.layout and IsInInstance()) then return false end
  -- the zero belongs to the instance we entered, so only its own schematic turns
  local entry = RaidCompassCharDB.entry
  return entry.name ~= nil and RC:InstanceMatchesZone(M.layoutInst, entry.name)
end
local drawLayout -- defined with the map textures below

function RC:LayoutMap()
  local db = RaidCompassDB.map
  local w = math.max(180, math.min(700, db.width or 280))
  local h = math.floor(w * MAP_H / MAP_W + 0.5)
  if not M.mapKey then h = 60 -- no map: just a slim strip with a note and the route buttons, tips stay below
  elseif rotatingMode() then h = w end
  view.square = M.mapKey ~= nil and h == w
  map:SetWidth(w)
  map:SetHeight(h)
  canvas:SetWidth(w)
  canvas:SetHeight(h)
  overlay:SetWidth(w)
  overlay:SetHeight(h)
  M:SetWidth(w + PAD * 2)
  tips:SetWidth(w - 4)
  local total = HEADER_H + h + PAD + 4
  if db.showTips and tips:GetText() and tips:GetText() ~= "" then
    tips:Show()
    total = total + tips:GetHeight() + 6
  else
    tips:Hide()
  end
  M:SetHeight(total + 8)
  M:SetScale(db.scale or 1)
  M:SetAlpha(db.alpha or 1)
  view.dirty = true
end

---------------------------------------------------------------------------
-- map textures
---------------------------------------------------------------------------
local function setTiles(mapFile, level)
  if not mapFile then
    for i = 1, 12 do tiles[i]:Hide() end
    if M.layout then
      mapBg:SetTexture(0.16, 0.12, 0.08, 0.92) -- parchment-like backdrop for the schematic
      noMap:Hide()
      schematicNote:SetText(L.SCHEMATIC)
      schematicNote:Show()
    else
      mapBg:SetTexture(0, 0, 0, 0.6)
      noMap:SetText(L.NO_MAP)
      noMap:Show()
      schematicNote:Hide()
    end
    view.dirty = true
    return
  end
  mapBg:SetTexture(0, 0, 0, 0.6)
  schematicNote:Hide()
  noMap:Hide()
  local texLevel = level or 0
  if texLevel > 0 and DungeonUsesTerrainMap and DungeonUsesTerrainMap() then texLevel = texLevel - 1 end
  local base = "Interface\\WorldMap\\" .. mapFile .. "\\" .. mapFile
  if texLevel > 0 then base = base .. texLevel .. "_" end
  for i = 1, 12 do tiles[i]:SetTexture(base .. i) end
  view.dirty = true
end

function RC:RefreshMapTextures(force)
  if not M:IsShown() then return end
  -- world map window open: the map API shows whatever zone the user browses, wait for it to close
  if not self:RefreshCurrentMap() then return end
  local mapFile, level = self:GetMapState()
  local key, layInst
  if mapFile then
    key = mapFile .. ":" .. level
  else
    layInst = self:LayoutInstance()
    key = layInst and ("layout:" .. layInst.key) or nil
  end
  if force or key ~= M.mapKey then
    M.mapKey = key
    M.layout = layInst and self.layouts[layInst.key] or nil
    M.layoutInst = layInst
    setTiles(mapFile, level)
    self:UpdateMapTitle()
    self:LayoutMap()
  end
end

-- schematic map: dotted corridors, entrance / stairs / portal markers and area labels
local NODE_COLOR = { entrance = { 0.2, 0.9, 0.3 }, stairs = { 0.4, 0.7, 1 }, portal = { 0.8, 0.4, 1 } }

-- map fraction -> pixel offset in the map frame (rotated around the window centre)
local function rawPixel(x, y)
  local px, py = (x * MAP_W - view.vx) * view.scale, (y * MAP_H - view.vy) * view.scale
  if view.rot ~= 0 then
    local hw, hh = map:GetWidth() / 2, map:GetHeight() / 2
    local dx, dy = px - hw, py - hh
    px = hw + dx * view.c - dy * view.s
    py = hh + dx * view.s + dy * view.c
  end
  return px, py
end

local function inside(px, py)
  return px >= 0 and py >= 0 and px <= map:GetWidth() and py <= map:GetHeight()
end

local function layoutText(i)
  local t = layoutTexts[i]
  if not t then
    t = overlay:CreateFontString(nil, "ARTWORK")
    t:SetFontObject(RC.fonts.tiny)
    layoutTexts[i] = t
  end
  return t
end

local function floorDot(i)
  local d = floorDots[i]
  if not d then
    d = canvas:CreateTexture(nil, "BORDER")
    d:SetTexture(MEDIA .. "floor")
    d:SetVertexColor(0.42, 0.33, 0.21)
    floorDots[i] = d
  end
  return d
end

local function pathDot(i)
  local d = pathDots[i]
  if not d then
    d = canvas:CreateTexture(nil, "ARTWORK")
    d:SetTexture(MEDIA .. "floor")
    pathDots[i] = d
  end
  return d
end

drawLayout = function()
  local lay = M.layout
  local nf, nd, nt, nm = 0, 0, 0, 0
  if lay then
    -- corridors and rooms: overlapping discs, they look the same at any angle
    local size = lay.dot * 2 * view.scale
    local w, h = map:GetWidth() + size, map:GetHeight() + size
    for i = 1, #lay.floor, 2 do
      local px, py = rawPixel(lay.floor[i] / MAP_W, lay.floor[i + 1] / MAP_H)
      if px > -size and py > -size and px < w and py < h then
        nf = nf + 1
        local d = floorDot(nf)
        d:SetWidth(size)
        d:SetHeight(size)
        d:ClearAllPoints()
        d:SetPoint("CENTER", map, "TOPLEFT", px, -py)
        d:Show()
      end
    end
    -- the way from boss to boss; the part leading to the selected boss is brighter
    local taken, step = {}, 6
    local function leg(line, bright)
      for i = 1, #line - 3, 2 do
        local ax, ay = rawPixel(line[i] / MAP_W, line[i + 1] / MAP_H)
        local bx, by = rawPixel(line[i + 2] / MAP_W, line[i + 3] / MAP_H)
        local n = math.max(1, math.floor(math.sqrt((bx - ax) ^ 2 + (by - ay) ^ 2) / step + 0.5))
        for k = 0, n do
          local px, py = ax + (bx - ax) * k / n, ay + (by - ay) * k / n
          local cell = math.floor(px / 4) * 4096 + math.floor(py / 4)
          if not taken[cell] and inside(px, py) then
            taken[cell] = true
            nd = nd + 1
            local d = pathDot(nd)
            local dot = bright and 5 or 3
            d:SetWidth(dot)
            d:SetHeight(dot)
            if bright then d:SetVertexColor(1, 0.85, 0.2) else d:SetVertexColor(0.75, 0.62, 0.38) end
            d:ClearAllPoints()
            d:SetPoint("CENTER", map, "TOPLEFT", px, -py)
            d:Show()
          end
        end
      end
    end
    local sel = RC:SelectedBoss()
    local selKey = sel and sel.inst == M.layoutInst and sel.key or nil
    if selKey then leg(lay.route[selKey], true) end
    for key, line in pairs(lay.route) do
      if key ~= selKey then leg(line, false) end
    end
    local lang = RC:Lang()
    for _, node in pairs(lay.nodes) do
      local color = node.kind and NODE_COLOR[node.kind]
      local label = node[lang] or node.en or (node.kind == "entrance" and L.ENTRANCE) or nil
      if color or label then
        local px, py = rawPixel(node.x, node.y)
        if inside(px, py) then
          if color then
            nm = nm + 1
            local m = nodeMarks[nm]
            if not m then
              m = overlay:CreateTexture(nil, "ARTWORK")
              m:SetTexture(MEDIA .. "ring")
              m:SetWidth(13)
              m:SetHeight(13)
              nodeMarks[nm] = m
            end
            m:SetVertexColor(color[1], color[2], color[3])
            m:ClearAllPoints()
            m:SetPoint("CENTER", map, "TOPLEFT", px, -py)
            m:Show()
          end
          if label then
            nt = nt + 1
            local t = layoutText(nt)
            t:SetText(RC:Fix(label))
            if color then t:SetTextColor(color[1], color[2], color[3]) else t:SetTextColor(0.85, 0.8, 0.65) end
            t:ClearAllPoints()
            t:SetPoint("TOP", map, "TOPLEFT", px, -py - 7)
            t:Show()
          end
        end
      end
    end
    for _, l in ipairs(lay.labels or {}) do
      local px, py = rawPixel(l.x, l.y)
      if inside(px, py) then
        nt = nt + 1
        local t = layoutText(nt)
        t:SetText(RC:Fix(l[lang] or l.en))
        t:SetTextColor(0.75, 0.62, 0.4)
        t:ClearAllPoints()
        t:SetPoint("CENTER", map, "TOPLEFT", px, -py)
        t:Show()
      end
    end
  end
  for i = nf + 1, #floorDots do floorDots[i]:Hide() end
  for i = nd + 1, #pathDots do pathDots[i]:Hide() end
  for i = nt + 1, #layoutTexts do layoutTexts[i]:Hide() end
  for i = nm + 1, #nodeMarks do nodeMarks[i]:Hide() end
end

local function layoutTiles()
  local vx, vy, vw, vh, scale = view.vx, view.vy, view.vw, view.vh, view.scale
  for i = 1, 12 do
    local t = tiles[i]
    if M.mapKey and not M.layout then -- a schematic has no tiles, they still hold the previous map
      local col, row = (i - 1) % 4, math.floor((i - 1) / 4)
      local tx, ty = col * TILE, row * TILE
      local x0, x1 = math.max(tx, vx), math.min(tx + TILE, vx + vw, MAP_W)
      local y0, y1 = math.max(ty, vy), math.min(ty + TILE, vy + vh, MAP_H)
      if x1 > x0 and y1 > y0 then
        t:ClearAllPoints()
        t:SetPoint("TOPLEFT", map, "TOPLEFT", (x0 - vx) * scale, -(y0 - vy) * scale)
        t:SetWidth((x1 - x0) * scale)
        t:SetHeight((y1 - y0) * scale)
        t:SetTexCoord((x0 - tx) / TILE, (x1 - tx) / TILE, (y0 - ty) / TILE, (y1 - ty) / TILE)
        t:Show()
      else
        t:Hide()
      end
    else
      t:Hide()
    end
  end
  drawLayout()
end

-- compute the visible part of the map (zoom follows the player)
local function updateView(px, py)
  local zoom = M.zoom or 1
  local rotating = rotatingMode()
  if rotating ~= view.square and M.mapKey then
    -- square window while rotating: re-layout the frame first
    RC:LayoutMap()
  end
  local rot = rotating and RC:MapRotation() or 0
  local cx, cy = MAP_W / 2, MAP_H / 2
  if zoom > 1 and px then cx, cy = px * MAP_W, py * MAP_H end
  local vx, vy, vw, vh, scale
  if rotating then
    -- the map turns around the window centre (= the player when zoomed in)
    scale = map:GetWidth() * zoom / (2 * M.layout.radius)
    vw, vh = map:GetWidth() / scale, map:GetHeight() / scale
    vx, vy = cx - vw / 2, cy - vh / 2
  else
    vw, vh = MAP_W / zoom, MAP_H / zoom
    vx = math.max(0, math.min(MAP_W - vw, cx - vw / 2))
    vy = math.max(0, math.min(MAP_H - vh, cy - vh / 2))
    scale = map:GetWidth() / vw
  end
  if view.dirty or math.abs(rot - view.rot) > 0.02
    or math.abs(vx - view.vx) > 0.5 or math.abs(vy - view.vy) > 0.5 or scale ~= view.scale then
    view.vx, view.vy, view.vw, view.vh, view.scale = vx, vy, vw, vh, scale
    view.rotating, view.rot, view.c, view.s = rotating, rot, math.cos(rot), math.sin(rot)
    view.dirty = false
    layoutTiles()
  end
end

-- map fraction -> pixel offset in the map frame (nil if outside the view)
local function toPixel(x, y)
  local px, py = rawPixel(x, y)
  if px < 0 or py < 0 or px > map:GetWidth() or py > map:GetHeight() then return nil end
  return px, py
end

local function cursorToMap()
  local cx, cy = GetCursorPosition()
  local s = map:GetEffectiveScale()
  local fx = cx / s - map:GetLeft()
  local fy = map:GetTop() - cy / s
  local ux, uy = fx, fy
  if view.rot ~= 0 then -- undo the rotation
    local hw, hh = map:GetWidth() / 2, map:GetHeight() / 2
    local dx, dy = fx - hw, fy - hh
    ux = hw + dx * view.c + dy * view.s
    uy = hh - dx * view.s + dy * view.c
  end
  return (view.vx + ux / view.scale) / MAP_W, (view.vy + uy / view.scale) / MAP_H, fx, fy
end

---------------------------------------------------------------------------
-- dynamic objects
---------------------------------------------------------------------------
M.hover = {}

local function place(tex, px, py)
  tex:ClearAllPoints()
  tex:SetPoint("CENTER", map, "TOPLEFT", px, -py)
  tex:Show()
end

local function updateObjects()
  local hover = M.hover
  wipe(hover)
  local db = RaidCompassDB

  -- raid / party members
  local n = 0
  if db.map.showRaid and M.mapKey and not M.browsing then
    for unit, name in RC:GroupUnits() do
      if not UnitIsUnit(unit, "player") then
        local x, y = GetPlayerMapPosition(unit)
        if x and (x > 0 or y > 0) then
          local px, py = toPixel(x, y)
          if px then
            n = n + 1
            local d = getDot(n)
            local _, cls = UnitClass(unit)
            local r, g, b = RC:ClassColor(cls)
            if UnitIsDeadOrGhost(unit) then r, g, b = 0.35, 0.35, 0.35 end
            d:SetVertexColor(r, g, b)
            place(d, px, py)
            hover[#hover + 1] = { px = px, py = py, title = name, kind = "unit" }
          end
        end
      end
    end
  end
  for i = n + 1, #dots do dots[i]:Hide() end

  -- boss markers
  local b = 0
  local sel = RC:SelectedBoss()
  local list = M.mapKey and db.bossPos[M.mapKey]
  if M.layout then -- schematic: boss spots come from the layout, manual moves override them
    local merged = {}
    for _, n in pairs(M.layout.nodes) do
      if n.boss then merged[M.layoutInst.key .. ":" .. n.boss] = { x = n.x, y = n.y, manual = true } end
    end
    for id, pos in pairs(list or {}) do merged[id] = pos end
    list = merged
  end
  if list then
    for id, pos in pairs(list) do
      local inst, bossKey = id:match("^([^:]+):(.+)$")
      local boss = RC:GetBoss(inst, bossKey)
      if boss then
        local px, py = toPixel(pos.x, pos.y)
        if px then
          b = b + 1
          local m = getBossMark(b)
          local killed = RC:IsKilled(boss)
          if boss == sel then
            m.icon:SetTexture(RAID_ICON .. "8")
            m.icon:SetVertexColor(1, 1, 1)
            m.icon:SetWidth(18) m.icon:SetHeight(18)
            m.ring:SetVertexColor(1, 0.82, 0)
            place(m.ring, px, py)
            m.text:SetText("")
          else
            m.icon:SetTexture(MEDIA .. "dot")
            m.icon:SetWidth(15) m.icon:SetHeight(15)
            if killed then m.icon:SetVertexColor(0.4, 0.4, 0.4) else m.icon:SetVertexColor(0.9, 0.15, 0.1) end
            m.ring:Hide()
            m.text:SetText(boss.index)
            m.text:ClearAllPoints()
            m.text:SetPoint("CENTER", map, "TOPLEFT", px, -py)
            m.text:Show()
          end
          place(m.icon, px, py)
          local bt = RC:T(boss)
          if M.layout then
            local name = bt.name
            if #name > 20 then name = name:sub(1, 18) .. ".." end
            m.label:SetText(RC:Fix(name))
            if boss == sel then m.label:SetTextColor(1, 0.82, 0)
            elseif killed then m.label:SetTextColor(0.5, 0.5, 0.5)
            else m.label:SetTextColor(1, 1, 1) end
            m.label:ClearAllPoints()
            if px > map:GetWidth() * 0.7 then -- near the right edge: put the name on the left
              m.label:SetPoint("RIGHT", map, "TOPLEFT", px - 10, -py)
            else
              m.label:SetPoint("LEFT", map, "TOPLEFT", px + 10, -py)
            end
            m.label:Show()
          else
            m.label:Hide()
          end
          hover[#hover + 1] = { px = px, py = py, title = boss.index .. ". " .. bt.name,
            body = (killed and L.KILLED or L.ALIVE) .. (pos.manual and "" or ("\n" .. L.POS_LEARNED)),
            kind = "boss", boss = boss }
        end
      end
    end
  end
  for i = b + 1, #bossMarks do
    bossMarks[i].icon:Hide() bossMarks[i].ring:Hide() bossMarks[i].text:Hide() bossMarks[i].label:Hide()
  end

  -- pins
  local p = 0
  local pins = M.mapKey and db.pins[M.mapKey]
  if pins then
    for _, pin in ipairs(pins) do
      local px, py = toPixel(pin.x, pin.y)
      if px then
        p = p + 1
        local pm = getPinMark(p)
        pm.icon:SetTexture(RAID_ICON .. (pin.icon or 1))
        place(pm.icon, px, py)
        local short = pin.text or ""
        if #short > 14 then short = short:sub(1, 12) .. ".." end
        pm.text:SetText(RC:Fix(short))
        pm.text:ClearAllPoints()
        pm.text:SetPoint("TOP", map, "TOPLEFT", px, -py - 7)
        pm.text:Show()
        hover[#hover + 1] = { px = px, py = py, title = pin.text ~= "" and pin.text or L.PIN,
          body = pin.author and (L.PIN_BY .. " " .. pin.author) or nil, kind = "pin", pin = pin }
      end
    end
  end
  for i = p + 1, #pinMarks do pinMarks[i].icon:Hide() pinMarks[i].text:Hide() end
end

local lastRefresh = 0
function RC:UpdateMapPositions()
  if not M:IsShown() then return end
  local px, py = GetPlayerMapPosition("player")
  M.browsing = WorldMapFrame and WorldMapFrame:IsShown() -- positions refer to the browsed zone
  if M.browsing then
    px, py = nil, nil
  elseif not px or (px == 0 and py == 0) then
    px, py = nil, nil
    -- somebody may have moved the world map elsewhere: re-sync (throttled)
    if GetTime() - lastRefresh > 3 then
      lastRefresh = GetTime()
      self:RefreshMapTextures()
    end
  end
  updateView(px, py)
  if px and M.mapKey then
    local ax, ay = toPixel(px, py)
    if ax then
      place(arrow, ax, ay)
      local facing = GetPlayerFacing and GetPlayerFacing()
      if facing then setRotation(arrow, facing - view.rot) end
    else
      arrow:Hide()
    end
  else
    arrow:Hide()
  end
  updateObjects()
end

---------------------------------------------------------------------------
-- hover tooltip (nearest object to the cursor)
---------------------------------------------------------------------------
local function nearestHover(maxDist)
  if not MouseIsOver(map) then return nil end
  local _, _, fx, fy = cursorToMap()
  local best, bestD
  for _, h in ipairs(M.hover) do
    local d = (h.px - fx) ^ 2 + (h.py - fy) ^ 2
    if (not bestD or d < bestD) and (h.kind ~= "unit" or not best or best.kind == "unit") then
      best, bestD = h, d
    end
  end
  if best and bestD <= (maxDist or 10) ^ 2 then return best end
end

local function updateTooltip()
  local h = nearestHover(10)
  if h then
    if GameTooltip:GetOwner() ~= map or M.tipObj ~= h.title then
      GameTooltip:SetOwner(map, "ANCHOR_CURSOR")
      GameTooltip:ClearLines()
      GameTooltip:AddLine(RC:Safe(h.title), 1, 0.82, 0)
      if h.body then GameTooltip:AddLine(RC:Safe(h.body), 1, 1, 1, true) end
      GameTooltip:Show()
      M.tipObj = h.title
    end
  elseif GameTooltip:GetOwner() == map then
    GameTooltip:Hide()
    M.tipObj = nil
  end
end

map:SetScript("OnLeave", function()
  if GameTooltip:GetOwner() == map then GameTooltip:Hide() end
  M.tipObj = nil
end)

---------------------------------------------------------------------------
-- mouse interaction on the map
---------------------------------------------------------------------------
map:SetScript("OnMouseWheel", function(_, delta)
  M.zoom = math.max(1, math.min(4, (M.zoom or 1) + delta * 0.5))
  RaidCompassDB.map.zoom = M.zoom
  view.dirty = true
  RC:UpdateMapPositions()
end)

map:SetScript("OnMouseUp", function(_, button)
  local x, y = cursorToMap()
  if button == "RightButton" then
    RC:OpenMapMenu(x, y)
    return
  end
  if not M.mapKey then return end
  if IsShiftKeyDown() then
    local dialog = StaticPopup_Show("RAIDCOMPASS_PIN", nil, nil, { mapKey = M.mapKey, x = x, y = y })
    if not dialog then RC:AddPin(M.mapKey, x, y, M.pinIcon, "", UnitName("player")) end
  elseif IsControlKeyDown() then
    RC:RemovePinNear(M.mapKey, x, y, 0.04 / (M.zoom or 1))
  else
    local h = nearestHover(12)
    if h and h.kind == "boss" then RC:Select(h.boss.inst.key, h.boss.key, "user") end
  end
end)

StaticPopupDialogs["RAIDCOMPASS_PIN"] = {
  text = "RaidCompass: pin text / tekst pinezki",
  button1 = OKAY,
  button2 = CANCEL,
  hasEditBox = 1,
  maxLetters = 60,
  timeout = 0,
  whileDead = 1,
  hideOnEscape = 1,
  OnShow = function(self)
    _G[self:GetName() .. "EditBox"]:SetText("")
    _G[self:GetName() .. "EditBox"]:SetFocus()
  end,
  OnAccept = function(self, data)
    local text = _G[self:GetName() .. "EditBox"]:GetText() or ""
    RC:AddPin(data.mapKey, data.x, data.y, M.pinIcon, text, UnitName("player"))
  end,
  EditBoxOnEnterPressed = function(self)
    local parent = self:GetParent()
    local data = parent.data
    RC:AddPin(data.mapKey, data.x, data.y, M.pinIcon, self:GetText() or "", UnitName("player"))
    parent:Hide()
  end,
  EditBoxOnEscapePressed = function(self) self:GetParent():Hide() end,
}

---------------------------------------------------------------------------
-- context menu
---------------------------------------------------------------------------
local menuFrame = CreateFrame("Frame", "RaidCompassMapMenu", UIParent, "UIDropDownMenuTemplate")

function RC:OpenMapMenu(x, y)
  local db = RaidCompassDB.map
  local boss = self:SelectedBoss()
  local bname = boss and self:T(boss).name
  local S = function(s) return RC:Safe(s) end
  local iconMenu = {}
  for i = 1, 8 do
    iconMenu[i] = {
      text = "|T" .. RAID_ICON .. i .. ":14|t " .. S(L["ICON_" .. i]),
      checked = (M.pinIcon == i), func = function() M.pinIcon = i end,
    }
  end
  local menu = {
    { text = "RaidCompass", isTitle = true, notCheckable = true },
  }
  if boss and M.mapKey then
    if x then
      menu[#menu + 1] = { text = S(string.format(L.MENU_BOSS_HERE, bname)), notCheckable = true,
        func = function() RC:SetBossPosition(boss, M.mapKey, x, y, true) end }
    end
    menu[#menu + 1] = { text = S(string.format(L.MENU_BOSS_MYPOS, bname)), notCheckable = true,
      func = function()
        local px, py = GetPlayerMapPosition("player")
        if px and px > 0 then RC:SetBossPosition(boss, M.mapKey, px, py, true) end
      end }
    menu[#menu + 1] = { text = S(string.format(L.MENU_BOSS_CLEAR, bname)), notCheckable = true,
      func = function() RC:ClearBossPosition(boss) end }
  end
  if x and M.mapKey then
    menu[#menu + 1] = { text = S(L.MENU_ADD_PIN), notCheckable = true,
      func = function() StaticPopup_Show("RAIDCOMPASS_PIN", nil, nil, { mapKey = M.mapKey, x = x, y = y }) end }
  end
  menu[#menu + 1] = { text = S(L.MENU_PIN_ICON), notCheckable = true, hasArrow = true, menuList = iconMenu }
  menu[#menu + 1] = { text = S(L.MENU_CLEAR_PINS), notCheckable = true,
    func = function() RC:ClearPins(M.mapKey) end }
  menu[#menu + 1] = { text = S(L.MENU_SHARE), notCheckable = true, func = function() RC:ShareMap() end }
  menu[#menu + 1] = { text = S(L.ROUTE_PL), notCheckable = true, func = function() RC:SendRoute("pl") end }
  menu[#menu + 1] = { text = S(L.ROUTE_EN), notCheckable = true, func = function() RC:SendRoute("en") end }
  menu[#menu + 1] = { text = S(L.MENU_LOCK), checked = db.locked, keepShownOnClick = 1,
    func = function() db.locked = not db.locked end }
  menu[#menu + 1] = { text = S(L.MENU_SHOW_RAID), checked = db.showRaid, keepShownOnClick = 1,
    func = function() db.showRaid = not db.showRaid end }
  menu[#menu + 1] = { text = S(L.MENU_SHOW_TIPS), checked = db.showTips, keepShownOnClick = 1,
    func = function() db.showTips = not db.showTips RC:UpdateMapTips() end }
  menu[#menu + 1] = { text = S(L.MENU_ZOOM_RESET), notCheckable = true,
    func = function() M.zoom = 1 db.zoom = 1 view.dirty = true end }
  menu[#menu + 1] = { text = S(L.MENU_ROTATE), checked = db.rotate, keepShownOnClick = 1,
    func = function() db.rotate = not db.rotate RC:LayoutMap() end }
  menu[#menu + 1] = { text = S(L.MENU_ROTATE_ZERO), notCheckable = true,
    func = function() RC:SetEntryFacing(true) end }
  menu[#menu + 1] = { text = S(L.MENU_HELP), notCheckable = true, func = function()
    for _, line in ipairs(L.MAP_HELP_LINES) do RC:Print(RC:Fix(line)) end
  end }
  menu[#menu + 1] = { text = CLOSE, notCheckable = true, func = function() end }
  EasyMenu(menu, menuFrame, "cursor", 0, 0, "MENU")
end

---------------------------------------------------------------------------
-- title, timer and tips
---------------------------------------------------------------------------
function RC:UpdateMapTitle()
  local inst = self:SelectedInstance()
  local boss = self:SelectedBoss()
  local text
  if boss then
    text = boss.index .. "/" .. #boss.inst.bosses .. "  " .. self:T(boss).name
    if self:IsKilled(boss) then text = text .. " |TInterface\\RaidFrame\\ReadyCheck-Ready:14|t" end
  elseif inst then
    text = self:T(inst).name
  else
    text = "RaidCompass"
  end
  title:SetText(text)
  modeBtn:SetText(MODE_LABEL[RaidCompassDB.map.tipMode or "keys"] or "K")
end

local function routeText(s) return "|cffffd100" .. L.ROUTE_BOSS .. ":|r " .. s end

function RC:UpdateMapTips()
  local db = RaidCompassDB.map
  local inst = self:SelectedInstance()
  local boss = self:SelectedBoss()
  local text = ""
  if boss then
    local bt = self:T(boss)
    local mode = db.tipMode or "keys"
    local way = self:BossRoute(boss)
    if mode == "keys" then
      local lines = {}
      for _, s in ipairs(bt.keys) do lines[#lines + 1] = "\226\128\162 " .. s end
      text = table.concat(lines, "\n")
    else
      local label = ({ tank = L.TANK, heal = L.HEAL, dps = L.DPS, lead = L.LEAD })[mode]
      text = "|cffffd100" .. label .. ":|r " .. (bt[mode] or ("|cff9d9d9d" .. L.NO_ROLE_NOTES .. "|r"))
    end
    if way then text = routeText(table.concat(way, " ")) .. "\n" .. text end
  elseif inst then
    local it = self:T(inst)
    local route = self.routes[inst.key]
    local lines = { it.info }
    if route then table.insert(lines, 1, routeText((route[self:Lang()] or route.en)[1])) end
    for _, s in ipairs(it.tips or {}) do lines[#lines + 1] = "\226\128\162 " .. s end
    text = table.concat(lines, "\n")
  end
  tips:SetText(self:Fix(text))
  self:UpdateMapTitle()
  self:LayoutMap()
end

local function updateTimer()
  local enc = RC.encounter
  if enc then
    timerText:SetText("|cffff4040" .. RC:FormatTime(GetTime() - enc.start) .. "|r")
  elseif RC.pullTimers and RC.pullEnd then
    timerText:SetText("|cff40ff40" .. L.PULL .. " " .. math.max(0, math.ceil(RC.pullEnd - GetTime())) .. "|r")
  else
    timerText:SetText("")
  end
end

---------------------------------------------------------------------------
-- update loop
---------------------------------------------------------------------------
local elapsedPos, elapsedMap = 0, 0
M:SetScript("OnUpdate", function(self, elapsed)
  if self.sizing then
    local cx = GetCursorPosition()
    local s = self:GetEffectiveScale()
    RaidCompassDB.map.width = math.floor(math.max(180, math.min(700, self.sizing.w + (cx - self.sizing.x) / s)))
    RC:LayoutMap()
    if not IsMouseButtonDown("LeftButton") then self.sizing = nil end
  end
  elapsedPos = elapsedPos + elapsed
  elapsedMap = elapsedMap + elapsed
  if elapsedPos >= 0.08 then
    elapsedPos = 0
    RC:UpdateMapPositions()
    updateTimer()
    updateTooltip()
  end
  if elapsedMap >= 5 then
    elapsedMap = 0
    if IsInInstance() then RC:RefreshMapTextures() end
  end
end)

M:SetScript("OnShow", function()
  RC:RefreshMapTextures(true)
  RC:UpdateMapTips()
end)

---------------------------------------------------------------------------
-- public API
---------------------------------------------------------------------------
function RC:ShowMap(show)
  RaidCompassDB.map.shown = show and true or false
  if show then M:Show() else M:Hide() end
  self:Fire("MAP_TOGGLED", show)
end

function RC:ToggleMap()
  self:ShowMap(not M:IsShown())
end

local function restorePosition()
  local p = RaidCompassDB.map.point
  M:ClearAllPoints()
  if p then
    M:SetPoint(p[1], UIParent, p[2], p[3], p[4])
  else
    M:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -200, -200)
  end
end

function RC:ResetPositions()
  RaidCompassDB.map.point = nil
  RaidCompassDB.map.scale = 1
  restorePosition()
  self:LayoutMap()
  if self.guideFrame then
    self.guideFrame:ClearAllPoints()
    self.guideFrame:SetPoint("CENTER")
  end
end

RC:On("DB_READY", function()
  M.zoom = RaidCompassDB.map.zoom or 1
  restorePosition()
  RC:LayoutMap()
end)

RC:On("LOGIN", function()
  if RaidCompassDB.map.shown then M:Show() end
end)

RC:On("SELECTION_CHANGED", function()
  RC:UpdateMapTips()
  RC:RefreshMapTextures() -- the schematic follows the selected instance
end)
RC:On("LANG_CHANGED", function() RC:UpdateMapTips() end)
RC:On("KILLS_CHANGED", function() RC:UpdateMapTitle() end)
RC:On("MAPDATA_CHANGED", function() RC:UpdateMapPositions() end)
RC:On("OPTIONS_CHANGED", function() RC:UpdateMapTips() end)
M.debug = { tiles = tiles, rawPixel = rawPixel, cursorToMap = cursorToMap, view = view, floor = floorDots, path = pathDots }

RC:On("INSTANCE_CHANGED", function() RC:RefreshMapTextures(true) end)
RC:On("ENTRY_FACING_CHANGED", function() view.dirty = true RC:UpdateMapPositions() end)

for _, ev in ipairs({ "ZONE_CHANGED", "ZONE_CHANGED_INDOORS", "ZONE_CHANGED_NEW_AREA", "PLAYER_ENTERING_WORLD" }) do
  RC:RegisterEvent(ev, function() RC:RefreshMapTextures() end)
end

-- when the big world map closes, point the map API back at our zone
if WorldMapFrame then
  WorldMapFrame:HookScript("OnHide", function() RC:After(0.1, function() RC:RefreshMapTextures() end) end)
end
