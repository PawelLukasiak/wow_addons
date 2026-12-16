-- RaidCompass data: The Oculus
local RC = RaidCompass

RC:RegisterInstance({
  key = "OCU",
  order = 518,
  cat = "wotlk_d",
  level = "79-80",
  maps = { "Nexus80" },
  zones = { "The Oculus" },
  en = {
    name = "The Oculus",
    info = "5-player dungeon above the Nexus in Coldarra, Borean Tundra. Bosses: Drakos the Interrogator, Varos Cloudstrider, Mage-Lord Urom and Ley-Guardian Eregos. Most of it is done on dragon mounts.",
    tips = {
      "After Drakos, talk to Belgos, Eternos and Verdisa to get a drake essence: Ruby (tank: Searing Wrath, Evasive Maneuvers, Martyr), Amber (DPS: Shock Lance, Temporal Rift) or Emerald (healer: Leeching Poison, Touch the Nightmare, Dream Funnel).",
      "Classic setup for Eregos: 3 Amber + 2 Emerald, or 1 Ruby + 2 Amber + 2 Emerald. Agree before taking the essences.",
      "Before Varos you must destroy the 10 Centrifuge Constructs on the rings (on drakes) to drop his shield.",
      "Read your drake's action bar - the drake is your character for most of the run. Do not dismount over the void.",
    },
    trivia = {
      "The Oculus is the eye of the Nexus, where the blue dragonflight watches over Azeroth's ley lines.",
      "Belgos, Eternos and Verdisa are red, bronze and green dragons held captive by the blue flight; they lend you their drakes.",
      "Ley-Guardian Eregos leaves the Cache of Eregos instead of a corpse with loot.",
      "With the Dungeon Finder in 3.3 the Oculus became notorious - many groups disbanded as soon as it came up.",
    },
  },
  pl = {
    name = "The Oculus",
    info = "Loch na 5 osób nad Nexusem w Coldarra, Borean Tundra. Bossowie: Drakos the Interrogator, Varos Cloudstrider, Mage-Lord Urom i Ley-Guardian Eregos. Większość przechodzi się na smokach.",
    tips = {
      "Po Drakosie porozmawiajcie z Belgosem, Eternosem i Verdisą po esencję smoka: Ruby (tank: Searing Wrath, Evasive Maneuvers, Martyr), Amber (DPS: Shock Lance, Temporal Rift) lub Emerald (healer: Leeching Poison, Touch the Nightmare, Dream Funnel).",
      "Klasyczny skład na Eregosa: 3 Amber + 2 Emerald albo 1 Ruby + 2 Amber + 2 Emerald. Ustalcie przed wzięciem esencji.",
      "Przed Varosem trzeba zniszczyć 10 Centrifuge Constructs na pierścieniach (na smokach), żeby zdjąć jego tarczę.",
      "Przeczytajcie pasek akcji smoka - przez większość runu smok to wasza postać. Nie zsiadajcie nad przepaścią.",
    },
    trivia = {
      "Oculus to oko Nexusa, z którego niebieskie stado czuwa nad liniami mocy Azeroth.",
      "Belgos, Eternos i Verdisa to czerwony, brązowy i zielony smok więzieni przez niebieskie stado; pożyczają wam swoje smoki.",
      "Ley-Guardian Eregos zostawia Cache of Eregos zamiast zwłok z łupem.",
      "Wraz z Dungeon Finderem w 3.3 Oculus stał się osławiony - wiele grup rozpadało się, gdy tylko go wylosowało.",
    },
  },
  bosses = {
    {
      key = "drakos",
      npc = { 27654 },
      en = {
        name = "Drakos the Interrogator",
        keys = {
          "Unstable Spheres float around and explode - move away from them.",
          "Magic Pull drags everyone to him - spread again after it.",
          "Thundering Stomp hits nearby - fought on foot on the first platform.",
        },
        lead = "Fought on foot. Kill him, then pick drakes as agreed.",
      },
      pl = {
        name = "Drakos the Interrogator",
        keys = {
          "Unstable Spheres krążą i wybuchają - odsuwajcie się od nich.",
          "Magic Pull przyciąga wszystkich do niego - po nim znów się rozproszcie.",
          "Thundering Stomp bije w pobliżu - walka pieszo na pierwszej platformie.",
        },
        lead = "Walka pieszo. Zabijcie go, potem weźcie smoki według ustaleń.",
      },
    },
    {
      key = "varos",
      npc = { 27447 },
      en = {
        name = "Varos Cloudstrider",
        keys = {
          "His shield drops only after all 10 Centrifuge Constructs on the rings are destroyed.",
          "Azure Ring Captain marks the floor with a beam (Arcane Beam) - move out of it.",
          "Energize Cores: the cores fire arcane quadrants - stay out of the active slice.",
        },
        lead = "On drakes, clear the constructs, then land on his platform and fight on foot (or from drakes).",
      },
      pl = {
        name = "Varos Cloudstrider",
        keys = {
          "Jego tarcza spada dopiero po zniszczeniu wszystkich 10 Centrifuge Constructs na pierścieniach.",
          "Azure Ring Captain oznacza podłogę promieniem (Arcane Beam) - zejdźcie z niego.",
          "Energize Cores: rdzenie strzelają ćwiartkami arkany - nie stójcie w aktywnej części.",
        },
        lead = "Na smokach wyczyśćcie konstrukty, potem lądujcie na jego platformie i walczcie pieszo (albo ze smoków).",
      },
    },
    {
      key = "urom",
      npc = { 27655 },
      en = {
        name = "Mage-Lord Urom",
        keys = {
          "He teleports between three platforms with trash packs before fighting in the middle - clear each one.",
          "Empowered Arcane Explosion: he teleports to the center and blasts - get out of range or line of sight.",
          "Frost Bomb and Time Bomb on players - healers top the Time Bomb target.",
        },
        lead = "Fought on foot. Stay grouped so the tank keeps the packs; at the end move out of his Arcane Explosion.",
      },
      pl = {
        name = "Mage-Lord Urom",
        keys = {
          "Teleportuje się między trzema platformami z paczkami trashu, zanim walczy na środku - czyśćcie każdą.",
          "Empowered Arcane Explosion: teleportuje się na środek i wybucha - wyjdźcie z zasięgu albo linii wzroku.",
          "Frost Bomb i Time Bomb na graczach - healerzy leczą cel Time Bomb.",
        },
        lead = "Walka pieszo. Trzymajcie się razem, żeby tank trzymał paczki; na końcu wychodźcie z Arcane Explosion.",
      },
    },
    {
      key = "eregos",
      npc = { 27656 },
      en = {
        name = "Ley-Guardian Eregos",
        keys = {
          "Fought on drakes. Amber stacks Shock Lance and uses Temporal Rift; Emerald keeps Leeching Poison up and heals.",
          "Planar Shift (at 60% and 20%): he becomes immune and Planar Anomalies chase you - fly away from them.",
          "Enraged Assault: Ruby uses Evasive Maneuvers / Amber uses Stop Time; Arcane Volley hits everyone.",
        },
        lead = "Check that everyone has the right drake and knows its buttons before the pull. Stop damage during Planar Shift.",
        hard = "Heroic achievements: 'Make It Count' (kill Eregos within 20 min of Drakos), 'Experienced Drake Rider', and 'Amber/Emerald/Ruby Void' (kill him without anyone on that drake).",
      },
      pl = {
        name = "Ley-Guardian Eregos",
        keys = {
          "Walka na smokach. Amber kumuluje Shock Lance i używa Temporal Rift; Emerald trzyma Leeching Poison i leczy.",
          "Planar Shift (na 60% i 20%): staje się odporny, a Planar Anomalies gonią was - odlatujcie od nich.",
          "Enraged Assault: Ruby używa Evasive Maneuvers / Amber Stop Time; Arcane Volley bije wszystkich.",
        },
        lead = "Przed pullem sprawdź, czy każdy ma właściwego smoka i zna jego przyciski. W czasie Planar Shift przestańcie bić.",
        hard = "Achievementy heroic: 'Make It Count' (Eregos w 20 min od Drakosa), 'Experienced Drake Rider' oraz 'Amber/Emerald/Ruby Void' (zabij go bez nikogo na danym smoku).",
      },
    },
  },
})
