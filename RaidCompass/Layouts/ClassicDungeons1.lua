-- RaidCompass layouts: Classic dungeons part 1 (RFC, WC, DM, SFK, BFD, Stockade, Gnomeregan, RFK, SM, RFD)
local RC = RaidCompass

RC:RegisterLayout("RFC", {
  nodes = {
    entrance   = { x = 0.85, y = 0.12, kind = "entrance" },
    w1         = { x = 0.75, y = 0.30 },
    oggleflint = { x = 0.62, y = 0.40, boss = "oggleflint" },
    w2         = { x = 0.48, y = 0.52 },
    taragaman  = { x = 0.30, y = 0.45, boss = "taragaman" },
    w3         = { x = 0.45, y = 0.72 },
    jergosh    = { x = 0.60, y = 0.82, boss = "jergosh" },
    w4         = { x = 0.25, y = 0.80 },
    bazzalan   = { x = 0.12, y = 0.65, boss = "bazzalan" },
  },
  paths = {
    { "entrance", "w1", "oggleflint", "w2", "taragaman" },
    { "w2", "w3", "jergosh" },
    { "w3", "w4", "bazzalan" },
  },
  labels = {
    { x = 0.30, y = 0.32, en = "Lava pools", pl = "Jeziora lawy" },
    { x = 0.62, y = 0.92, en = "Searing Blade", pl = "Ostrze Żaru" },
  },
})

RC:RegisterLayout("WC", {
  nodes = {
    entrance  = { x = 0.50, y = 0.92, kind = "entrance" },
    hub       = { x = 0.50, y = 0.75 },
    anacondra = { x = 0.75, y = 0.70, boss = "anacondra" },
    w1        = { x = 0.30, y = 0.70 },
    cobrahn   = { x = 0.12, y = 0.58, boss = "cobrahn" },
    pythas    = { x = 0.25, y = 0.40, boss = "pythas" },
    w2        = { x = 0.40, y = 0.45 },
    kresh     = { x = 0.55, y = 0.52, boss = "kresh" },
    dragon    = { x = 0.40, y = 0.30, boss = "dragon" },
    w3        = { x = 0.60, y = 0.30 },
    skum      = { x = 0.70, y = 0.45, boss = "skum" },
    up        = { x = 0.75, y = 0.22, kind = "stairs", en = "Ramp up", pl = "Podejście w górę" },
    serpentis = { x = 0.88, y = 0.30, boss = "serpentis" },
    verdan    = { x = 0.88, y = 0.12, boss = "verdan" },
    mutanus   = { x = 0.55, y = 0.10, boss = "mutanus" },
  },
  paths = {
    { "entrance", "hub", "anacondra" },
    { "hub", "w1", "cobrahn", "pythas", "w2", "kresh" },
    { "w2", "dragon", "w3", "skum" },
    { "w3", "up", "serpentis" },
    { "up", "verdan" },
    { "up", "mutanus" },
  },
  labels = {
    { x = 0.82, y = 0.05, en = "Top of the hill", pl = "Szczyt wzgórza" },
    { x = 0.55, y = 0.04, en = "Naralex", pl = "Naralex" },
    { x = 0.62, y = 0.62, en = "Underground lake", pl = "Podziemne jezioro" },
  },
})

RC:RegisterLayout("DM", {
  nodes = {
    entrance = { x = 0.08, y = 0.12, kind = "entrance" },
    w1       = { x = 0.20, y = 0.20 },
    johnson  = { x = 0.20, y = 0.38, boss = "johnson" },
    rhahkzor = { x = 0.35, y = 0.18, boss = "rhahkzor" },
    door1    = { x = 0.43, y = 0.27, kind = "portal", en = "Gate", pl = "Brama" },
    sneed    = { x = 0.52, y = 0.38, boss = "sneed" },
    gilnid   = { x = 0.38, y = 0.55, boss = "gilnid" },
    door2    = { x = 0.45, y = 0.70, kind = "portal", en = "Cannon door", pl = "Drzwi (armata)" },
    w2       = { x = 0.58, y = 0.78 },
    smite    = { x = 0.68, y = 0.68, boss = "smite" },
    cookie   = { x = 0.75, y = 0.86, boss = "cookie" },
    greenskin= { x = 0.82, y = 0.62, boss = "greenskin" },
    vancleef = { x = 0.90, y = 0.48, boss = "vancleef" },
  },
  paths = {
    { "entrance", "w1", "rhahkzor", "door1", "sneed", "gilnid", "door2", "w2", "smite", "greenskin", "vancleef" },
    { "w1", "johnson" },
    { "w2", "cookie" },
  },
  labels = {
    { x = 0.56, y = 0.28, en = "Goblin Foundry", pl = "Odlewnia goblinów" },
    { x = 0.78, y = 0.76, en = "Ironclad Cove", pl = "Zatoka" },
    { x = 0.85, y = 0.38, en = "Ship deck", pl = "Pokład statku" },
  },
})

RC:RegisterLayout("SFK", {
  nodes = {
    entrance    = { x = 0.10, y = 0.90, kind = "entrance" },
    court       = { x = 0.22, y = 0.78 },
    rethilgore  = { x = 0.10, y = 0.65, boss = "rethilgore" },
    razorclaw   = { x = 0.35, y = 0.65, boss = "razorclaw" },
    silverlaine = { x = 0.50, y = 0.75, boss = "silverlaine" },
    springvale  = { x = 0.65, y = 0.62, boss = "springvale" },
    up1         = { x = 0.72, y = 0.48, kind = "stairs", en = "Ramparts", pl = "Mury" },
    odo         = { x = 0.85, y = 0.42, boss = "odo" },
    w1          = { x = 0.75, y = 0.30 },
    fenrus      = { x = 0.60, y = 0.25, boss = "fenrus" },
    nandos      = { x = 0.45, y = 0.32, boss = "nandos" },
    up2         = { x = 0.35, y = 0.20, kind = "stairs", en = "Tower stairs", pl = "Schody wieży" },
    arugal      = { x = 0.22, y = 0.10, boss = "arugal" },
  },
  paths = {
    { "entrance", "court", "razorclaw", "silverlaine", "springvale", "up1", "odo", "w1", "fenrus", "nandos", "up2", "arugal" },
    { "court", "rethilgore" },
  },
  labels = {
    { x = 0.22, y = 0.88, en = "Courtyard", pl = "Dziedziniec" },
    { x = 0.50, y = 0.86, en = "Dining Hall", pl = "Jadalnia" },
    { x = 0.10, y = 0.55, en = "Dungeon", pl = "Lochy" },
    { x = 0.22, y = 0.20, en = "Arugal's tower", pl = "Wieża Arugala" },
  },
})

RC:RegisterLayout("BFD", {
  nodes = {
    entrance = { x = 0.08, y = 0.50, kind = "entrance" },
    w1       = { x = 0.20, y = 0.50 },
    ghamoora = { x = 0.25, y = 0.75, boss = "ghamoora" },
    sarevess = { x = 0.32, y = 0.28, boss = "sarevess" },
    w2       = { x = 0.40, y = 0.50 },
    gelihast = { x = 0.50, y = 0.30, boss = "gelihast" },
    jett     = { x = 0.48, y = 0.70, boss = "jett" },
    aquanis  = { x = 0.62, y = 0.18, boss = "aquanis" },
    w3       = { x = 0.62, y = 0.45 },
    kelris   = { x = 0.75, y = 0.50, boss = "kelris" },
    serrakis = { x = 0.75, y = 0.78, boss = "serrakis" },
    gate     = { x = 0.84, y = 0.38, kind = "portal", en = "Fire event door", pl = "Drzwi (ognie)" },
    akumai   = { x = 0.90, y = 0.22, boss = "akumai" },
  },
  paths = {
    { "entrance", "w1", "w2", "w3", "kelris", "gate", "akumai" },
    { "w1", "ghamoora" },
    { "w1", "sarevess" },
    { "w2", "jett" },
    { "w2", "gelihast", "aquanis" },
    { "kelris", "serrakis" },
  },
  labels = {
    { x = 0.62, y = 0.08, en = "Fathom Stone", pl = "Kamień Głębin" },
    { x = 0.75, y = 0.62, en = "Temple", pl = "Świątynia" },
    { x = 0.90, y = 0.12, en = "Aku'mai's lair", pl = "Leże Aku'maia" },
  },
})

RC:RegisterLayout("STOCKS", {
  nodes = {
    entrance = { x = 0.50, y = 0.90, kind = "entrance" },
    hub      = { x = 0.50, y = 0.55 },
    w1       = { x = 0.30, y = 0.55 },
    targorr  = { x = 0.30, y = 0.75, boss = "targorr" },
    kam      = { x = 0.12, y = 0.55, boss = "kam" },
    w2       = { x = 0.70, y = 0.55 },
    hamhock  = { x = 0.70, y = 0.35, boss = "hamhock" },
    bazil    = { x = 0.88, y = 0.55, boss = "bazil" },
    dextren  = { x = 0.50, y = 0.15, boss = "dextren" },
    bruegal  = { x = 0.70, y = 0.75, boss = "bruegal" },
  },
  paths = {
    { "entrance", "hub", "dextren" },
    { "hub", "w1", "kam" },
    { "w1", "targorr" },
    { "hub", "w2", "bazil" },
    { "w2", "hamhock" },
    { "w2", "bruegal" },
  },
  labels = {
    { x = 0.18, y = 0.45, en = "West wing", pl = "Zachodnie skrzydło" },
    { x = 0.82, y = 0.45, en = "East wing", pl = "Wschodnie skrzydło" },
    { x = 0.50, y = 0.07, en = "North wing", pl = "Północne skrzydło" },
  },
})

RC:RegisterLayout("GNOMER", {
  nodes = {
    entrance        = { x = 0.08, y = 0.15, kind = "entrance" },
    w1              = { x = 0.18, y = 0.25 },
    grubbis         = { x = 0.28, y = 0.15, boss = "grubbis" },
    down1           = { x = 0.20, y = 0.42, kind = "stairs", en = "Ramp down", pl = "Rampa w dół" },
    fallout         = { x = 0.35, y = 0.52, boss = "fallout" },
    w2              = { x = 0.50, y = 0.45 },
    electrocutioner = { x = 0.48, y = 0.25, boss = "electrocutioner" },
    w3              = { x = 0.62, y = 0.60 },
    pummeler        = { x = 0.55, y = 0.80, boss = "pummeler" },
    ambassador      = { x = 0.72, y = 0.82, boss = "ambassador" },
    w4              = { x = 0.75, y = 0.45 },
    thermaplugg     = { x = 0.88, y = 0.30, boss = "thermaplugg" },
    back            = { x = 0.92, y = 0.10, kind = "portal", en = "Back door", pl = "Tylne wejście" },
  },
  paths = {
    { "entrance", "w1", "grubbis" },
    { "w1", "down1", "fallout", "w2", "electrocutioner" },
    { "w2", "w3", "pummeler" },
    { "w3", "ambassador" },
    { "w3", "w4", "thermaplugg" },
    { "back", "thermaplugg" },
  },
  labels = {
    { x = 0.35, y = 0.62, en = "Hall of Gears", pl = "Sala Trybów" },
    { x = 0.48, y = 0.15, en = "Engineering Labs", pl = "Laboratoria" },
    { x = 0.62, y = 0.92, en = "Launch Bay", pl = "Wyrzutnia" },
    { x = 0.85, y = 0.40, en = "Control room", pl = "Sterownia" },
  },
})

RC:RegisterLayout("RFK", {
  nodes = {
    entrance    = { x = 0.50, y = 0.92, kind = "entrance" },
    w1          = { x = 0.50, y = 0.75 },
    roogug      = { x = 0.30, y = 0.78, boss = "roogug" },
    aggem       = { x = 0.70, y = 0.68, boss = "aggem" },
    w2          = { x = 0.45, y = 0.58 },
    jargba      = { x = 0.25, y = 0.55, boss = "jargba" },
    ramtusk     = { x = 0.12, y = 0.38, boss = "ramtusk" },
    w3          = { x = 0.55, y = 0.42 },
    agathelos   = { x = 0.40, y = 0.25, boss = "agathelos" },
    blindhunter = { x = 0.22, y = 0.15, boss = "blindhunter" },
    w4          = { x = 0.70, y = 0.30 },
    halmgar     = { x = 0.88, y = 0.40, boss = "halmgar" },
    charlga     = { x = 0.78, y = 0.12, boss = "charlga" },
  },
  paths = {
    { "entrance", "w1", "w2", "w3", "w4", "charlga" },
    { "w1", "roogug" },
    { "w1", "aggem" },
    { "w2", "jargba", "ramtusk" },
    { "w3", "agathelos", "blindhunter" },
    { "w4", "halmgar" },
  },
  labels = {
    { x = 0.78, y = 0.05, en = "Charlga's hut", pl = "Chata Charlgi" },
    { x = 0.22, y = 0.06, en = "Bat cave", pl = "Jaskinia nietoperzy" },
  },
})

RC:RegisterLayout("SMGY", {
  nodes = {
    entrance       = { x = 0.08, y = 0.80, kind = "entrance" },
    w1             = { x = 0.22, y = 0.80 },
    fallenchampion = { x = 0.25, y = 0.62, boss = "fallenchampion" },
    w2             = { x = 0.40, y = 0.75 },
    ironspine      = { x = 0.42, y = 0.55, boss = "ironspine" },
    vishas         = { x = 0.55, y = 0.80, boss = "vishas" },
    azshir         = { x = 0.62, y = 0.62, boss = "azshir" },
    down           = { x = 0.70, y = 0.48, kind = "stairs", en = "Crypt stairs", pl = "Schody do krypty" },
    w3             = { x = 0.80, y = 0.35 },
    thalnos        = { x = 0.88, y = 0.20, boss = "thalnos" },
    horseman       = { x = 0.65, y = 0.22, boss = "horseman" },
  },
  paths = {
    { "entrance", "w1", "w2", "vishas", "azshir", "down", "w3", "thalnos" },
    { "w1", "fallenchampion" },
    { "w2", "ironspine" },
    { "w3", "horseman" },
  },
  labels = {
    { x = 0.40, y = 0.90, en = "Graveyard", pl = "Cmentarz" },
    { x = 0.78, y = 0.10, en = "Crypt", pl = "Krypta" },
  },
})

RC:RegisterLayout("SMLIB", {
  nodes = {
    entrance = { x = 0.08, y = 0.75, kind = "entrance" },
    w1       = { x = 0.30, y = 0.75 },
    w2       = { x = 0.40, y = 0.50 },
    loksey   = { x = 0.55, y = 0.40, boss = "loksey" },
    w3       = { x = 0.72, y = 0.40 },
    doan     = { x = 0.85, y = 0.20, boss = "doan" },
  },
  paths = {
    { "entrance", "w1", "w2", "loksey", "w3", "doan" },
  },
  labels = {
    { x = 0.30, y = 0.85, en = "Gallery of Treasures", pl = "Galeria skarbów" },
    { x = 0.55, y = 0.28, en = "Huntsman's Cloister", pl = "Krużganek łowcy" },
    { x = 0.82, y = 0.10, en = "Athenaeum", pl = "Atheneum" },
  },
})

RC:RegisterLayout("SMARM", {
  nodes = {
    entrance = { x = 0.08, y = 0.80, kind = "entrance" },
    w1       = { x = 0.25, y = 0.80 },
    w2       = { x = 0.35, y = 0.55 },
    w3       = { x = 0.55, y = 0.55 },
    w4       = { x = 0.65, y = 0.30 },
    herod    = { x = 0.85, y = 0.30, boss = "herod" },
  },
  paths = {
    { "entrance", "w1", "w2", "w3", "w4", "herod" },
  },
  labels = {
    { x = 0.25, y = 0.90, en = "Training Grounds", pl = "Plac ćwiczeń" },
    { x = 0.45, y = 0.45, en = "Footman's Armory", pl = "Zbrojownia piechoty" },
    { x = 0.85, y = 0.18, en = "Hall of Champions", pl = "Sala Czempionów" },
  },
})

RC:RegisterLayout("SMCATH", {
  nodes = {
    entrance  = { x = 0.50, y = 0.92, kind = "entrance" },
    w1        = { x = 0.50, y = 0.70 },
    door      = { x = 0.50, y = 0.55, kind = "portal", en = "Cathedral door", pl = "Drzwi katedry" },
    w2        = { x = 0.50, y = 0.38 },
    fairbanks = { x = 0.25, y = 0.38, boss = "fairbanks" },
    mograine  = { x = 0.50, y = 0.18, boss = "mograine" },
    whitemane = { x = 0.62, y = 0.10, boss = "whitemane" },
  },
  paths = {
    { "entrance", "w1", "door", "w2", "mograine", "whitemane" },
    { "w2", "fairbanks" },
  },
  labels = {
    { x = 0.50, y = 0.80, en = "Courtyard", pl = "Dziedziniec" },
    { x = 0.22, y = 0.28, en = "Secret room", pl = "Ukryty pokój" },
    { x = 0.75, y = 0.25, en = "Chapel altar", pl = "Ołtarz" },
  },
})

RC:RegisterLayout("RFD", {
  nodes = {
    entrance    = { x = 0.10, y = 0.85, kind = "entrance" },
    w1          = { x = 0.25, y = 0.80 },
    tutenkash   = { x = 0.35, y = 0.62, boss = "tutenkash" },
    gong        = { x = 0.22, y = 0.58, kind = "portal", en = "Gong", pl = "Gong" },
    w2          = { x = 0.50, y = 0.75 },
    plaguemaw   = { x = 0.62, y = 0.85, boss = "plaguemaw" },
    w3          = { x = 0.68, y = 0.62 },
    mordresh    = { x = 0.55, y = 0.45, boss = "mordresh" },
    glutton     = { x = 0.72, y = 0.35, boss = "glutton" },
    ragglesnout = { x = 0.88, y = 0.55, boss = "ragglesnout" },
    up          = { x = 0.75, y = 0.20, kind = "stairs", en = "Ramp up", pl = "Podejście w górę" },
    amnennar    = { x = 0.60, y = 0.10, boss = "amnennar" },
  },
  paths = {
    { "entrance", "w1", "w2", "w3", "mordresh", "glutton", "up", "amnennar" },
    { "w1", "tutenkash", "gong" },
    { "w2", "plaguemaw" },
    { "w3", "ragglesnout" },
  },
  labels = {
    { x = 0.40, y = 0.50, en = "Spiral ramps", pl = "Spiralne rampy" },
    { x = 0.45, y = 0.08, en = "Top of the Downs", pl = "Szczyt Kurhanów" },
  },
})
