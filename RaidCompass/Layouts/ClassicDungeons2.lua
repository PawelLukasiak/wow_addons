-- RaidCompass layouts: Classic dungeons part 2 (Uldaman .. Stratholme), approximate schematics
local RC = RaidCompass

RC:RegisterLayout("ULDA", {
  nodes = {
    entrance         = { x = 0.08, y = 0.18, kind = "entrance" },
    j1               = { x = 0.20, y = 0.28 },
    grimlok          = { x = 0.30, y = 0.10, boss = "grimlok" },
    lostdwarves      = { x = 0.30, y = 0.45, boss = "lostdwarves" },
    j2               = { x = 0.42, y = 0.55 },
    door             = { x = 0.36, y = 0.68, kind = "portal", en = "Sealed door", pl = "Zamknięte drzwi" },
    ironaya          = { x = 0.30, y = 0.84, boss = "ironaya" },
    j3               = { x = 0.55, y = 0.50 },
    obsidiansentinel = { x = 0.55, y = 0.78, boss = "obsidiansentinel" },
    stonekeeper      = { x = 0.66, y = 0.32, boss = "stonekeeper" },
    j4               = { x = 0.76, y = 0.45 },
    galgann          = { x = 0.80, y = 0.72, boss = "galgann" },
    archaedas        = { x = 0.90, y = 0.30, boss = "archaedas" },
    back             = { x = 0.92, y = 0.10, kind = "portal", en = "Back entrance", pl = "Tylne wejście" },
  },
  paths = {
    { "entrance", "j1", "lostdwarves", "j2", "j3", "stonekeeper", "j4", "archaedas", "back" },
    { "j1", "grimlok" },
    { "j2", "door", "ironaya" },
    { "j3", "obsidiansentinel" },
    { "j4", "galgann" },
  },
  labels = {
    { x = 0.24, y = 0.94, en = "Map Room", pl = "Sala mapy" },
    { x = 0.66, y = 0.20, en = "Hall of the Keepers", pl = "Sala Strażników" },
    { x = 0.82, y = 0.42, en = "Khaz'mul chamber", pl = "Komnata Khaz'mula" },
  },
})

RC:RegisterLayout("ZF", {
  nodes = {
    entrance  = { x = 0.50, y = 0.90, kind = "entrance" },
    j1        = { x = 0.50, y = 0.68 },
    j2        = { x = 0.28, y = 0.62 },
    theka     = { x = 0.30, y = 0.80, boss = "theka" },
    antusul   = { x = 0.10, y = 0.42, boss = "antusul" },
    j3        = { x = 0.40, y = 0.40 },
    velratha  = { x = 0.38, y = 0.22, boss = "velratha" },
    gahzrilla = { x = 0.26, y = 0.10, boss = "gahzrilla" },
    zumrah    = { x = 0.86, y = 0.42, boss = "zumrah" },
    j4        = { x = 0.74, y = 0.58 },
    pyramid   = { x = 0.62, y = 0.48, boss = "pyramid" },
    stairs    = { x = 0.62, y = 0.36, kind = "stairs", en = "Pyramid stairs", pl = "Schody piramidy" },
    nekrum    = { x = 0.62, y = 0.24, boss = "nekrum" },
    ukorz     = { x = 0.74, y = 0.10, boss = "ukorz" },
  },
  paths = {
    { "entrance", "j1", "pyramid", "stairs", "nekrum", "ukorz" },
    { "j1", "j2", "theka" },
    { "j2", "antusul" },
    { "j2", "j3", "velratha", "gahzrilla" },
    { "j1", "j4", "zumrah" },
    { "j3", "pyramid" },
  },
  labels = {
    { x = 0.12, y = 0.28, en = "Basilisk hill", pl = "Wzgórze bazyliszków" },
    { x = 0.16, y = 0.06, en = "Gahz'rilla's pool", pl = "Sadzawka Gahz'rilli" },
    { x = 0.86, y = 0.30, en = "Graveyard", pl = "Cmentarz" },
  },
})

RC:RegisterLayout("MARA", {
  nodes = {
    entrance   = { x = 0.08, y = 0.50, kind = "entrance" },
    split      = { x = 0.18, y = 0.50 },
    p1         = { x = 0.22, y = 0.25 },
    noxxion    = { x = 0.32, y = 0.12, boss = "noxxion" },
    razorlash  = { x = 0.40, y = 0.28, boss = "razorlash" },
    o1         = { x = 0.22, y = 0.75 },
    vyletongue = { x = 0.32, y = 0.88, boss = "vyletongue" },
    meshlok    = { x = 0.40, y = 0.72, boss = "meshlok" },
    celebras   = { x = 0.46, y = 0.50, boss = "celebras" },
    falls      = { x = 0.56, y = 0.50, kind = "stairs", en = "Waterfall", pl = "Wodospad" },
    lake       = { x = 0.70, y = 0.50 },
    landslide  = { x = 0.68, y = 0.24, boss = "landslide" },
    gizlock    = { x = 0.62, y = 0.80, boss = "gizlock" },
    rotgrip    = { x = 0.80, y = 0.70, boss = "rotgrip" },
    theradras  = { x = 0.90, y = 0.42, boss = "theradras" },
  },
  paths = {
    { "entrance", "split", "p1", "noxxion", "razorlash", "celebras" },
    { "split", "o1", "vyletongue", "meshlok", "celebras" },
    { "celebras", "falls", "lake", "theradras" },
    { "lake", "landslide" },
    { "lake", "gizlock" },
    { "lake", "rotgrip" },
  },
  labels = {
    { x = 0.22, y = 0.06, en = "Purple wing", pl = "Fioletowe skrzydło" },
    { x = 0.18, y = 0.94, en = "Orange wing", pl = "Pomarańczowe skrzydło" },
    { x = 0.80, y = 0.08, en = "Earth Song Falls", pl = "Wodospady Pieśni Ziemi" },
  },
})

RC:RegisterLayout("ST", {
  nodes = {
    entrance    = { x = 0.50, y = 0.08, kind = "entrance" },
    r1          = { x = 0.30, y = 0.22 },
    r2          = { x = 0.70, y = 0.22 },
    trolls      = { x = 0.18, y = 0.45, boss = "trolls" },
    r3          = { x = 0.82, y = 0.45 },
    down        = { x = 0.18, y = 0.62, kind = "stairs", en = "Down to the pit", pl = "W dół do dołu" },
    atalalarion = { x = 0.30, y = 0.82, boss = "atalalarion" },
    jammalan    = { x = 0.50, y = 0.30, boss = "jammalan" },
    avatar      = { x = 0.50, y = 0.48, boss = "avatar" },
    ledge       = { x = 0.82, y = 0.60, kind = "stairs", en = "Dragon ledge", pl = "Półka smoków" },
    dreamscythe = { x = 0.70, y = 0.70, boss = "dreamscythe" },
    morphaz     = { x = 0.84, y = 0.80, boss = "morphaz" },
    eranikus    = { x = 0.62, y = 0.90, boss = "eranikus" },
  },
  paths = {
    { "entrance", "r1", "trolls", "down", "atalalarion" },
    { "entrance", "r2", "r3", "ledge", "dreamscythe" },
    { "ledge", "morphaz", "eranikus" },
    { "r1", "jammalan", "avatar" },
    { "r2", "jammalan" },
  },
  labels = {
    { x = 0.50, y = 0.60, en = "Central sanctum", pl = "Centralne sanktuarium" },
    { x = 0.12, y = 0.32, en = "Troll balconies", pl = "Balkony trolli" },
  },
})

RC:RegisterLayout("BRD", {
  nodes = {
    entrance    = { x = 0.08, y = 0.10, kind = "entrance" },
    j1          = { x = 0.16, y = 0.26 },
    roccor      = { x = 0.08, y = 0.40, boss = "roccor" },
    gerstahn    = { x = 0.20, y = 0.55, boss = "gerstahn" },
    ringoflaw   = { x = 0.34, y = 0.36, boss = "ringoflaw" },
    j2          = { x = 0.46, y = 0.24 },
    angerforge  = { x = 0.60, y = 0.12, boss = "angerforge" },
    argelmach   = { x = 0.76, y = 0.12, boss = "argelmach" },
    grimguzzler = { x = 0.60, y = 0.34, boss = "grimguzzler" },
    phalanx     = { x = 0.72, y = 0.42, boss = "phalanx" },
    flamelash   = { x = 0.84, y = 0.52, boss = "flamelash" },
    theseven    = { x = 0.90, y = 0.66, boss = "theseven" },
    magmus      = { x = 0.78, y = 0.84, boss = "magmus" },
    thaurissan  = { x = 0.92, y = 0.88, boss = "thaurissan" },
    j3          = { x = 0.34, y = 0.62 },
    baelgar     = { x = 0.18, y = 0.82, boss = "baelgar" },
    incendius   = { x = 0.40, y = 0.86, boss = "incendius" },
    loregrain   = { x = 0.48, y = 0.54, boss = "loregrain" },
    fineous     = { x = 0.56, y = 0.74, boss = "fineous" },
  },
  paths = {
    { "entrance", "j1", "roccor" },
    { "j1", "gerstahn" },
    { "j1", "ringoflaw", "j2", "angerforge", "argelmach" },
    { "j2", "grimguzzler", "phalanx", "flamelash", "theseven", "magmus", "thaurissan" },
    { "ringoflaw", "j3", "baelgar" },
    { "j3", "incendius", "fineous" },
    { "j3", "loregrain", "fineous" },
  },
  labels = {
    { x = 0.12, y = 0.66, en = "Detention Block", pl = "Areszt" },
    { x = 0.40, y = 0.10, en = "Shadowforge City", pl = "Miasto Shadowforge" },
    { x = 0.62, y = 0.46, en = "Grim Guzzler", pl = "Karczma" },
    { x = 0.30, y = 0.94, en = "Black Forge", pl = "Czarna Kuźnia" },
    { x = 0.66, y = 0.94, en = "Imperial Seat", pl = "Tron Cesarski" },
  },
})

RC:RegisterLayout("LBRS", {
  nodes = {
    entrance   = { x = 0.10, y = 0.86, kind = "entrance" },
    omokk      = { x = 0.22, y = 0.66, boss = "omokk" },
    voshgajin  = { x = 0.12, y = 0.40, boss = "voshgajin" },
    j1         = { x = 0.28, y = 0.46 },
    voone      = { x = 0.30, y = 0.28, boss = "voone" },
    ubrs       = { x = 0.22, y = 0.12, kind = "portal", en = "UBRS door", pl = "Drzwi do UBRS" },
    smolderweb = { x = 0.46, y = 0.14, boss = "smolderweb" },
    urok       = { x = 0.48, y = 0.36, boss = "urok" },
    j2         = { x = 0.52, y = 0.52 },
    zigris     = { x = 0.60, y = 0.68, boss = "zigris" },
    gizrul     = { x = 0.74, y = 0.78, boss = "gizrul" },
    bridge     = { x = 0.78, y = 0.56, kind = "stairs", en = "Bridge", pl = "Most" },
    wyrmthalak = { x = 0.88, y = 0.40, boss = "wyrmthalak" },
  },
  paths = {
    { "entrance", "omokk", "j1", "voone", "ubrs" },
    { "j1", "voshgajin" },
    { "voone", "smolderweb" },
    { "voone", "urok", "j2", "zigris", "gizrul", "bridge", "wyrmthalak" },
  },
  labels = {
    { x = 0.50, y = 0.06, en = "Spider caves", pl = "Pajęcze jaskinie" },
    { x = 0.76, y = 0.90, en = "Hordemar City", pl = "Miasto Hordemar" },
  },
})

RC:RegisterLayout("UBRS", {
  nodes = {
    entrance   = { x = 0.08, y = 0.86, kind = "entrance" },
    seal       = { x = 0.10, y = 0.70, kind = "portal", en = "Seal of Ascension", pl = "Pieczęć Wzniesienia" },
    emberseer  = { x = 0.22, y = 0.56, boss = "emberseer" },
    j1         = { x = 0.32, y = 0.42 },
    solakar    = { x = 0.22, y = 0.24, boss = "solakar" },
    jed        = { x = 0.42, y = 0.20, boss = "jed" },
    goraluk    = { x = 0.56, y = 0.12, boss = "goraluk" },
    j2         = { x = 0.52, y = 0.38 },
    rend       = { x = 0.62, y = 0.58, boss = "rend" },
    beast      = { x = 0.78, y = 0.36, boss = "beast" },
    j3         = { x = 0.86, y = 0.52 },
    drakkisath = { x = 0.88, y = 0.76, boss = "drakkisath" },
  },
  paths = {
    { "entrance", "seal", "emberseer", "j1", "jed", "j2", "rend", "beast", "j3", "drakkisath" },
    { "j1", "solakar" },
    { "jed", "goraluk" },
  },
  labels = {
    { x = 0.16, y = 0.12, en = "Rookery", pl = "Wylęgarnia" },
    { x = 0.58, y = 0.72, en = "Stadium", pl = "Stadion" },
    { x = 0.78, y = 0.90, en = "Drakkisath's hall", pl = "Sala Drakkisatha" },
  },
})

RC:RegisterLayout("DME", {
  nodes = {
    entrance    = { x = 0.90, y = 0.18, kind = "entrance" },
    pusillin    = { x = 0.76, y = 0.30, boss = "pusillin" },
    j1          = { x = 0.62, y = 0.42 },
    zevrim      = { x = 0.52, y = 0.20, boss = "zevrim" },
    hydrospawn  = { x = 0.44, y = 0.62, boss = "hydrospawn" },
    lethtendris = { x = 0.26, y = 0.44, boss = "lethtendris" },
    j2          = { x = 0.30, y = 0.66 },
    alzzin      = { x = 0.14, y = 0.80, boss = "alzzin" },
    side        = { x = 0.88, y = 0.80, kind = "portal", en = "Side door (key)", pl = "Boczne drzwi (klucz)" },
    j3          = { x = 0.66, y = 0.76 },
  },
  paths = {
    { "entrance", "pusillin", "j1", "hydrospawn", "j2", "alzzin" },
    { "j1", "zevrim" },
    { "j1", "lethtendris", "j2" },
    { "side", "j3", "hydrospawn" },
  },
  labels = {
    { x = 0.52, y = 0.08, en = "Zevrim's pit", pl = "Jama Zevrima" },
    { x = 0.16, y = 0.92, en = "Shrine of Eldretharr", pl = "Kapliczka Eldretharra" },
  },
})

RC:RegisterLayout("DMW", {
  nodes = {
    entrance    = { x = 0.08, y = 0.50, kind = "entrance" },
    tendris     = { x = 0.22, y = 0.50, boss = "tendris" },
    j1          = { x = 0.34, y = 0.50 },
    illyanna    = { x = 0.40, y = 0.28, boss = "illyanna" },
    kalendris   = { x = 0.56, y = 0.18, boss = "kalendris" },
    pylons      = { x = 0.48, y = 0.70, kind = "portal", en = "Pylons", pl = "Pylony" },
    immolthar   = { x = 0.62, y = 0.58, boss = "immolthar" },
    j2          = { x = 0.70, y = 0.36 },
    tortheldrin = { x = 0.86, y = 0.44, boss = "tortheldrin" },
  },
  paths = {
    { "entrance", "tendris", "j1", "illyanna", "kalendris", "j2", "tortheldrin" },
    { "j1", "pylons", "immolthar", "j2" },
  },
  labels = {
    { x = 0.22, y = 0.36, en = "Courtyard", pl = "Dziedziniec" },
    { x = 0.62, y = 0.74, en = "Prison of Immol'thar", pl = "Więzienie Immol'thara" },
    { x = 0.86, y = 0.30, en = "Athenaeum", pl = "Biblioteka" },
  },
})

RC:RegisterLayout("DMN", {
  nodes = {
    entrance  = { x = 0.10, y = 0.82, kind = "entrance" },
    moldar    = { x = 0.24, y = 0.66, boss = "moldar" },
    j1        = { x = 0.34, y = 0.56 },
    kreeg     = { x = 0.32, y = 0.34, boss = "kreeg" },
    fengus    = { x = 0.48, y = 0.68, boss = "fengus" },
    slipkik   = { x = 0.58, y = 0.44, boss = "slipkik" },
    kromcrush = { x = 0.72, y = 0.58, boss = "kromcrush" },
    j2        = { x = 0.80, y = 0.44 },
    gordok    = { x = 0.88, y = 0.26, boss = "gordok" },
  },
  paths = {
    { "entrance", "moldar", "j1", "fengus", "slipkik", "kromcrush", "j2", "gordok" },
    { "j1", "kreeg" },
  },
  labels = {
    { x = 0.30, y = 0.22, en = "Upper halls", pl = "Górne sale" },
    { x = 0.84, y = 0.14, en = "Gordok throne", pl = "Tron Gordoków" },
  },
})

RC:RegisterLayout("SCHOLO", {
  nodes = {
    entrance   = { x = 0.08, y = 0.12, kind = "entrance" },
    j1         = { x = 0.20, y = 0.14 },
    kirtonos   = { x = 0.20, y = 0.30, boss = "kirtonos" },
    jandice    = { x = 0.34, y = 0.12, boss = "jandice" },
    rattlegore = { x = 0.48, y = 0.24, boss = "rattlegore" },
    vectus     = { x = 0.62, y = 0.12, boss = "vectus" },
    ras        = { x = 0.82, y = 0.12, boss = "ras" },
    down       = { x = 0.56, y = 0.40, kind = "stairs", en = "Stairs down", pl = "Schody w dół" },
    hall       = { x = 0.56, y = 0.54 },
    w          = { x = 0.40, y = 0.62 },
    e          = { x = 0.72, y = 0.62 },
    malicia    = { x = 0.30, y = 0.48, boss = "malicia" },
    krastinov  = { x = 0.28, y = 0.76, boss = "krastinov" },
    polkelt    = { x = 0.44, y = 0.90, boss = "polkelt" },
    ravenian   = { x = 0.68, y = 0.90, boss = "ravenian" },
    illucia    = { x = 0.86, y = 0.72, boss = "illucia" },
    alexei     = { x = 0.84, y = 0.50, boss = "alexei" },
    gandling   = { x = 0.56, y = 0.72, boss = "gandling" },
  },
  paths = {
    { "entrance", "j1", "jandice", "rattlegore", "vectus", "ras" },
    { "j1", "kirtonos" },
    { "rattlegore", "down", "hall", "gandling" },
    { "hall", "w", "malicia" },
    { "w", "krastinov" },
    { "w", "polkelt" },
    { "hall", "e", "alexei" },
    { "e", "illucia" },
    { "e", "ravenian" },
  },
  labels = {
    { x = 0.10, y = 0.38, en = "Reliquary", pl = "Relikwiarz" },
    { x = 0.34, y = 0.30, en = "Upper floors", pl = "Górne piętra" },
    { x = 0.56, y = 0.82, en = "Great hall", pl = "Wielka sala" },
    { x = 0.88, y = 0.60, en = "Barov vault", pl = "Krypta Barovów" },
  },
})

RC:RegisterLayout("STRAT", {
  nodes = {
    entrance   = { x = 0.08, y = 0.24, kind = "entrance" },
    j1         = { x = 0.20, y = 0.24 },
    unforgiven = { x = 0.30, y = 0.10, boss = "unforgiven" },
    timmy      = { x = 0.34, y = 0.34, boss = "timmy" },
    j2         = { x = 0.44, y = 0.22 },
    willey     = { x = 0.56, y = 0.18, boss = "willey" },
    galford    = { x = 0.70, y = 0.10, boss = "galford" },
    balnazzar  = { x = 0.86, y = 0.20, boss = "balnazzar" },
    gate       = { x = 0.30, y = 0.52, kind = "portal", en = "Gate (key)", pl = "Brama (klucz)" },
    service    = { x = 0.08, y = 0.82, kind = "portal", en = "Service Entrance", pl = "Wejście służbowe" },
    j3         = { x = 0.20, y = 0.78 },
    barthilas  = { x = 0.26, y = 0.66, boss = "barthilas" },
    elders     = { x = 0.40, y = 0.70 },
    nerubenkan = { x = 0.46, y = 0.56, boss = "nerubenkan" },
    anastari   = { x = 0.40, y = 0.88, boss = "anastari" },
    maleki     = { x = 0.58, y = 0.86, boss = "maleki" },
    ramstein   = { x = 0.70, y = 0.66, boss = "ramstein" },
    rivendare  = { x = 0.88, y = 0.74, boss = "rivendare" },
  },
  paths = {
    { "entrance", "j1", "unforgiven" },
    { "j1", "timmy", "j2", "willey", "galford", "balnazzar" },
    { "j1", "j2" },
    { "timmy", "gate", "barthilas", "elders" },
    { "service", "j3", "barthilas" },
    { "j3", "elders" },
    { "elders", "nerubenkan", "ramstein" },
    { "elders", "anastari", "maleki", "ramstein", "rivendare" },
  },
  labels = {
    { x = 0.16, y = 0.08, en = "Main Gate (live)", pl = "Brama (żywi)" },
    { x = 0.72, y = 0.32, en = "Scarlet Bastion", pl = "Szkarłatny Bastion" },
    { x = 0.40, y = 0.94, en = "Ziggurats", pl = "Zigguraty" },
    { x = 0.72, y = 0.52, en = "Slaughter Square", pl = "Plac Rzezi" },
  },
})
