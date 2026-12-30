-- instance data -> json: key,maps,order of bosses along the route
RaidCompass={instances={},layouts={},routes={},L={}} local RC=RaidCompass
function RC:RegisterInstance(d) table.insert(self.instances,d) end
function RC:RegisterLayout(k,d) self.layouts[k]=d end
function RC:Lang() return "en" end
for l in io.lines("RaidCompass/RaidCompass.toc") do l=l:gsub("\r",""):gsub("\\","/") if l:match("^Data/.+lua$") or l:match("^Layouts/.+lua$") or l=="Routes.lua" then dofile("RaidCompass/"..l) end end
local src=io.open("RaidCompass/Tools.lua"):read("*a")
load("local RC=RaidCompass\n"..src:sub(src:find("local TITLES",1,true),src:find("local ROUTE_COOLDOWN",1,true)-1))()
local function q(s) return string.format("%q",s):gsub("\\\n","\\n") end
print("[") local first=true
for _,i in ipairs(RC.instances) do if RC.layouts[i.key] then
 local bs={} for n,b in ipairs(i.bosses) do b.inst=i local s=RC:FindRouteStep(i,b)
  local t=RC.routes[i.key].en[s] local pos=t:find(b.en.name,1,true) or 500
  local ids={} for _,x in ipairs(b.npc or {}) do ids[#ids+1]=x end
  bs[#bs+1]=string.format('{"key":%s,"name":%s,"npc":[%s],"ord":%d,"idx":%d}',q(b.key),q(b.en.name),table.concat(ids,","),s*1000+pos,n) end
 print((first and "" or ",")..string.format('{"key":%s,"name":%s,"zones":[%s],"bosses":[%s]}',q(i.key),q(i.en.name),q((i.zones or {})[1] or ""),table.concat(bs,","))) first=false
end end print("]")
