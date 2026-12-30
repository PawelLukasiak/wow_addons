-- Validates RaidCompass data files outside the game.
-- Usage: lua tools/validate.lua                       (all Data files from the TOC)
--        lua tools/validate.lua Data/TBC/Karazhan.lua  (only the given files, paths relative to RaidCompass/)
local root = "RaidCompass/"
local errors, warnings = 0, 0
local function err(msg) errors = errors + 1; print("ERROR: " .. msg) end
local function warn(msg) warnings = warnings + 1; print("WARN:  " .. msg) end

RaidCompass = { instances = {}, layouts = {}, routes = {} }
function RaidCompass:RegisterInstance(def) table.insert(self.instances, def) end
local layoutOrder = {}
function RaidCompass:RegisterLayout(key, def)
  if self.layouts[key] then print("ERROR: duplicate layout " .. key) end
  self.layouts[key] = def
  layoutOrder[#layoutOrder + 1] = key
end

-- read TOC to get data files in load order
local toc = io.open(root .. "RaidCompass.toc"):read("*a")
local files = {}
for line in toc:gmatch("[^\r\n]+") do
  if line:match("^Data[\\/].+%.lua$") or line:match("^Layouts[\\/].+%.lua$") then
    table.insert(files, (line:gsub("\\", "/")))
  end
end
if arg and #arg > 0 then
  -- Data files given: check only those. Layout files given: check them against all instances.
  local onlyLayouts = true
  for i = 1, #arg do if not arg[i]:gsub("^RaidCompass/", ""):match("^Layouts/") then onlyLayouts = false end end
  local given = {}
  for i = 1, #arg do given[i] = (arg[i]:gsub("^RaidCompass/", "")) end
  if onlyLayouts then
    local keep = {}
    for _, f in ipairs(files) do if f:match("^Data/") then keep[#keep + 1] = f end end
    for _, f in ipairs(given) do
      local dup = false
      for _, k in ipairs(keep) do if k == f then dup = true end end
      if not dup then keep[#keep + 1] = f end
    end
    files = keep
  else
    files = given
  end
end

local CATS = { classic_d = true, classic_r = true, tbc_d = true, tbc_r = true, wotlk_d = true, wotlk_r = true }

for _, f in ipairs(files) do
  local chunk, e = loadfile(root .. f)
  if not chunk then err(e) else
    local ok, e2 = pcall(chunk)
    if not ok then err(f .. ": " .. tostring(e2)) end
  end
end

local function checkStr(v, what, maxLen)
  if type(v) ~= "string" or v == "" then err(what .. " missing") return end
  if maxLen and #v > maxLen then warn(what .. " too long (" .. #v .. ")") end
end

local function checkList(v, what, minN, maxN, itemMax, strict)
  if type(v) ~= "table" then err(what .. " missing") return end
  if #v < minN or #v > maxN then warn(what .. " has " .. #v .. " items (expected " .. minN .. "-" .. maxN .. ")") end
  for i, s in ipairs(v) do
    checkStr(s, what .. "[" .. i .. "]", itemMax)
    if strict and type(s) == "string" then
      if s:find("|", 1, true) then err(what .. "[" .. i .. "] contains '|'") end
      if s:find("\n", 1, true) then err(what .. "[" .. i .. "] contains newline") end
    end
  end
end

local instKeys, total, npcSeen = {}, 0, {}
for _, inst in ipairs(RaidCompass.instances) do
  local ik = inst.key or "?"
  if instKeys[ik] then err("duplicate instance key " .. ik) end
  instKeys[ik] = true
  if type(inst.maps) ~= "table" then err(ik .. ".maps missing") end
  if type(inst.zones) ~= "table" or #inst.zones == 0 then err(ik .. ".zones missing") end
  if not CATS[inst.cat or ""] then err(ik .. ".cat missing or invalid (" .. tostring(inst.cat) .. ")") end
  if inst.level ~= nil and type(inst.level) ~= "string" then err(ik .. ".level must be a string") end
  if type(inst.order) ~= "number" then err(ik .. ".order missing") end
  local dungeon = type(inst.cat) == "string" and inst.cat:sub(-2) == "_d"
  for _, lang in ipairs({ "en", "pl" }) do
    local t = inst[lang]
    if type(t) ~= "table" then err(ik .. "." .. lang .. " missing") else
      checkStr(t.name, ik .. "." .. lang .. ".name")
      checkStr(t.info, ik .. "." .. lang .. ".info")
      checkList(t.tips, ik .. "." .. lang .. ".tips", 2, 8, 400)
      checkList(t.trivia, ik .. "." .. lang .. ".trivia", 3, 8, 400)
    end
  end
  local bossKeys = {}
  for bi, b in ipairs(inst.bosses or {}) do
    total = total + 1
    local bk = ik .. "." .. (b.key or ("#" .. bi))
    if not b.key then err(bk .. " key missing") end
    if bossKeys[b.key or bi] then err("duplicate boss key " .. bk) end
    bossKeys[b.key or bi] = true
    if type(b.npc) ~= "table" then err(bk .. ".npc missing") else
      for _, id in ipairs(b.npc) do
        if type(id) ~= "number" then err(bk .. ".npc non-number")
        else
          if npcSeen[id] and npcSeen[id] ~= bk then warn(bk .. " npc " .. id .. " also used by " .. npcSeen[id]) end
          npcSeen[id] = bk
        end
      end
    end
    for _, lang in ipairs({ "en", "pl" }) do
      local t = b[lang]
      if type(t) ~= "table" then err(bk .. "." .. lang .. " missing") else
        local p = bk .. "." .. lang
        checkStr(t.name, p .. ".name")
        checkList(t.keys, p .. ".keys", dungeon and 2 or 3, 6, 200, true)
        for _, f in ipairs({ "tank", "heal", "dps" }) do
          if not dungeon or t[f] ~= nil then checkStr(t[f], p .. "." .. f) end
        end
        checkStr(t.lead, p .. ".lead")
        if t.hard ~= nil then checkStr(t.hard, p .. ".hard") end
        if t.trivia ~= nil then checkList(t.trivia, p .. ".trivia", 1, 5, 400) end
      end
    end
  end
  if #(inst.bosses or {}) == 0 then err(ik .. " has no bosses") end
end

-- schematic layouts (for instances without a map in the 3.3.5a client)
local byKey = {}
for _, inst in ipairs(RaidCompass.instances) do byKey[inst.key] = inst end
local function coord(v) return type(v) == "number" and v >= 0 and v <= 1 end
for _, key in ipairs(layoutOrder) do
  local lay, inst = RaidCompass.layouts[key], byKey[key]
  local p = "layout " .. key
  if not inst then err(p .. ": no instance with this key") else
    if type(lay.nodes) ~= "table" then err(p .. ".nodes missing") lay.nodes = {} end
    local bossNode = {}
    for id, n in pairs(lay.nodes) do
      if type(id) ~= "string" then err(p .. ": node id must be a string") end
      if not coord(n.x) or not coord(n.y) then err(p .. ".nodes." .. tostring(id) .. " x/y must be 0..1") end
      if n.boss then
        local found = false
        for _, b in ipairs(inst.bosses) do if b.key == n.boss then found = true end end
        if not found then err(p .. ".nodes." .. id .. ": unknown boss " .. n.boss) end
        if bossNode[n.boss] then err(p .. ": boss " .. n.boss .. " placed twice") end
        bossNode[n.boss] = true
      end
      if n.kind and n.kind ~= "entrance" and n.kind ~= "portal" and n.kind ~= "stairs" then
        err(p .. ".nodes." .. id .. ": kind must be entrance, portal or stairs")
      end
      if (n.en == nil) ~= (n.pl == nil) then err(p .. ".nodes." .. id .. ": give both en and pl or neither") end
    end
    for _, b in ipairs(inst.bosses) do
      if not bossNode[b.key] then err(p .. ": boss " .. b.key .. " has no node") end
    end
    local hasEntrance = false
    for _, n in pairs(lay.nodes) do if n.kind == "entrance" then hasEntrance = true end end
    if not hasEntrance then err(p .. ": no entrance node") end
    for _, f in ipairs({ "facing", "radius", "dot" }) do
      if type(lay[f]) ~= "number" then err(p .. "." .. f .. " must be a number") end
    end
    local function line(name, list, min)
      if type(list) ~= "table" or #list < min or #list % 2 ~= 0 then err(p .. "." .. name .. " needs x,y pairs") return end
      for i = 1, #list, 2 do
        if list[i] < -5 or list[i] > 1007 or list[i + 1] < -5 or list[i + 1] > 673 then
          err(p .. "." .. name .. ": point outside the 1002x668 canvas") return
        end
      end
    end
    line("floor", lay.floor, 20)
    for _, b in ipairs(inst.bosses) do line("route." .. b.key, (lay.route or {})[b.key], 4) end
    for i, l in ipairs(lay.labels or {}) do
      if not coord(l.x) or not coord(l.y) or type(l.en) ~= "string" or type(l.pl) ~= "string" then
        err(p .. ".labels[" .. i .. "] needs x, y (0..1), en, pl")
      end
    end
  end
end

-- routes (posted on /p, one chat line per step); only on a full run
if not (arg and #arg > 0) then
  local chunk, e = loadfile(root .. "Routes.lua")
  if not chunk then err(e) else chunk() end
  for key in pairs(RaidCompass.routes) do
    if not byKey[key] then err("route " .. key .. ": no instance with this key") end
  end
  for key in pairs(byKey) do
    local r = RaidCompass.routes[key]
    if not r then err("route " .. key .. " missing") else
      for _, lang in ipairs({ "pl", "en" }) do checkList(r[lang], "route " .. key .. "." .. lang, 3, 10, 240, true) end
      if type(r.pl) == "table" and type(r.en) == "table" and #r.pl ~= #r.en then
        err("route " .. key .. ": pl and en have a different number of steps")
      end
      for boss, step in pairs(r.at or {}) do
        local known = false
        for _, b in ipairs(byKey[key].bosses or {}) do if b.key == boss then known = true end end
        if not known or not r.en[step] then err("route " .. key .. ".at." .. tostring(boss) .. ": unknown boss or step") end
      end
    end
  end
end

print(string.format("%d instances, %d bosses, %d layouts, %d errors, %d warnings",
  #RaidCompass.instances, total, #layoutOrder, errors, warnings))
os.exit(errors == 0 and 0 or 1)
