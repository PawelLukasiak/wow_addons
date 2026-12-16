-- Dumps instances + schematic layouts as plain lines for tools/preview_layouts.py
-- Usage (repo root): lua tools/dump_layouts.lua
local root = "RaidCompass/"
RaidCompass = { instances = {}, layouts = {} }
function RaidCompass:RegisterInstance(def) table.insert(self.instances, def) end
function RaidCompass:RegisterLayout(key, def) self.layouts[key] = def end
local toc = io.open(root .. "RaidCompass.toc"):read("*a")
for line in toc:gmatch("[^\r\n]+") do
  if line:match("^Data[\\/].+%.lua$") or line:match("^Layouts[\\/].+%.lua$") then
    dofile(root .. line:gsub("\\", "/"))
  end
end
for i = 1, #arg do dofile(arg[i]) end -- extra layout files not yet in the TOC
for _, inst in ipairs(RaidCompass.instances) do
  local lay = RaidCompass.layouts[inst.key]
  if lay then
    print("INST\t" .. inst.key .. "\t" .. inst.en.name)
    local index = {}
    for i, b in ipairs(inst.bosses) do index[b.key] = i .. ". " .. b.en.name end
    for id, n in pairs(lay.nodes) do
      print(table.concat({ "NODE", id, n.x, n.y, n.kind or "", n.boss and index[n.boss] or "", n.en or "" }, "\t"))
    end
    for _, p in ipairs(lay.paths or {}) do print("PATH\t" .. table.concat(p, "\t")) end
    for _, l in ipairs(lay.labels or {}) do print(table.concat({ "LABEL", l.x, l.y, l.en }, "\t")) end
  end
end
