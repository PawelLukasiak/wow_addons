-- Validates RaidCompass data files outside the game.
-- Usage: lua tools/validate.lua                       (all Data files from the TOC)
--        lua tools/validate.lua Data/TBC/Karazhan.lua  (only the given files, paths relative to RaidCompass/)
local root = "RaidCompass/"
local errors, warnings = 0, 0
local function err(msg) errors = errors + 1; print("ERROR: " .. msg) end
local function warn(msg) warnings = warnings + 1; print("WARN:  " .. msg) end

RaidCompass = { instances = {} }
function RaidCompass:RegisterInstance(def) table.insert(self.instances, def) end

-- read TOC to get data files in load order
local toc = io.open(root .. "RaidCompass.toc"):read("*a")
local files = {}
for line in toc:gmatch("[^\r\n]+") do
  if line:match("^Data[\\/].+%.lua$") then table.insert(files, (line:gsub("\\", "/"))) end
end
if arg and #arg > 0 then
  files = {}
  for i = 1, #arg do files[i] = (arg[i]:gsub("^RaidCompass/", "")) end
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

print(string.format("%d instances, %d bosses, %d errors, %d warnings",
  #RaidCompass.instances, total, errors, warnings))
os.exit(errors == 0 and 0 or 1)
