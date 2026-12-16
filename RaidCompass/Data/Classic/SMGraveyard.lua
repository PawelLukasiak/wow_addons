-- RaidCompass data: Scarlet Monastery - Graveyard
local RC = RaidCompass

RC:RegisterInstance({
  key = "SMGY",
  order = 112,
  cat = "classic_d",
  level = "26-36",
  maps = {},
  zones = { "Scarlet Monastery" },
  en = {
    name = "Scarlet Monastery: Graveyard",
    info = "First and lowest wing of the Scarlet Monastery in north-eastern Tirisfal Glades. All four wings report the zone 'Scarlet Monastery', so pick the wing manually if detection shows the wrong one. Bosses: Interrogator Vishas, Bloodmage Thalnos and rare spawns.",
    tips = {
      "Horde quests: Vorrel's Revenge (Monika Sengutz, Tarren Mill - kill Vishas), Into the Scarlet Monastery (Varimathras, Undercity, covers the deeper wings), Hearts of Zeal (Master Apothecary Faranell).",
      "Short wing - 20-30 minutes. Undead and Scarlet mobs; ghosts are immune to some CC.",
      "Use it as a warm-up: the Library, Armory and Cathedral are much harder at similar levels.",
      "In 3.3.5a the Headless Horseman is summoned here during Hallow's End (October) via the Dungeon Finder at level 80 - see the seasonal entry.",
    },
    trivia = {
      "The Scarlet Crusade, a fanatical order founded after the fall of Lordaeron, uses the monastery as its main stronghold in Tirisfal.",
      "The graveyard holds the Crusade's dead - and the undead it failed to keep down.",
      "Bloodmage Thalnos is a former Scarlet mage who rose again as undead inside his own crypt.",
    },
  },
  pl = {
    name = "Scarlet Monastery: Graveyard",
    info = "Pierwsze i najniższe skrzydło Scarlet Monastery w północno-wschodnim Tirisfal Glades. Wszystkie cztery skrzydła mają strefę 'Scarlet Monastery', więc jeśli wykrywanie pokaże złe skrzydło, wybierz je ręcznie. Bossowie: Interrogator Vishas, Bloodmage Thalnos i rzadkie spawny.",
    tips = {
      "Questy Hordy: Vorrel's Revenge (Monika Sengutz, Tarren Mill - zabij Vishasa), Into the Scarlet Monastery (Varimathras, Undercity, obejmuje dalsze skrzydła), Hearts of Zeal (Master Apothecary Faranell).",
      "Krótkie skrzydło - 20-30 minut. Nieumarli i moby Scarlet; duchy są odporne na część CC.",
      "Traktujcie je jako rozgrzewkę: Library, Armory i Cathedral są dużo trudniejsze na podobnym poziomie.",
      "W 3.3.5a podczas Hallow's End (październik) przywołuje się tu Headless Horsemana przez Dungeon Finder na 80 poziomie - zob. wpis sezonowy.",
    },
    trivia = {
      "Szkarłatna Krucjata, fanatyczny zakon założony po upadku Lordaeronu, używa klasztoru jako głównej twierdzy w Tirisfal.",
      "Na cmentarzu leżą zmarli Krucjaty - i nieumarli, których nie udało się utrzymać w grobach.",
      "Bloodmage Thalnos to dawny mag Szkarłatnych, który powstał jako nieumarły w swojej własnej krypcie.",
    },
  },
  bosses = {
    {
      key = "vishas",
      npc = { 3983 },
      en = {
        name = "Interrogator Vishas",
        keys = {
          "Interrogator in the torture room - Shadow Word: Pain on random players, dispel it.",
          "Kill him for Vorrel's Revenge (Horde).",
        },
        lead = "Easy boss. Clear the Scarlet guards on the stairs first.",
      },
      pl = {
        name = "Interrogator Vishas",
        keys = {
          "Inkwizytor w sali tortur - Shadow Word: Pain na losowych graczy, zdejmujcie.",
          "Zabijcie go do Vorrel's Revenge (Horda).",
        },
        lead = "Łatwy boss. Najpierw wyczyść strażników Scarlet na schodach.",
      },
    },
    {
      key = "ironspine",
      npc = { 6489 },
      en = {
        name = "Ironspine",
        keys = {
          "Rare skeleton - Poison Cloud and Curse of Weakness; step out of the cloud.",
          "Not always present.",
        },
        lead = "Optional rare in the graveyard. Kill him if he is up.",
      },
      pl = {
        name = "Ironspine",
        keys = {
          "Rzadki szkielet - Poison Cloud i Curse of Weakness; wyjdźcie z chmury.",
          "Nie zawsze jest.",
        },
        lead = "Opcjonalny rzadki boss na cmentarzu. Jeśli jest, zabijcie.",
      },
    },
    {
      key = "azshir",
      npc = { 6490 },
      en = {
        name = "Azshir the Sleepless",
        keys = {
          "Rare ghost - Terrify fears and Soul Siphon drains health.",
          "Not always present.",
        },
        lead = "Optional rare. Fear Ward / Tremor Totem help.",
      },
      pl = {
        name = "Azshir the Sleepless",
        keys = {
          "Rzadki duch - Terrify straszy, Soul Siphon wysysa zdrowie.",
          "Nie zawsze jest.",
        },
        lead = "Opcjonalny rzadki boss. Fear Ward / Tremor Totem pomagają.",
      },
    },
    {
      key = "fallenchampion",
      npc = { 6488 },
      en = {
        name = "Fallen Champion",
        keys = {
          "Rare undead knight - hits hard with Rend-like bleeds.",
          "Not always present.",
        },
        lead = "Optional rare. Simple tank-and-spank.",
      },
      pl = {
        name = "Fallen Champion",
        keys = {
          "Rzadki nieumarły rycerz - mocno bije i zadaje krwawienia.",
          "Nie zawsze jest.",
        },
        lead = "Opcjonalny rzadki boss. Prosta walka.",
      },
    },
    {
      key = "thalnos",
      npc = { 4543 },
      en = {
        name = "Bloodmage Thalnos",
        keys = {
          "Undead mage at the end of the crypt - Flame Spike on the ground, Fire Nova around him, Shadow Bolt.",
          "Step out of Flame Spike; casters stay at range.",
        },
        lead = "Last boss of the wing. Watch the healer's position - Fire Nova punishes standing close.",
      },
      pl = {
        name = "Bloodmage Thalnos",
        keys = {
          "Nieumarły mag na końcu krypty - Flame Spike na ziemi, Fire Nova wokół niego, Shadow Bolt.",
          "Wychodźcie z Flame Spike; casterzy na dystans.",
        },
        lead = "Ostatni boss skrzydła. Pilnuj pozycji healera - Fire Nova karze za stanie blisko.",
      },
    },
    {
      key = "horseman",
      npc = { 23682 },
      en = {
        name = "Headless Horseman",
        keys = {
          "Seasonal (Hallow's End, level 80 via Dungeon Finder). Summoned at the Loosely Turned Soil.",
          "When his body loses health his head flies off - kill the head; the body regenerates meanwhile.",
          "Pulsing Pumpkins spawn in the last phase - AoE them down quickly.",
          "Conflagration sets a player on fire - healer, top him up.",
        },
        lead = "Only during Hallow's End. Have tanks pick up pumpkins in the last phase; one loot bag per day per player.",
        trivia = { "The Headless Horseman encounter was added for Hallow's End in patch 2.2.2 (2007) and became a level 80 Dungeon Finder holiday boss in patch 3.3." },
      },
      pl = {
        name = "Headless Horseman",
        keys = {
          "Sezonowy (Hallow's End, 80 poziom przez Dungeon Finder). Przywoływany przy Loosely Turned Soil.",
          "Gdy ciało straci HP, głowa odlatuje - zabijcie głowę; ciało w tym czasie się regeneruje.",
          "W ostatniej fazie pojawiają się Pulsing Pumpkins - szybko je wybijcie AoE.",
          "Conflagration podpala gracza - healer, dociągnij go.",
        },
        lead = "Tylko podczas Hallow's End. W ostatniej fazie tank zbiera dynie; jeden worek z łupem dziennie na gracza.",
        trivia = { "Walkę z Headless Horsemanem dodano na Hallow's End w patchu 2.2.2 (2007), a w patchu 3.3 stał się świątecznym bossem 80 poziomu w Dungeon Finderze." },
      },
    },
  },
})
