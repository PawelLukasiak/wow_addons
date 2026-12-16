-- RaidCompass: addon-to-addon sync (leader selection, map pins, boss positions)
local RC = RaidCompass
local L = RC.L
local PREFIX = RC.PREFIX

local function channel()
  if GetNumRaidMembers() > 0 then return "RAID" end
  if GetNumPartyMembers() > 0 then return "PARTY" end
end

function RC:SyncSend(msg)
  local ch = channel()
  if ch then SendAddonMessage(PREFIX, msg, ch) end
end

-- is `sender` the leader or an assistant of our group?
local function isAuthority(sender)
  local n = GetNumRaidMembers()
  if n > 0 then
    for i = 1, n do
      local name, rank = GetRaidRosterInfo(i)
      if name == sender then return rank and rank >= 1 end
    end
    return false
  end
  for i = 1, GetNumPartyMembers() do
    if UnitName("party" .. i) == sender then
      return UnitIsPartyLeader("party" .. i) and true or false
    end
  end
  return false
end

local function clean(s)
  return (tostring(s or ""):gsub("\t", " "):gsub("|", "/"))
end

---------------------------------------------------------------------------
-- outgoing
---------------------------------------------------------------------------
RC:On("SELECTION_CHANGED", function(instKey, bossKey, source)
  if source ~= "user" or not RaidCompassDB.syncSend then return end
  if not RC:InGroup() or not RC:IsLeaderOrAssist() then return end
  RC:SyncSend("SEL\t" .. instKey .. "\t" .. (bossKey or ""))
end)

function RC:SyncPin(mapKey, pin)
  if not self:InGroup() or not self:IsLeaderOrAssist() then return end
  self:SyncSend(string.format("PIN\t%s\t%.4f\t%.4f\t%d\t%s", mapKey, pin.x, pin.y, pin.icon or 1,
    clean(pin.text):sub(1, 120)))
end

function RC:SyncClearPins(mapKey)
  if not mapKey or not self:InGroup() or not self:IsLeaderOrAssist() then return end
  self:SyncSend("PCLR\t" .. mapKey)
end

-- share all pins and boss positions of the current map with the group
function RC:ShareMap()
  if not self:InGroup() then self:Print(L.NOT_IN_GROUP) return end
  if not self:IsLeaderOrAssist() then self:Print(L.NEED_LEAD) return end
  local mapKey = self:CurrentMapKey()
  if not mapKey then return end
  local count = 0
  self:SyncSend("PCLR\t" .. mapKey)
  for _, p in ipairs(RaidCompassDB.pins[mapKey] or {}) do
    self:SyncPin(mapKey, p)
    count = count + 1
  end
  for id, pos in pairs(RaidCompassDB.bossPos[mapKey] or {}) do
    local inst, bossKey = id:match("^([^:]+):(.+)$")
    if inst then
      self:SyncSend(string.format("BPOS\t%s\t%s\t%s\t%.4f\t%.4f", inst, bossKey, mapKey, pos.x, pos.y))
      count = count + 1
    end
  end
  self:Print(L.MAP_SHARED, count)
end

---------------------------------------------------------------------------
-- incoming
---------------------------------------------------------------------------
RC:RegisterEvent("CHAT_MSG_ADDON", function(_, prefix, msg, _, sender)
  if prefix ~= PREFIX or sender == UnitName("player") then return end
  if not RaidCompassDB.syncAccept or not isAuthority(sender) then return end
  local cmd, a, b, c, d, e = strsplit("\t", msg)
  if cmd == "SEL" then
    if RC.instByKey[a] then
      RC:Select(a, (b ~= "" and b) or nil, "sync")
    end
  elseif cmd == "PIN" then
    local x, y = tonumber(b), tonumber(c)
    if a and x and y then RC:AddPin(a, x, y, tonumber(d) or 1, e or "", sender, true) end
  elseif cmd == "PCLR" then
    if a then RC:ClearPins(a, true) end
  elseif cmd == "BPOS" then
    local boss = RC:GetBoss(a, b)
    local x, y = tonumber(d), tonumber(e)
    if boss and c and x and y then RC:SetBossPosition(boss, c, x, y, true) end
  end
end)
