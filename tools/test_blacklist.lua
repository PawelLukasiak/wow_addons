-- Offline test of PartyBlacklist with a stubbed WoW 3.3.5 API.
-- Usage (repo root): lua tools/test_blacklist.lua
local failures = 0
local function check(cond, msg)
  if not cond then failures = failures + 1 end
  print((cond and "  ok   " or "  FAIL ") .. msg)
end

local now, frames = 1000, {}
GetTime = function() return now end
time, date, tinsert = os.time, os.date, table.insert
strtrim = function(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end

local Widget = {}
Widget.__index = function(_, k)
  return Widget[k] or (k:match("^[A-Z]") and function() end) or nil
end
function Widget:SetScript(k, f) self.scripts[k] = f end
function Widget:Show() local was = self.shown; self.shown = true if not was and self.scripts.OnShow then self.scripts.OnShow(self) end end
function Widget:Hide() self.shown = false end
function Widget:IsShown() return self.shown end
function Widget:SetText(t) self.text = t end
function Widget:GetText() return self.text or "" end
function Widget:SetChecked(v) self.checked = v end
function Widget:GetChecked() return self.checked and 1 or nil end
function Widget:GetFrameLevel() return 1 end
CreateFrame = function(_, name)
  local w = setmetatable({ scripts = {}, shown = true }, Widget)
  frames[#frames + 1] = w
  if name then _G[name] = w end
  return w
end
Widget.CreateFontString = function() return CreateFrame() end
UIParent, GameTooltip, GameTooltipTextLeft2, RaidWarningFrame = CreateFrame(), CreateFrame(), CreateFrame(), CreateFrame()
UISpecialFrames, SlashCmdList, ChatTypeInfo = {}, {}, { RAID_WARNING = {} }
FauxScrollFrame_Update = function() end
FauxScrollFrame_GetOffset = function() return 0 end
local log, sent, notices = {}, {}, 0
DEFAULT_CHAT_FRAME = { AddMessage = function(_, m) log[#log + 1] = m end }
RaidNotice_AddMessage = function() notices = notices + 1 end
PlaySound = function() end
SendChatMessage = function(m, ch)
  assert(#m <= 255 and not m:find("[|%c]"), "bad chat message: " .. m)
  sent[#sent + 1] = ch .. ": " .. m
end
GetAddOnMetadata = function() return "test" end
GetRealmName = function() return "Test Realm" end
UNKNOWNOBJECT = "Unknown"

local party, raid, target = {}, {}, nil
GetNumPartyMembers = function() return #party end
GetNumRaidMembers = function() return #raid end
UnitName = function(u)
  if u == "player" then return "Tester" end
  if u == "target" then return target end
  local kind, i = u:match("^(%a+)(%d+)$")
  local m = (kind == "raid" and raid or party)[tonumber(i)]
  if type(m) == "table" then return m[1], m[2] end
  return m
end
UnitIsPlayer = function() return target ~= nil end
UnitIsUnit = function(a, b) return UnitName(a) == UnitName(b) end

for line in io.open("PartyBlacklist/PartyBlacklist.toc"):read("*a"):gmatch("[^\r\n]+") do
  if line:match("%.lua$") then assert(loadfile("PartyBlacklist/" .. line))() end
end
local PB = PartyBlacklist
local function fire(e, a) PartyBlacklistEventFrame.scripts.OnEvent(PartyBlacklistEventFrame, e, a) end
local function advance(s)
  for _ = 1, s * 10 do
    now = now + 0.1
    for _, f in ipairs(frames) do if f.shown and f.scripts.OnUpdate then f.scripts.OnUpdate(f, 0.1) end end
  end
end
local function roster(p, r) party, raid = p, r or {}; fire("PARTY_MEMBERS_CHANGED"); advance(2) end
local function bl(m) SlashCmdList.PARTYBLACKLIST(m) end
local function count() local n = #sent; sent = {}; return n end

fire("ADDON_LOADED", "PartyBlacklist"); fire("PLAYER_LOGIN"); fire("PLAYER_ENTERING_WORLD"); advance(6)

bl("add jANEK ninja loot")
roster({ "Ola" })
check(count() == 0, "no shout for a clean party")
roster({ "Ola", "Janek" })
check(#sent == 1 and sent[1]:find("PARTY: ", 1, true) and sent[1]:find("Janek JEST NA MOJEJ CZARNEJ LIŚCIE", 1, true)
  and sent[1]:find("ninja loot", 1, true), "shouts on /p with the reason: " .. tostring(sent[1]))
count()
roster({ "Ola", "Janek", "Ewa" })
check(count() == 0, "no repeat while still in the party")
party = {}; fire("PLAYER_ENTERING_WORLD"); fire("PARTY_MEMBERS_CHANGED"); advance(2)
party = { "Ola", "Janek" }; advance(5)
check(count() == 0, "no repeat after a loading screen or /reload")
roster({ "Ola" }); roster({ "Ola", "Janek" })
check(count() == 1, "shouts again after leaving and coming back")

roster({ "Unknown" }); party = { "Janek" }; advance(3)
check(count() == 0, "unknown name does not reset the announcement")
roster({}); roster({ "Unknown" })
check(count() == 0, "waits for an unknown name")
party = { "Janek" }; advance(2)
check(count() == 1, "shouts once the name arrives")

roster({}); notices = 0
roster({ "Janek" }, { "Tester", "Janek" })
check(count() == 0 and notices == 1, "raid: private warning only")

roster({}); roster({ "Zenek" }); target = "Zenek"
bl("cel afk caly loch")
check(PartyBlacklistDB.list["zenek-test realm"].reason == "afk caly loch", "adds the target with a reason")
roster({ "Zenek", "Ola" })
check(count() == 0, "no shout about someone added mid-run")
roster({}); roster({ "Zenek" })
check(count() == 1, "shouts in the next group")

roster({ { "Janek", "Other" } })
check(count() == 0, "same name from another realm is a different player")
bl("add Janek-Other x"); roster({}); roster({ { "Janek", "Other" } })
check(count() == 1, "other realm entry matches")

bl("add Łukasz " .. ("|cffff0000|Hitem:1|h[Młot]|h|r ż"):rep(30))
roster({}); roster({ "Łukasz" })
check(count() == 1, "long reason with links is sent safely")
bl("add Örn x"); check(PartyBlacklistDB.list["örn-test realm"] ~= nil, "accented names fold case")

bl("shout"); roster({}); notices = 0; roster({ "Janek" })
check(count() == 0 and notices == 1, "shout off: private warning only")
bl("shout"); bl("reason"); roster({}); roster({ "Janek" })
check(#sent == 1 and not sent[1]:find("ninja"), "reason can be hidden"); count()

local n = #PB:Sorted()
bl("add Tester x"); target = nil; bl("add"); bl("add 123")
check(#PB:Sorted() == n, "rejects self, no target and bad names")
bl("add Janek"); check(PartyBlacklistDB.list["janek-test realm"].reason == "ninja loot", "re-adding keeps the reason")

bl(""); check(PartyBlacklistWindow.shown, "window opens")
PartyBlacklistNameBox:SetText("Gosia"); PartyBlacklistReasonBox:SetText("kradnie")
PartyBlacklistReasonBox.scripts.OnEnterPressed()
check(PartyBlacklistDB.list["gosia-test realm"].reason == "kradnie", "window saves an entry")
bl("del gosia"); check(not PartyBlacklistDB.list["gosia-test realm"], "removes an entry")
bl("list"); bl("test"); bl("help"); bl("lang en")
for k in pairs(PB.Locales.en) do assert(PB.Locales.pl[k], "missing PL: " .. k) end
check(PB:BuildMessage({ name = "A", reason = "" }):find("BLACKLIST", 1, true), "English message")
bl("")

print(failures == 0 and "ALL TESTS PASSED" or failures .. " FAILED")
os.exit(failures == 0 and 0 or 1)
