-- RaidCompass data: Auchenai Crypts
local RC = RaidCompass

RC:RegisterInstance({
  key = "AC",
  order = 310,
  cat = "tbc_d",
  level = "65-67",
  maps = {},
  zones = { "Auchenai Crypts" },
  en = {
    name = "Auchenai Crypts",
    info = "5-player dungeon of Auchindoun in the Bone Wastes of Terokkar Forest. Undead draenei and Auchenai priests. Two bosses.",
    tips = {
      "Lots of undead and casters - priests can Shackle Undead, and fear/mind-control packs can be dangerous near other groups.",
      "Shirrak punishes casters standing close - ranged stand at maximum distance.",
      "Maladaar steals souls - bring a calm group, the stolen soul copy has your class's abilities.",
      "Heroic needs the Auchenai Key (Revered with Lower City).",
    },
    trivia = {
      "The Auchenai were draenei priests who tended Auchindoun. After the catastrophe they became obsessed with death and serve the undead.",
      "Exarch Maladaar leads the Auchenai and steals the souls of the living.",
      "The Lower City faction in Shattrath is made up largely of refugees who survived the destruction of Auchindoun.",
    },
  },
  pl = {
    name = "Auchenai Crypts",
    info = "Loch 5-osobowy w Auchindoun, w Bone Wastes w Terokkar Forest. Nieumarli draenei i kapłani Auchenai. Dwóch bossów.",
    tips = {
      "Dużo nieumarłych i casterów - priest może dać Shackle Undead, a grupy z fearem/mind controlem bywają groźne przy innych paczkach.",
      "Shirrak karze casterów stojących blisko - rangedzi stoją na maksymalnym dystansie.",
      "Maladaar kradnie dusze - kopia skradzionej duszy używa umiejętności twojej klasy.",
      "Heroic wymaga Auchenai Key (Revered u Lower City).",
    },
    trivia = {
      "Auchenai to draenejscy kapłani, którzy opiekowali się Auchindoun. Po katastrofie popadli w obsesję śmierci i służą nieumarłym.",
      "Exarch Maladaar przewodzi Auchenai i kradnie dusze żywych.",
      "Frakcja Lower City w Shattrath to w dużej mierze uchodźcy, którzy przeżyli zniszczenie Auchindoun.",
    },
  },
  bosses = {
    {
      key = "shirrak",
      npc = { 18371 },
      en = {
        name = "Shirrak the Dead Watcher",
        keys = {
          "Inhibit Magic slows casting of everyone near him - ranged stand far away.",
          "Attract Magic pulls everyone to him, followed by Carnivorous Bite - healers be ready.",
          "Focus Fire: he marks a spot and fire explodes there - move away from the marked player.",
        },
        lead = "Ranged and healers at max range. Call out Focus Fire target.",
      },
      pl = {
        name = "Shirrak the Dead Watcher",
        keys = {
          "Inhibit Magic spowalnia castowanie wszystkich blisko niego - rangedzi stoją daleko.",
          "Attract Magic przyciąga wszystkich, potem Carnivorous Bite - healerzy w gotowości.",
          "Focus Fire: zaznacza miejsce i tam wybucha ogień - odsuwajcie się od zaznaczonego gracza.",
        },
        lead = "Rangedzi i healerzy na maksymalnym dystansie. Wołaj cel Focus Fire.",
      },
    },
    {
      key = "maladaar",
      npc = { 18373 },
      en = {
        name = "Exarch Maladaar",
        keys = {
          "Stolen Soul: he rips out a player's soul which fights as a copy using that class's abilities - kill the soul fast.",
          "Soul Scream fears the group, Ribbon of Souls deals damage in a line.",
          "At 25% he summons the Avatar of the Martyred - tank it or burn the Exarch before it does much damage.",
        },
        lead = "Kill stolen souls on sight. Save cooldowns for the last 25% and the Avatar.",
        hard = "Heroic: the Avatar hits extremely hard - kite it or let the tank pop a cooldown while DPS finish the Exarch.",
      },
      pl = {
        name = "Exarch Maladaar",
        keys = {
          "Stolen Soul: wyrywa duszę gracza, która walczy jako kopia z umiejętnościami tej klasy - szybko ją zabijcie.",
          "Soul Scream straszy grupę, Ribbon of Souls zadaje obrażenia w linii.",
          "Na 25% przywołuje Avatar of the Martyred - tank go bierze albo dobijcie Exarcha, zanim narobi szkód.",
        },
        lead = "Skradzione dusze zabijać od razu. Cooldowny na ostatnie 25% i Avatara.",
        hard = "Heroic: Avatar bije bardzo mocno - kitujcie go albo tank używa cooldownu, a DPS dobija Exarcha.",
      },
    },
  },
})
