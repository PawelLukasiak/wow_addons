-- RaidCompass data: The Stockade
local RC = RaidCompass

RC:RegisterInstance({
  key = "STOCKS",
  order = 110,
  cat = "classic_d",
  level = "24-32",
  maps = {},
  zones = { "The Stockade" },
  en = {
    name = "The Stockade",
    info = "5-player dungeon: the Stormwind City prison, taken over in a riot led by the Defias Bazil Thredd. Short corridors with cells, five bosses plus a rare. Practically Alliance-only.",
    tips = {
      "Quests: The Stockade Riots (Warden Thelwater, at the entrance), Quell The Uprising, What Comes Around... (Targorr, Lakeshire), Crime and Punishment (Dextren Ward, Darkshire), The Fury Runs Deep (Kam Deepfury, Dun Modr), The Color of Blood (Nikova Raskol, Stormwind).",
      "Mobs stand in dense groups in the cells and runners pull more - mark targets and pull in small pieces.",
      "Very short: 15-25 minutes for a decent group. Good place to farm quests in one go.",
    },
    trivia = {
      "The Stockade sits inside Stormwind City itself; the prisoners rioted and the guards sealed them inside.",
      "Bazil Thredd is a Defias agent - his riot is tied to Edwin VanCleef's Brotherhood from the Deadmines.",
      "Kam Deepfury is a Dark Iron dwarf held for his part in the attack on the Thandol Span between Dun Morogh and the Arathi Highlands.",
    },
  },
  pl = {
    name = "The Stockade",
    info = "Loch dla 5 osób: więzienie w Stormwind City, przejęte w buncie przez Bazila Thredda z Defias. Krótkie korytarze z celami, pięciu bossów i rzadki spawn. W praktyce tylko dla Przymierza.",
    tips = {
      "Questy: The Stockade Riots (Warden Thelwater przy wejściu), Quell The Uprising, What Comes Around... (Targorr, Lakeshire), Crime and Punishment (Dextren Ward, Darkshire), The Fury Runs Deep (Kam Deepfury, Dun Modr), The Color of Blood (Nikova Raskol, Stormwind).",
      "Moby stoją gęsto w celach, a uciekinierzy ściągają kolejne - oznaczajcie cele i pullujcie małymi porcjami.",
      "Bardzo krótki: 15-25 minut dla sprawnej grupy. Dobre miejsce na zrobienie questów za jednym razem.",
    },
    trivia = {
      "The Stockade znajduje się w samym Stormwind; więźniowie się zbuntowali, a strażnicy zamknęli ich w środku.",
      "Bazil Thredd to agent Defias - jego bunt łączy się z Bractwem Edwina VanCleefa z Deadmines.",
      "Kam Deepfury to krasnolud Dark Iron więziony za udział w ataku na Thandol Span między Dun Morogh a Arathi Highlands.",
    },
  },
  bosses = {
    {
      key = "targorr",
      npc = { 1696 },
      en = {
        name = "Targorr the Dread",
        keys = {
          "Orc prisoner - Frenzy at low health. Simple tank-and-spank.",
          "Loot his head for What Comes Around... (Lakeshire).",
        },
        lead = "First boss in the left corridor. Clear the cells around him first.",
      },
      pl = {
        name = "Targorr the Dread",
        keys = {
          "Ork więzień - Frenzy przy niskim HP. Prosta walka.",
          "Zabierzcie jego głowę do What Comes Around... (Lakeshire).",
        },
        lead = "Pierwszy boss w lewym korytarzu. Najpierw wyczyśćcie cele wokół niego.",
      },
    },
    {
      key = "kam",
      npc = { 1666 },
      en = {
        name = "Kam Deepfury",
        keys = {
          "Dark Iron dwarf - Shield Slam and Defensive Stance, slow to kill.",
          "Loot his head for The Fury Runs Deep.",
        },
        lead = "Easy, just tanky. Make sure everyone with the quest is in range for credit.",
      },
      pl = {
        name = "Kam Deepfury",
        keys = {
          "Krasnolud Dark Iron - Shield Slam i Defensive Stance, długo się go bije.",
          "Zabierzcie jego głowę do The Fury Runs Deep.",
        },
        lead = "Łatwy, tylko wytrzymały. Wszyscy z questem niech będą w zasięgu.",
      },
    },
    {
      key = "hamhock",
      npc = { 1717 },
      en = {
        name = "Hamhock",
        keys = {
          "Ogre with Chain Lightning and Bloodlust - spread a little, purge/dispel Bloodlust if you can.",
          "Easy with a steady tank.",
        },
        lead = "Pull him away from nearby cells to avoid adds.",
      },
      pl = {
        name = "Hamhock",
        keys = {
          "Ogr z Chain Lightning i Bloodlust - trochę się rozstawcie, zdejmijcie Bloodlust, jeśli możecie.",
          "Łatwy przy pewnym tanku.",
        },
        lead = "Odciągnij go od pobliskich cel, żeby uniknąć dodatków.",
      },
    },
    {
      key = "bazil",
      npc = { 1716 },
      en = {
        name = "Bazil Thredd",
        keys = {
          "Riot leader at the end of the right corridor - Smoke Bomb stuns, Battle Command buffs him.",
          "Loot his head for The Stockade Riots.",
        },
        lead = "Clear his cellblock first. Main quest kill of the instance.",
      },
      pl = {
        name = "Bazil Thredd",
        keys = {
          "Przywódca buntu na końcu prawego korytarza - Smoke Bomb ogłusza, Battle Command go wzmacnia.",
          "Zabierzcie jego głowę do The Stockade Riots.",
        },
        lead = "Najpierw wyczyść jego blok cel. Główny questowy boss lochu.",
      },
    },
    {
      key = "dextren",
      npc = { 1663 },
      en = {
        name = "Dextren Ward",
        keys = {
          "Human prisoner with Intimidating Shout (fear) - stay together so feared players don't pull more.",
          "Loot his hand for Crime and Punishment.",
        },
        lead = "Clear nearby cells before the pull - a fear can run someone into a fresh pack.",
      },
      pl = {
        name = "Dextren Ward",
        keys = {
          "Ludzki więzień z Intimidating Shout (fear) - trzymajcie się razem, by przestraszeni nie ściągali mobów.",
          "Zabierzcie jego dłoń do Crime and Punishment.",
        },
        lead = "Przed pullem wyczyść pobliskie cele - fear może wpędzić kogoś w świeżą grupę.",
      },
    },
    {
      key = "bruegal",
      npc = { 1720 },
      en = {
        name = "Bruegal Ironknuckle",
        keys = {
          "Rare spawn in the cell corridors - hits hard but no special tricks.",
          "Drops nice blue items; not always present.",
        },
        lead = "Rare elite. Kill him if he is up.",
      },
      pl = {
        name = "Bruegal Ironknuckle",
        keys = {
          "Rzadki spawn w korytarzach - mocno bije, bez specjalnych sztuczek.",
          "Wypadają z niego fajne niebieskie przedmioty; nie zawsze jest.",
        },
        lead = "Rzadki elitarny mob. Jeśli jest, zabijcie.",
      },
    },
  },
})
