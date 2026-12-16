-- RaidCompass layouts: Classic and TBC raids (approximate schematics)
local RC = RaidCompass

local function B(x, y, key) return { x = x, y = y, boss = key } end
local function W(x, y) return { x = x, y = y } end

-- Molten Core: loop of tunnels around the lava lake, Majordomo and Ragnaros in the middle
RC:RegisterLayout("MC", {
  nodes = {
    entrance  = { x = 0.10, y = 0.10, kind = "entrance" },
    w1        = W(0.18, 0.22),
    lucifron  = B(0.30, 0.22, "lucifron"),
    magmadar  = B(0.45, 0.12, "magmadar"),
    w2        = W(0.62, 0.14),
    gehennas  = B(0.78, 0.18, "gehennas"),
    w3        = W(0.88, 0.35),
    garr      = B(0.88, 0.55, "garr"),
    shazzrah  = B(0.80, 0.75, "shazzrah"),
    geddon    = B(0.62, 0.88, "geddon"),
    w4        = W(0.45, 0.90),
    golemagg  = B(0.28, 0.85, "golemagg"),
    sulfuron  = B(0.12, 0.65, "sulfuron"),
    w5        = W(0.15, 0.45),
    w6        = W(0.32, 0.50),
    majordomo = B(0.45, 0.52, "majordomo"),
    ragnaros  = B(0.62, 0.50, "ragnaros"),
  },
  paths = {
    { "entrance", "w1", "lucifron", "magmadar", "w2", "gehennas", "w3", "garr",
      "shazzrah", "geddon", "w4", "golemagg", "sulfuron", "w5", "w1" },
    { "w5", "w6", "majordomo", "ragnaros" },
  },
  labels = {
    { x = 0.52, y = 0.35, en = "Lava lake", pl = "Jezioro lawy" },
    { x = 0.64, y = 0.62, en = "Ragnaros' Lair", pl = "Leże Ragnarosa" },
  },
})

-- Blackwing Lair: climbing path from the orb through the labs to Nefarian's throne
RC:RegisterLayout("BWL", {
  nodes = {
    entrance    = { x = 0.08, y = 0.88, kind = "entrance" },
    razorgore   = B(0.20, 0.78, "razorgore"),
    w1          = W(0.30, 0.68),
    vaelastrasz = B(0.38, 0.80, "vaelastrasz"),
    w2          = W(0.50, 0.76),
    w3          = W(0.58, 0.62),
    broodlord   = B(0.70, 0.62, "broodlord"),
    w4          = W(0.82, 0.52),
    firemaw     = B(0.75, 0.38, "firemaw"),
    ebonroc     = B(0.62, 0.32, "ebonroc"),
    flamegor    = B(0.50, 0.38, "flamegor"),
    w5          = W(0.40, 0.30),
    chromaggus  = B(0.30, 0.20, "chromaggus"),
    nefarian    = B(0.62, 0.12, "nefarian"),
    up          = { x = 0.45, y = 0.14, kind = "stairs", en = "Ramp up", pl = "Rampa w górę" },
  },
  paths = {
    { "entrance", "razorgore", "w1", "vaelastrasz", "w2", "w3", "broodlord", "w4",
      "firemaw", "ebonroc", "flamegor", "w5", "chromaggus", "up", "nefarian" },
  },
  labels = {
    { x = 0.55, y = 0.88, en = "Suppression room", pl = "Sala tłumienia" },
    { x = 0.18, y = 0.62, en = "Dragonmaw garrison", pl = "Garnizon" },
    { x = 0.80, y = 0.10, en = "Nefarian's lair", pl = "Leże Nefariana" },
  },
})

-- Zul'Gurub: jungle ring of temples around Hakkar's altar
RC:RegisterLayout("ZG", {
  nodes = {
    entrance  = { x = 0.08, y = 0.12, kind = "entrance" },
    w1        = W(0.22, 0.18),
    jeklik    = B(0.40, 0.10, "jeklik"),
    w2        = W(0.30, 0.32),
    venoxis   = B(0.42, 0.32, "venoxis"),
    w3        = W(0.55, 0.30),
    marli     = B(0.70, 0.20, "marli"),
    w4        = W(0.65, 0.45),
    thekal    = B(0.80, 0.42, "thekal"),
    arlokk    = B(0.88, 0.62, "arlokk"),
    w5        = W(0.22, 0.48),
    mandokir  = B(0.15, 0.62, "mandokir"),
    jindo     = B(0.10, 0.82, "jindo"),
    w6        = W(0.35, 0.65),
    gahzranka = B(0.35, 0.82, "gahzranka"),
    edge      = B(0.62, 0.88, "edge"),
    w7        = W(0.55, 0.58),
    hakkar    = B(0.55, 0.70, "hakkar"),
  },
  paths = {
    { "entrance", "w1", "jeklik" },
    { "w1", "w2", "venoxis", "w3", "marli" },
    { "w3", "w4", "thekal", "arlokk" },
    { "w2", "w5", "mandokir", "jindo" },
    { "w5", "w6", "gahzranka", "edge" },
    { "w4", "w7", "hakkar" },
  },
  labels = {
    { x = 0.25, y = 0.90, en = "Pool of Pain", pl = "Staw Bólu" },
    { x = 0.75, y = 0.78, en = "Edge of Madness", pl = "Krawędź Szaleństwa" },
    { x = 0.62, y = 0.62, en = "Altar of Hakkar", pl = "Ołtarz Hakkara" },
  },
})

-- Ruins of Ahn'Qiraj: open ruins, Rajaxx's field in the middle, Ossirian at the far end
RC:RegisterLayout("AQ20", {
  nodes = {
    entrance  = { x = 0.08, y = 0.15, kind = "entrance" },
    kurinnaxx = B(0.20, 0.25, "kurinnaxx"),
    w1        = W(0.32, 0.40),
    rajaxx    = B(0.45, 0.48, "rajaxx"),
    w2        = W(0.58, 0.40),
    moam      = B(0.82, 0.25, "moam"),
    ayamiss   = B(0.55, 0.15, "ayamiss"),
    w3        = W(0.55, 0.65),
    buru      = B(0.40, 0.82, "buru"),
    w4        = W(0.72, 0.70),
    ossirian  = B(0.88, 0.82, "ossirian"),
  },
  paths = {
    { "entrance", "kurinnaxx", "w1", "rajaxx", "w2", "moam" },
    { "w2", "ayamiss" },
    { "rajaxx", "w3", "buru" },
    { "w3", "w4", "ossirian" },
  },
  labels = {
    { x = 0.62, y = 0.08, en = "Hatchery", pl = "Wylęgarnia" },
    { x = 0.32, y = 0.92, en = "Watery pit", pl = "Wodny dół" },
    { x = 0.80, y = 0.92, en = "Crystal pylons", pl = "Kryształowe pylony" },
  },
})

-- Temple of Ahn'Qiraj: descending hive tunnels, C'Thun's chamber at the bottom
RC:RegisterLayout("AQ40", {
  nodes = {
    entrance = { x = 0.08, y = 0.12, kind = "entrance" },
    skeram   = B(0.22, 0.15, "skeram"),
    w1       = W(0.32, 0.25),
    bugtrio  = B(0.15, 0.38, "bugtrio"),
    sartura  = B(0.45, 0.25, "sartura"),
    w2       = W(0.58, 0.18),
    fankriss = B(0.72, 0.15, "fankriss"),
    w3       = W(0.82, 0.28),
    viscidus = B(0.90, 0.15, "viscidus"),
    huhuran  = B(0.80, 0.45, "huhuran"),
    w4       = W(0.70, 0.55),
    twinemps = B(0.58, 0.60, "twinemps"),
    w5       = W(0.45, 0.62),
    ouro     = B(0.30, 0.62, "ouro"),
    down     = { x = 0.55, y = 0.75, kind = "stairs", en = "Tunnel down", pl = "Tunel w dół" },
    cthun    = B(0.55, 0.88, "cthun"),
  },
  paths = {
    { "entrance", "skeram", "w1", "sartura", "w2", "fankriss", "w3", "huhuran",
      "w4", "twinemps", "down", "cthun" },
    { "w1", "bugtrio" },
    { "w3", "viscidus" },
    { "twinemps", "w5", "ouro" },
  },
  labels = {
    { x = 0.22, y = 0.75, en = "Ouro's lair", pl = "Leże Ouro" },
    { x = 0.72, y = 0.66, en = "Twins' temple", pl = "Świątynia bliźniaków" },
    { x = 0.78, y = 0.88, en = "C'Thun's chamber", pl = "Komnata C'Thuna" },
  },
})

-- Karazhan: tower flattened bottom to top, stables outside on the left
RC:RegisterLayout("KARA", {
  nodes = {
    entrance    = { x = 0.10, y = 0.90, kind = "entrance" },
    attumen     = B(0.08, 0.70, "attumen"),
    w1          = W(0.25, 0.85),
    moroes      = B(0.35, 0.75, "moroes"),
    maiden      = B(0.48, 0.88, "maiden"),
    w2          = W(0.45, 0.65),
    opera       = B(0.60, 0.70, "opera"),
    curator     = B(0.72, 0.55, "curator"),
    up1         = { x = 0.62, y = 0.45, kind = "stairs", en = "Library stairs", pl = "Schody biblioteki" },
    illhoof     = B(0.88, 0.45, "illhoof"),
    aran        = B(0.50, 0.38, "aran"),
    netherspite = B(0.38, 0.28, "netherspite"),
    w3          = W(0.55, 0.25),
    chess       = B(0.65, 0.18, "chess"),
    prince      = B(0.80, 0.10, "prince"),
    terrace     = { x = 0.22, y = 0.55, kind = "stairs", en = "To the terrace", pl = "Na taras" },
    nightbane   = B(0.18, 0.38, "nightbane"),
  },
  paths = {
    { "entrance", "attumen" },
    { "entrance", "w1", "moroes", "maiden" },
    { "moroes", "w2", "opera", "curator", "up1", "aran", "netherspite" },
    { "curator", "illhoof" },
    { "aran", "w3", "chess", "prince" },
    { "w2", "terrace", "nightbane" },
  },
  labels = {
    { x = 0.10, y = 0.60, en = "Stables", pl = "Stajnie" },
    { x = 0.35, y = 0.68, en = "Banquet Hall", pl = "Sala bankietowa" },
    { x = 0.22, y = 0.30, en = "Master's Terrace", pl = "Taras Mistrza" },
    { x = 0.80, y = 0.62, en = "Menagerie", pl = "Menażeria" },
    { x = 0.85, y = 0.22, en = "Netherspace", pl = "Pustka" },
  },
})

-- Gruul's Lair: short corridor, Maulgar's hall, then Gruul's cave
RC:RegisterLayout("GRUUL", {
  nodes = {
    entrance = { x = 0.10, y = 0.75, kind = "entrance" },
    w1       = W(0.25, 0.70),
    maulgar  = B(0.40, 0.55, "maulgar"),
    w2       = W(0.58, 0.45),
    w3       = W(0.70, 0.40),
    gruul    = B(0.82, 0.30, "gruul"),
  },
  paths = { { "entrance", "w1", "maulgar", "w2", "w3", "gruul" } },
  labels = {
    { x = 0.40, y = 0.70, en = "Maulgar's hall", pl = "Sala Maulgara" },
    { x = 0.82, y = 0.15, en = "Gruul's cave", pl = "Jaskinia Gruula" },
  },
})

-- Magtheridon's Lair: tunnel down into one round chamber
RC:RegisterLayout("MAG", {
  nodes = {
    entrance    = { x = 0.10, y = 0.20, kind = "entrance" },
    w1          = W(0.25, 0.30),
    down        = { x = 0.40, y = 0.40, kind = "stairs", en = "Ramp down", pl = "Rampa w dół" },
    magtheridon = B(0.65, 0.60, "magtheridon"),
  },
  paths = { { "entrance", "w1", "down", "magtheridon" } },
  labels = {
    { x = 0.65, y = 0.85, en = "Manticron cubes", pl = "Kostki Manticron" },
  },
})

-- Serpentshrine Cavern: central pumping area with branches, Vashj in the middle
RC:RegisterLayout("SSC", {
  nodes = {
    entrance   = { x = 0.10, y = 0.88, kind = "entrance" },
    lift       = { x = 0.20, y = 0.78, kind = "stairs", en = "Elevator", pl = "Winda" },
    hydross    = B(0.12, 0.55, "hydross"),
    w1         = W(0.35, 0.70),
    lurker     = B(0.42, 0.55, "lurker"),
    w2         = W(0.55, 0.70),
    w3         = W(0.70, 0.62),
    leotheras  = B(0.85, 0.75, "leotheras"),
    karathress = B(0.85, 0.40, "karathress"),
    w4         = W(0.30, 0.35),
    morogrim   = B(0.20, 0.20, "morogrim"),
    w5         = W(0.55, 0.30),
    bridge     = { x = 0.62, y = 0.22, kind = "stairs", en = "Bridge", pl = "Most" },
    vashj      = B(0.55, 0.10, "vashj"),
  },
  paths = {
    { "entrance", "lift", "w1", "hydross" },
    { "w1", "lurker" },
    { "w1", "w2", "w3", "leotheras" },
    { "w3", "karathress" },
    { "lurker", "w4", "morogrim" },
    { "w4", "w5", "bridge", "vashj" },
    { "karathress", "w5" },
  },
  labels = {
    { x = 0.42, y = 0.42, en = "Lurker's pool", pl = "Sadzawka Czyhacza" },
    { x = 0.12, y = 0.42, en = "Hydross' platform", pl = "Platforma Hydrossa" },
    { x = 0.78, y = 0.10, en = "Vashj's chamber", pl = "Komnata Vashj" },
  },
})

-- Tempest Keep (The Eye): Al'ar's hall, two side wings, Kael'thas at the end
RC:RegisterLayout("TK", {
  nodes = {
    entrance   = { x = 0.50, y = 0.92, kind = "entrance" },
    w1         = W(0.50, 0.78),
    alar       = B(0.50, 0.62, "alar"),
    w2         = W(0.50, 0.48),
    wl         = W(0.30, 0.48),
    voidreaver = B(0.15, 0.35, "voidreaver"),
    wr         = W(0.70, 0.48),
    solarian   = B(0.85, 0.35, "solarian"),
    bridge     = { x = 0.50, y = 0.30, kind = "stairs", en = "Bridge", pl = "Most" },
    kaelthas   = B(0.50, 0.12, "kaelthas"),
  },
  paths = {
    { "entrance", "w1", "alar", "w2", "bridge", "kaelthas" },
    { "w2", "wl", "voidreaver" },
    { "w2", "wr", "solarian" },
  },
  labels = {
    { x = 0.70, y = 0.68, en = "Phoenix hall", pl = "Sala feniksa" },
    { x = 0.15, y = 0.22, en = "Mechanar wing", pl = "Skrzydło mechaniczne" },
    { x = 0.85, y = 0.22, en = "Solarium", pl = "Solarium" },
    { x = 0.72, y = 0.10, en = "Throne room", pl = "Sala tronowa" },
  },
})

-- Hyjal Summit: Alliance base, Horde base, then the World Tree
RC:RegisterLayout("HYJAL", {
  nodes = {
    entrance    = { x = 0.10, y = 0.88, kind = "entrance" },
    w1          = W(0.22, 0.78),
    winterchill = B(0.30, 0.65, "winterchill"),
    anetheron   = B(0.18, 0.55, "anetheron"),
    w2          = W(0.40, 0.55),
    w3          = W(0.55, 0.62),
    kazrogal    = B(0.72, 0.70, "kazrogal"),
    azgalor     = B(0.85, 0.55, "azgalor"),
    w4          = W(0.70, 0.40),
    w5          = W(0.55, 0.28),
    archimonde  = B(0.45, 0.14, "archimonde"),
  },
  paths = {
    { "entrance", "w1", "winterchill", "anetheron" },
    { "winterchill", "w2", "w3", "kazrogal", "azgalor" },
    { "w3", "w4", "w5", "archimonde" },
  },
  labels = {
    { x = 0.15, y = 0.70, en = "Alliance base", pl = "Baza Przymierza" },
    { x = 0.80, y = 0.82, en = "Horde encampment", pl = "Obóz Hordy" },
    { x = 0.70, y = 0.14, en = "Nordrassil", pl = "Nordrassil" },
  },
})

-- Black Temple: courtyard and sewers below, temple halls, Illidan on the roof
RC:RegisterLayout("BT", {
  nodes = {
    entrance = { x = 0.08, y = 0.88, kind = "entrance" },
    najentus = B(0.22, 0.85, "najentus"),
    w1       = W(0.35, 0.78),
    supremus = B(0.45, 0.88, "supremus"),
    w2       = W(0.58, 0.80),
    akama    = B(0.72, 0.88, "akama"),
    gate     = { x = 0.55, y = 0.65, kind = "portal", en = "Temple gate", pl = "Brama świątyni" },
    teron    = B(0.85, 0.65, "teron"),
    gurtogg  = B(0.70, 0.50, "gurtogg"),
    w3       = W(0.40, 0.55),
    reliquary= B(0.25, 0.60, "reliquary"),
    shahraz  = B(0.30, 0.40, "shahraz"),
    w4       = W(0.45, 0.35),
    council  = B(0.60, 0.30, "council"),
    roof     = { x = 0.60, y = 0.18, kind = "stairs", en = "To the roof", pl = "Na dach" },
    illidan  = B(0.78, 0.12, "illidan"),
  },
  paths = {
    { "entrance", "najentus", "w1", "supremus", "w2", "akama" },
    { "w2", "gate", "teron", "gurtogg" },
    { "gate", "w3", "reliquary" },
    { "w3", "shahraz", "w4", "council", "roof", "illidan" },
    { "gurtogg", "w4" },
  },
  labels = {
    { x = 0.22, y = 0.94, en = "Karabor Sewers", pl = "Kanały Karaboru" },
    { x = 0.85, y = 0.80, en = "Sanctuary of Shadows", pl = "Sanktuarium Cieni" },
    { x = 0.15, y = 0.35, en = "Den of Mortal Delights", pl = "Jaskinia Uciech" },
    { x = 0.85, y = 0.22, en = "Temple Summit", pl = "Szczyt Świątyni" },
  },
})

-- Zul'Aman: gong, central square, four animal bosses, Malacrass and Zul'jin
RC:RegisterLayout("ZA", {
  nodes = {
    entrance  = { x = 0.50, y = 0.92, kind = "entrance" },
    gong      = { x = 0.50, y = 0.80, kind = "portal", en = "Gong", pl = "Gong" },
    square    = W(0.50, 0.65),
    stairs    = { x = 0.32, y = 0.65, kind = "stairs", en = "Stairs up", pl = "Schody w górę" },
    akilzon   = B(0.15, 0.55, "akilzon"),
    w1        = W(0.70, 0.70),
    nalorakk  = B(0.85, 0.62, "nalorakk"),
    w2        = W(0.72, 0.45),
    janalai   = B(0.85, 0.30, "janalai"),
    w3        = W(0.30, 0.45),
    halazzi   = B(0.15, 0.30, "halazzi"),
    w4        = W(0.50, 0.38),
    malacrass = B(0.50, 0.25, "malacrass"),
    zuljin    = B(0.50, 0.10, "zuljin"),
  },
  paths = {
    { "entrance", "gong", "square", "stairs", "akilzon" },
    { "square", "w1", "nalorakk" },
    { "nalorakk", "w2", "janalai" },
    { "square", "w3", "halazzi" },
    { "w2", "w4", "malacrass", "zuljin" },
    { "w3", "w4" },
  },
  labels = {
    { x = 0.15, y = 0.70, en = "Eagle platform", pl = "Platforma orła" },
    { x = 0.85, y = 0.18, en = "Dragonhawk nest", pl = "Gniazdo jastrzębi" },
    { x = 0.72, y = 0.10, en = "Zul'jin's throne", pl = "Tron Zul'jina" },
  },
})

-- Sunwell Plateau: courtyard terrace, Sunwell halls, the Sunwell itself
RC:RegisterLayout("SWP", {
  nodes = {
    entrance  = { x = 0.08, y = 0.85, kind = "entrance" },
    w1        = W(0.20, 0.75),
    kalecgos  = B(0.12, 0.55, "kalecgos"),
    w2        = W(0.35, 0.75),
    brutallus = B(0.45, 0.85, "brutallus"),
    felmyst   = B(0.62, 0.78, "felmyst"),
    w3        = W(0.75, 0.62),
    twins     = B(0.70, 0.45, "twins"),
    w4        = W(0.60, 0.35),
    muru      = B(0.45, 0.30, "muru"),
    w5        = W(0.55, 0.18),
    kiljaeden = B(0.75, 0.15, "kiljaeden"),
  },
  paths = {
    { "entrance", "w1", "kalecgos" },
    { "w1", "w2", "brutallus", "felmyst", "w3", "twins", "w4", "muru", "w5", "kiljaeden" },
  },
  labels = {
    { x = 0.12, y = 0.42, en = "Kalecgos' terrace", pl = "Taras Kalecgosa" },
    { x = 0.82, y = 0.80, en = "Dead Scar", pl = "Martwa Blizna" },
    { x = 0.88, y = 0.45, en = "Sunwell halls", pl = "Hale Studni" },
    { x = 0.82, y = 0.28, en = "Sunwell", pl = "Studnia Słońca" },
  },
})
