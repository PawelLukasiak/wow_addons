-- RaidCompass data: Blackfathom Deeps
local RC = RaidCompass

RC:RegisterInstance({
  key = "BFD",
  order = 108,
  cat = "classic_d",
  level = "24-32",
  maps = {},
  zones = { "Blackfathom Deeps" },
  en = {
    name = "Blackfathom Deeps",
    info = "5-player dungeon on the Ashenvale coast (Zoram Strand); the entrance is under water in the ruined temple. Naga, murlocs and the Twilight's Hammer cult; final boss the hydra Aku'mai.",
    tips = {
      "Much of the dungeon is swimming - bring water breathing if you can and watch your breath bar near the entrance.",
      "Alliance quests: Knowledge in the Deeps (Gerrig Bonegrip, Ironforge), Researching the Corruption (Gershala Nightwhisper, Auberdine), In Search of Thaelrid, Blackfathom Villainy. Horde: Allegiance to the Old Gods, Amongst the Ruins (Fathom Core), Blackfathom Villainy.",
      "After Twilight Lord Kelris, light the four fires (Fire of Aku'mai) on the altar - each spawns a wave of adds. Kill each wave before lighting the next; the door to Aku'mai opens after the last.",
      "Twilight Acolytes heal and Twilight Aquamancers summon water elementals - kill casters first.",
    },
    trivia = {
      "Blackfathom Deeps was once a temple to the moon goddess Elune, swallowed by the sea after the Sundering of the World.",
      "The Twilight's Hammer cult worships the Old Gods here; Aku'mai is a great hydra serving them.",
      "Naga led by Lady Sarevess also seek an ancient artifact hidden in the flooded halls.",
    },
  },
  pl = {
    name = "Blackfathom Deeps",
    info = "Loch dla 5 osób na wybrzeżu Ashenvale (Zoram Strand); wejście jest pod wodą w ruinach świątyni. Nagi, murloki i kult Twilight's Hammer; ostatni boss to hydra Aku'mai.",
    tips = {
      "Dużo pływania - jeśli możecie, weźcie oddychanie pod wodą i pilnujcie paska oddechu przy wejściu.",
      "Questy Przymierza: Knowledge in the Deeps (Gerrig Bonegrip, Ironforge), Researching the Corruption (Gershala Nightwhisper, Auberdine), In Search of Thaelrid, Blackfathom Villainy. Horda: Allegiance to the Old Gods, Amongst the Ruins (Fathom Core), Blackfathom Villainy.",
      "Po Twilight Lordzie Kelrisie zapalcie cztery ognie (Fire of Aku'mai) przy ołtarzu - każdy przywołuje falę mobów. Zabijcie falę, zanim zapalicie kolejny; po ostatnim otwierają się drzwi do Aku'mai.",
      "Twilight Acolyte leczą, a Twilight Aquamancery przyzywają żywiołaki wody - najpierw casterzy.",
    },
    trivia = {
      "Blackfathom Deeps było niegdyś świątynią bogini księżyca Elune, którą pochłonęło morze po Rozbiciu Świata.",
      "Kult Twilight's Hammer czci tu Przedwiecznych Bogów; Aku'mai to wielka hydra na ich usługach.",
      "Nagi pod wodzą Lady Sarevess szukają starożytnego artefaktu ukrytego w zalanych salach.",
    },
  },
  bosses = {
    {
      key = "ghamoora",
      npc = { 4887 },
      en = {
        name = "Ghamoo-ra",
        keys = {
          "Giant turtle on the beach - Trample hits everyone around; ranged stay back.",
          "High armor, so casters do most of the work.",
        },
        lead = "Easy first boss. Pull him out of the water so melee can fight properly.",
      },
      pl = {
        name = "Ghamoo-ra",
        keys = {
          "Wielki żółw na plaży - Trample trafia wszystkich wokół; rangedzi z tyłu.",
          "Dużo pancerza, więc casterzy robią większość roboty.",
        },
        lead = "Łatwy pierwszy boss. Wyciągnijcie go z wody, żeby melee mogli normalnie walczyć.",
      },
    },
    {
      key = "sarevess",
      npc = { 4831 },
      en = {
        name = "Lady Sarevess",
        keys = {
          "Naga with two guards - Forked Lightning hits players in front of her, Frost Nova roots.",
          "Slow (Frost Nova) can trap melee - step out when it fades. Kill or CC the guards.",
        },
        lead = "Pull her to the tank and keep the group to her sides or back.",
      },
      pl = {
        name = "Lady Sarevess",
        keys = {
          "Naga z dwoma strażnikami - Forked Lightning trafia graczy przed nią, Frost Nova unieruchamia.",
          "Frost Nova może przytrzymać melee - odejdźcie, gdy minie. Strażników zabijcie lub kontrolujcie.",
        },
        lead = "Ściągnij ją na tanka, a grupa niech stoi z boków lub za nią.",
      },
    },
    {
      key = "gelihast",
      npc = { 6243 },
      en = {
        name = "Gelihast",
        keys = {
          "Murloc leader in a cave full of murlocs - clear the room carefully first.",
          "Shadowstrike / Net on the tank; simple fight.",
        },
        lead = "Murlocs flee and bring friends - kill runners quickly.",
      },
      pl = {
        name = "Gelihast",
        keys = {
          "Przywódca murloków w jaskini pełnej murloków - najpierw ostrożnie wyczyśćcie salę.",
          "Shadowstrike / Net na tanka; prosta walka.",
        },
        lead = "Murloki uciekają i ściągają kolegów - szybko zabijajcie uciekinierów.",
      },
    },
    {
      key = "jett",
      npc = { 12902 },
      en = {
        name = "Lorgus Jett",
        keys = {
          "Rare Twilight's Hammer shaman with a totem - kill the totem, interrupt Lightning Bolt.",
          "Not always present.",
        },
        lead = "Optional rare. Kill him if he is up.",
      },
      pl = {
        name = "Lorgus Jett",
        keys = {
          "Rzadki szaman Twilight's Hammer z totemem - zniszczcie totem, przerywajcie Lightning Bolt.",
          "Nie zawsze jest.",
        },
        lead = "Opcjonalny rzadki boss. Zabijcie, jeśli jest.",
      },
    },
    {
      key = "aquanis",
      npc = { 12876 },
      en = {
        name = "Baron Aquanis",
        keys = {
          "Horde only: use the Fathom Stone in the water to summon him; he drops the Strange Water Globe quest item.",
          "Water elemental with Frostbolt - interrupt and kite out of the water if needed.",
        },
        lead = "Optional, Horde quest boss. Fight him in shallow water so melee can reach.",
      },
      pl = {
        name = "Baron Aquanis",
        keys = {
          "Tylko Horda: użyjcie Fathom Stone w wodzie, aby go przywołać; wypada z niego przedmiot do questa.",
          "Żywiołak wody z Frostboltem - przerywajcie, w razie potrzeby wyciągnijcie go z wody.",
        },
        lead = "Opcjonalny boss do questa Hordy. Walczcie w płytkiej wodzie, by melee mogli go sięgnąć.",
      },
    },
    {
      key = "kelris",
      npc = { 4832 },
      en = {
        name = "Twilight Lord Kelris",
        keys = {
          "Sleep on a random player and Mind Blast - dispel Sleep from the healer.",
          "Loot his head for Blackfathom Villainy. Then light the four altar fires one by one.",
        },
        lead = "Clear the cultists in the altar room first. After him, prepare for four waves of adds at the fires - rest between waves.",
      },
      pl = {
        name = "Twilight Lord Kelris",
        keys = {
          "Sleep na losowego gracza i Mind Blast - zdejmujcie Sleep z healera.",
          "Zabierzcie jego głowę do Blackfathom Villainy. Potem zapalajcie po kolei cztery ognie przy ołtarzu.",
        },
        lead = "Najpierw wyczyść kultystów w sali ołtarza. Po nim przygotujcie się na cztery fale przy ogniach - odpoczywajcie między nimi.",
      },
    },
    {
      key = "serrakis",
      npc = { 4830 },
      en = {
        name = "Old Serra'kis",
        keys = {
          "Giant shark in the flooded room - fought under water, so watch your breath.",
          "Tank keeps him off the healer; easy otherwise.",
        },
        lead = "Optional. Fight near the surface so people can come up for air.",
      },
      pl = {
        name = "Old Serra'kis",
        keys = {
          "Ogromny rekin w zalanej sali - walka pod wodą, pilnujcie oddechu.",
          "Tank trzyma go z dala od healera; poza tym łatwy.",
        },
        lead = "Opcjonalny. Walczcie blisko powierzchni, by można było zaczerpnąć powietrza.",
      },
    },
    {
      key = "akumai",
      npc = { 4829 },
      en = {
        name = "Aku'mai",
        keys = {
          "Poison Cloud on the ground - step out of it at once.",
          "Frenzy at low health - healer, save mana and cooldowns for the end.",
          "Clear the Aku'mai Snapjaws/Servants in the lair before engaging.",
        },
        lead = "Final boss. Kill the turtles in the cave first, then pull Aku'mai so the cloud never covers the healer.",
      },
      pl = {
        name = "Aku'mai",
        keys = {
          "Poison Cloud na ziemi - natychmiast z niej wychodźcie.",
          "Frenzy przy niskim HP - healer, zostaw manę i cooldowny na koniec.",
          "Przed walką wyczyśćcie Snapjawy/Servanty w legowisku.",
        },
        lead = "Ostatni boss. Najpierw żółwie w jaskini, potem pull Aku'mai tak, by chmura nigdy nie pokryła healera.",
      },
    },
  },
})
