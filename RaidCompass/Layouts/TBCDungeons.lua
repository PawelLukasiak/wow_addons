-- RaidCompass layouts: TBC 5-player dungeons (approximate schematics)
local RC = RaidCompass

-- Hellfire Ramparts: climb up the ramps, along the wall to the end platform
RC:RegisterLayout("RAMPS", {
  nodes = {
    entrance  = { x = 0.10, y = 0.85, kind = "entrance" },
    w1        = { x = 0.25, y = 0.80 },
    gargolmar = { x = 0.35, y = 0.68, boss = "gargolmar" },
    w2        = { x = 0.30, y = 0.50 },
    ramp      = { x = 0.40, y = 0.40, kind = "stairs", en = "Ramp up", pl = "Rampa w górę" },
    w3        = { x = 0.55, y = 0.45 },
    omor      = { x = 0.62, y = 0.62, boss = "omor" },
    w4        = { x = 0.72, y = 0.40 },
    w5        = { x = 0.80, y = 0.25 },
    vazruden  = { x = 0.88, y = 0.15, boss = "vazruden" },
  },
  paths = {
    { "entrance", "w1", "gargolmar", "w2", "ramp", "w3", "omor", "w4", "w5", "vazruden" },
  },
  labels = {
    { x = 0.50, y = 0.88, en = "Lower ramparts", pl = "Dolne mury" },
    { x = 0.62, y = 0.12, en = "Wall walk", pl = "Szczyt murów" },
  },
})

-- Blood Furnace: north to the Maker, prison cells (Broggok), Kelidan's room
RC:RegisterLayout("BF", {
  nodes = {
    entrance = { x = 0.50, y = 0.90, kind = "entrance" },
    w1       = { x = 0.50, y = 0.70 },
    maker    = { x = 0.30, y = 0.62, boss = "maker" },
    w2       = { x = 0.22, y = 0.45 },
    w3       = { x = 0.30, y = 0.28 },
    broggok  = { x = 0.48, y = 0.25, boss = "broggok" },
    w4       = { x = 0.65, y = 0.25 },
    w5       = { x = 0.75, y = 0.40 },
    kelidan  = { x = 0.75, y = 0.62, boss = "kelidan" },
  },
  paths = {
    { "entrance", "w1", "maker", "w2", "w3", "broggok", "w4", "w5", "kelidan" },
  },
  labels = {
    { x = 0.42, y = 0.12, en = "Prison cells", pl = "Cele więźniów" },
    { x = 0.82, y = 0.78, en = "Furnace hall", pl = "Sala pieca" },
  },
})

-- Shattered Halls: Nethekurse, gauntlet to Porung, O'mrogg side room, Kargath
RC:RegisterLayout("SHH", {
  nodes = {
    entrance   = { x = 0.08, y = 0.80, kind = "entrance" },
    w1         = { x = 0.22, y = 0.80 },
    nethekurse = { x = 0.30, y = 0.62, boss = "nethekurse" },
    w2         = { x = 0.30, y = 0.40 },
    w3         = { x = 0.48, y = 0.35 },
    porung     = { x = 0.58, y = 0.48, boss = "porung" },
    w4         = { x = 0.66, y = 0.60 },
    omrogg     = { x = 0.55, y = 0.80, boss = "omrogg" },
    w5         = { x = 0.80, y = 0.55 },
    w6         = { x = 0.82, y = 0.35 },
    kargath    = { x = 0.88, y = 0.18, boss = "kargath" },
  },
  paths = {
    { "entrance", "w1", "nethekurse", "w2", "w3", "porung", "w4", "omrogg" },
    { "w4", "w5", "w6", "kargath" },
  },
  labels = {
    { x = 0.40, y = 0.22, en = "Gauntlet", pl = "Korytarz łuczników" },
    { x = 0.70, y = 0.88, en = "Arena", pl = "Arena" },
  },
})

-- Slave Pens: winding paths over water
RC:RegisterLayout("SP", {
  nodes = {
    entrance   = { x = 0.10, y = 0.20, kind = "entrance" },
    w1         = { x = 0.22, y = 0.35 },
    mennu      = { x = 0.30, y = 0.55, boss = "mennu" },
    w2         = { x = 0.45, y = 0.70 },
    w3         = { x = 0.55, y = 0.55 },
    rokmar     = { x = 0.55, y = 0.35, boss = "rokmar" },
    w4         = { x = 0.68, y = 0.28 },
    w5         = { x = 0.80, y = 0.45 },
    w6         = { x = 0.80, y = 0.65 },
    quagmirran = { x = 0.88, y = 0.82, boss = "quagmirran" },
  },
  paths = {
    { "entrance", "w1", "mennu", "w2", "w3", "rokmar", "w4", "w5", "w6", "quagmirran" },
  },
  labels = {
    { x = 0.30, y = 0.85, en = "Slave pens", pl = "Zagrody niewolników" },
    { x = 0.70, y = 0.12, en = "Water channels", pl = "Kanały wodne" },
  },
})

-- Underbog: first cave, ramps up to Ghaz'an, Musel'ek, the Black Stalker
RC:RegisterLayout("UB", {
  nodes = {
    entrance  = { x = 0.10, y = 0.85, kind = "entrance" },
    w1        = { x = 0.20, y = 0.70 },
    hungarfen = { x = 0.32, y = 0.78, boss = "hungarfen" },
    w2        = { x = 0.42, y = 0.62 },
    up        = { x = 0.40, y = 0.42, kind = "stairs", en = "Ramp up", pl = "Rampa w górę" },
    ghazan    = { x = 0.55, y = 0.30, boss = "ghazan" },
    w3        = { x = 0.68, y = 0.20 },
    muselek   = { x = 0.82, y = 0.30, boss = "muselek" },
    w4        = { x = 0.85, y = 0.50 },
    w5        = { x = 0.78, y = 0.65 },
    stalker   = { x = 0.70, y = 0.80, boss = "stalker" },
  },
  paths = {
    { "entrance", "w1", "hungarfen", "w2", "up", "ghazan", "w3", "muselek", "w4", "w5", "stalker" },
  },
  labels = {
    { x = 0.20, y = 0.30, en = "Mushroom caves", pl = "Grzybowe jaskinie" },
    { x = 0.55, y = 0.88, en = "Stalker's cave", pl = "Jaskinia łowcy" },
  },
})

-- Steamvault: Thespia, the machinery, gate to Kalithresh opened by two panels
RC:RegisterLayout("SV", {
  nodes = {
    entrance    = { x = 0.10, y = 0.50, kind = "entrance" },
    w1          = { x = 0.22, y = 0.50 },
    thespia     = { x = 0.30, y = 0.30, boss = "thespia" },
    panel1      = { x = 0.20, y = 0.15, kind = "portal", en = "Access panel", pl = "Panel dostępu" },
    w2          = { x = 0.40, y = 0.55 },
    w3          = { x = 0.48, y = 0.75 },
    steamrigger = { x = 0.60, y = 0.78, boss = "steamrigger" },
    panel2      = { x = 0.72, y = 0.88, kind = "portal", en = "Access panel", pl = "Panel dostępu" },
    w4          = { x = 0.65, y = 0.55 },
    gate        = { x = 0.72, y = 0.40, kind = "portal", en = "Main gate", pl = "Główna brama" },
    kalithresh  = { x = 0.85, y = 0.28, boss = "kalithresh" },
  },
  paths = {
    { "entrance", "w1", "thespia", "panel1" },
    { "w1", "w2", "w3", "steamrigger", "panel2" },
    { "w2", "w4", "gate", "kalithresh" },
  },
  labels = {
    { x = 0.45, y = 0.92, en = "Machinery", pl = "Maszynownia" },
    { x = 0.85, y = 0.12, en = "Main chamber", pl = "Główna komnata" },
  },
})

-- Mana-Tombs: Pandemonius, Tavarok's hall, Yor side room (heroic), Shaffar
RC:RegisterLayout("MT", {
  nodes = {
    entrance    = { x = 0.08, y = 0.50, kind = "entrance" },
    w1          = { x = 0.20, y = 0.50 },
    pandemonius = { x = 0.30, y = 0.30, boss = "pandemonius" },
    w2          = { x = 0.42, y = 0.30 },
    w3          = { x = 0.45, y = 0.55 },
    tavarok     = { x = 0.55, y = 0.72, boss = "tavarok" },
    yor         = { x = 0.38, y = 0.82, boss = "yor" },
    w4          = { x = 0.70, y = 0.60 },
    w5          = { x = 0.75, y = 0.38 },
    shaffar     = { x = 0.88, y = 0.30, boss = "shaffar" },
  },
  paths = {
    { "entrance", "w1", "pandemonius", "w2", "w3", "tavarok", "w4", "w5", "shaffar" },
    { "tavarok", "yor" },
  },
  labels = {
    { x = 0.22, y = 0.90, en = "Yor (heroic)", pl = "Yor (heroic)" },
    { x = 0.80, y = 0.15, en = "Shaffar's hall", pl = "Sala Shaffara" },
  },
})

-- Auchenai Crypts: down the stairs to Shirrak, deeper down to Maladaar
RC:RegisterLayout("AC", {
  nodes = {
    entrance = { x = 0.10, y = 0.20, kind = "entrance" },
    down1    = { x = 0.25, y = 0.30, kind = "stairs", en = "Stairs down", pl = "Schody w dół" },
    w1       = { x = 0.32, y = 0.50 },
    shirrak  = { x = 0.45, y = 0.62, boss = "shirrak" },
    w2       = { x = 0.58, y = 0.50 },
    down2    = { x = 0.66, y = 0.35, kind = "stairs", en = "Stairs down", pl = "Schody w dół" },
    w3       = { x = 0.80, y = 0.45 },
    maladaar = { x = 0.85, y = 0.70, boss = "maladaar" },
  },
  paths = {
    { "entrance", "down1", "w1", "shirrak", "w2", "down2", "w3", "maladaar" },
  },
  labels = {
    { x = 0.45, y = 0.82, en = "Crypt halls", pl = "Sale krypty" },
    { x = 0.82, y = 0.88, en = "Lower crypt", pl = "Dolna krypta" },
  },
})

-- Sethekk Halls: Syth, Anzu's side room (heroic), Talon King Ikiss
RC:RegisterLayout("SETH", {
  nodes = {
    entrance = { x = 0.10, y = 0.80, kind = "entrance" },
    w1       = { x = 0.22, y = 0.65 },
    w2       = { x = 0.25, y = 0.42 },
    syth     = { x = 0.38, y = 0.28, boss = "syth" },
    w3       = { x = 0.52, y = 0.35 },
    w4       = { x = 0.60, y = 0.55 },
    anzu     = { x = 0.48, y = 0.75, boss = "anzu" },
    w5       = { x = 0.74, y = 0.50 },
    w6       = { x = 0.78, y = 0.30 },
    ikiss    = { x = 0.88, y = 0.18, boss = "ikiss" },
  },
  paths = {
    { "entrance", "w1", "w2", "syth", "w3", "w4", "w5", "w6", "ikiss" },
    { "w4", "anzu" },
  },
  labels = {
    { x = 0.40, y = 0.90, en = "Anzu (heroic)", pl = "Anzu (heroic)" },
    { x = 0.75, y = 0.08, en = "Ikiss' chamber", pl = "Komnata Ikissa" },
  },
})

-- Shadow Labyrinth: Hellmaw, the Refectory, Screaming Hall, Murmur in the maze
RC:RegisterLayout("SLABS", {
  nodes = {
    entrance   = { x = 0.10, y = 0.15, kind = "entrance" },
    w1         = { x = 0.22, y = 0.25 },
    hellmaw    = { x = 0.25, y = 0.45, boss = "hellmaw" },
    w2         = { x = 0.20, y = 0.65 },
    blackheart = { x = 0.35, y = 0.82, boss = "blackheart" },
    w3         = { x = 0.52, y = 0.82 },
    vorpil     = { x = 0.65, y = 0.70, boss = "vorpil" },
    w4         = { x = 0.78, y = 0.55 },
    w5         = { x = 0.70, y = 0.35 },
    w6         = { x = 0.82, y = 0.22 },
    murmur     = { x = 0.60, y = 0.18, boss = "murmur" },
  },
  paths = {
    { "entrance", "w1", "hellmaw", "w2", "blackheart", "w3", "vorpil", "w4", "w5", "w6", "murmur" },
  },
  labels = {
    { x = 0.12, y = 0.88, en = "Refectory", pl = "Refektarz" },
    { x = 0.85, y = 0.80, en = "Screaming Hall", pl = "Sala Wrzasku" },
    { x = 0.48, y = 0.40, en = "Labyrinth", pl = "Labirynt" },
  },
})

-- Old Hillsbrad: Durnholde Keep, escort Thrall north to Tarren Mill
RC:RegisterLayout("OHB", {
  nodes = {
    entrance = { x = 0.12, y = 0.85, kind = "entrance" },
    w1       = { x = 0.25, y = 0.80 },
    barrels  = { x = 0.35, y = 0.65, kind = "portal", en = "Barrels (lodges)", pl = "Beczki (baraki)" },
    w2       = { x = 0.48, y = 0.75 },
    drake    = { x = 0.58, y = 0.85, boss = "drake" },
    keep     = { x = 0.70, y = 0.75, kind = "stairs", en = "Thrall's cell", pl = "Cela Thralla" },
    w3       = { x = 0.62, y = 0.58 },
    skarloc  = { x = 0.55, y = 0.45, boss = "skarloc" },
    w4       = { x = 0.45, y = 0.32 },
    w5       = { x = 0.60, y = 0.20 },
    w6       = { x = 0.75, y = 0.25 },
    epoch    = { x = 0.85, y = 0.15, boss = "epoch" },
  },
  paths = {
    { "entrance", "w1", "barrels", "w2", "drake", "keep", "w3", "skarloc", "w4", "w5", "w6", "epoch" },
  },
  labels = {
    { x = 0.62, y = 0.95, en = "Durnholde Keep", pl = "Twierdza Durnholde" },
    { x = 0.22, y = 0.40, en = "Escort route", pl = "Trasa eskorty" },
    { x = 0.82, y = 0.06, en = "Tarren Mill", pl = "Tarren Mill" },
  },
})

-- Black Morass: defend Medivh at the Dark Portal; rifts open around him
RC:RegisterLayout("BM", {
  nodes = {
    entrance = { x = 0.08, y = 0.50, kind = "entrance" },
    w1       = { x = 0.25, y = 0.50 },
    medivh   = { x = 0.55, y = 0.45, kind = "portal", en = "Medivh", pl = "Medivh" },
    rift1    = { x = 0.40, y = 0.20, kind = "portal", en = "Rift", pl = "Szczelina" },
    rift2    = { x = 0.40, y = 0.75, kind = "portal", en = "Rift", pl = "Szczelina" },
    rift3    = { x = 0.72, y = 0.78, kind = "portal", en = "Rift", pl = "Szczelina" },
    deja     = { x = 0.25, y = 0.20, boss = "deja" },
    temporus = { x = 0.25, y = 0.80, boss = "temporus" },
    aeonus   = { x = 0.85, y = 0.80, boss = "aeonus" },
    portal   = { x = 0.85, y = 0.30, kind = "stairs", en = "Dark Portal", pl = "Mroczny Portal" },
  },
  paths = {
    { "entrance", "w1", "medivh", "portal" },
    { "medivh", "rift1", "deja" },
    { "medivh", "rift2", "temporus" },
    { "medivh", "rift3", "aeonus" },
  },
  labels = {
    { x = 0.50, y = 0.08, en = "Swamp", pl = "Bagno" },
    { x = 0.15, y = 0.95, en = "Portal 6 and 12", pl = "Portal 6 i 12" },
    { x = 0.85, y = 0.92, en = "Portal 18", pl = "Portal 18" },
  },
})

-- Mechanar: two gate bosses, elevator up, Capacitus, Sepethrea, bridge to Pathaleon
RC:RegisterLayout("MECH", {
  nodes = {
    entrance   = { x = 0.10, y = 0.88, kind = "entrance" },
    w1         = { x = 0.25, y = 0.85 },
    gyrokill   = { x = 0.35, y = 0.75, boss = "gyrokill" },
    ironhand   = { x = 0.50, y = 0.88, boss = "ironhand" },
    w2         = { x = 0.42, y = 0.62 },
    lift       = { x = 0.42, y = 0.48, kind = "stairs", en = "Elevator", pl = "Winda" },
    w3         = { x = 0.30, y = 0.35 },
    capacitus  = { x = 0.22, y = 0.20, boss = "capacitus" },
    w4         = { x = 0.40, y = 0.15 },
    sepethrea  = { x = 0.58, y = 0.22, boss = "sepethrea" },
    w5         = { x = 0.70, y = 0.35 },
    pathaleon  = { x = 0.85, y = 0.40, boss = "pathaleon" },
  },
  paths = {
    { "entrance", "w1", "gyrokill", "w2", "lift", "w3", "capacitus", "w4", "sepethrea", "w5", "pathaleon" },
    { "w1", "ironhand" },
  },
  labels = {
    { x = 0.70, y = 0.80, en = "Lower floor", pl = "Dolne piętro" },
    { x = 0.40, y = 0.06, en = "Upper floor", pl = "Górne piętro" },
    { x = 0.80, y = 0.55, en = "Bridge", pl = "Most" },
  },
})

-- Botanica: up the bridge, then around the central hall to Warp Splinter
RC:RegisterLayout("BOT", {
  nodes = {
    entrance     = { x = 0.50, y = 0.92, kind = "entrance" },
    w1           = { x = 0.50, y = 0.78 },
    up           = { x = 0.50, y = 0.66, kind = "stairs", en = "Stairs up", pl = "Schody w górę" },
    sarannis     = { x = 0.35, y = 0.60, boss = "sarannis" },
    w2           = { x = 0.22, y = 0.45 },
    freywinn     = { x = 0.22, y = 0.25, boss = "freywinn" },
    w3           = { x = 0.38, y = 0.15 },
    thorngrin    = { x = 0.55, y = 0.15, boss = "thorngrin" },
    w4           = { x = 0.70, y = 0.18 },
    laj          = { x = 0.80, y = 0.32, boss = "laj" },
    w5           = { x = 0.80, y = 0.48 },
    warpsplinter = { x = 0.70, y = 0.62, boss = "warpsplinter" },
  },
  paths = {
    { "entrance", "w1", "up", "sarannis", "w2", "freywinn", "w3", "thorngrin", "w4", "laj", "w5", "warpsplinter" },
  },
  labels = {
    { x = 0.52, y = 0.40, en = "Central hall", pl = "Centralna sala" },
    { x = 0.15, y = 0.10, en = "Greenhouses", pl = "Szklarnie" },
  },
})

-- Arcatraz: Zereketh, Dalliah and Soccothrates, warden's chamber with pods
RC:RegisterLayout("ARC", {
  nodes = {
    entrance     = { x = 0.08, y = 0.80, kind = "entrance" },
    w1           = { x = 0.20, y = 0.75 },
    zereketh     = { x = 0.30, y = 0.60, boss = "zereketh" },
    w2           = { x = 0.32, y = 0.40 },
    w3           = { x = 0.45, y = 0.30 },
    dalliah      = { x = 0.52, y = 0.15, boss = "dalliah" },
    soccothrates = { x = 0.62, y = 0.38, boss = "soccothrates" },
    w4           = { x = 0.72, y = 0.25 },
    w5           = { x = 0.80, y = 0.45 },
    skyriss      = { x = 0.80, y = 0.68, boss = "skyriss" },
    pods         = { x = 0.65, y = 0.80, kind = "portal", en = "Prison pods", pl = "Kapsuły więzienne" },
  },
  paths = {
    { "entrance", "w1", "zereketh", "w2", "w3", "dalliah", "w4" },
    { "w3", "soccothrates", "w4", "w5", "skyriss", "pods" },
  },
  labels = {
    { x = 0.20, y = 0.30, en = "Stasis block", pl = "Blok stazy" },
    { x = 0.88, y = 0.88, en = "Warden's chamber", pl = "Komnata strażnika" },
  },
})

-- Magisters' Terrace: Selin, Vexallus, Delrissa, stairs up to Kael'thas
RC:RegisterLayout("MGT", {
  nodes = {
    entrance  = { x = 0.10, y = 0.85, kind = "entrance" },
    w1        = { x = 0.25, y = 0.80 },
    selin     = { x = 0.35, y = 0.62, boss = "selin" },
    w2        = { x = 0.30, y = 0.42 },
    vexallus  = { x = 0.42, y = 0.28, boss = "vexallus" },
    w3        = { x = 0.55, y = 0.40 },
    up        = { x = 0.60, y = 0.58, kind = "stairs", en = "Stairs", pl = "Schody" },
    delrissa  = { x = 0.72, y = 0.70, boss = "delrissa" },
    w4        = { x = 0.82, y = 0.55 },
    up2       = { x = 0.82, y = 0.38, kind = "stairs", en = "Stairs up", pl = "Schody w górę" },
    kaelthas  = { x = 0.85, y = 0.18, boss = "kaelthas" },
  },
  paths = {
    { "entrance", "w1", "selin", "w2", "vexallus", "w3", "up", "delrissa", "w4", "up2", "kaelthas" },
  },
  labels = {
    { x = 0.50, y = 0.92, en = "Fel crystals", pl = "Kryształy Fel" },
    { x = 0.68, y = 0.08, en = "Magister's Asylum", pl = "Azyl Magistra" },
  },
})
