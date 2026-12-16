-- RaidCompass data: Stratholme
local RC = RaidCompass

RC:RegisterInstance({
  key = "STRAT",
  order = 178,
  cat = "classic_d",
  level = "58-60",
  maps = {},
  zones = { "Stratholme" },
  en = {
    name = "Stratholme",
    info = "5-player ruined city in northern Eastern Plaguelands. Two halves: the Live side (Main Gate - Scarlet Crusade and Scourge, ends with Balnazzar) and the Undead side (Service Entrance - ziggurats, Ramstein, Baron Rivendare).",
    tips = {
      "Each side is a full run of its own. Agree on Live (Main Gate) or Undead (Service Entrance) before entering.",
      "Baron run: from the moment the Baron starts the event you have 45 minutes to reach him to save Ysida Harmon (quest 'Dead Man's Plea'). Plan a fast route through the ziggurats.",
      "Many quests: Tirion Fordring chain, 'Dead Man's Plea' (dungeon set upgrade), 'The Medallion of Faith' (Aurius), Argent Dawn quests in Light's Hope Chapel.",
      "Undead hit with plague and curses - bring cleansers and Holy Water (from crates) helps against groups.",
    },
    trivia = {
      "In Warcraft III Prince Arthas purged Stratholme to stop the plague; the Caverns of Time dungeon 'The Culling of Stratholme' replays that night.",
      "Grand Crusader Saidan Dathrohan, leader of the Scarlet Crusade, is really the dreadlord Balnazzar in disguise.",
      "Baron Rivendare, once a noble of Lordaeron, became one of the Lich King's death knights; his Deathcharger's Reins is a famous rare mount.",
      "Ramstein the Gorger guards the Slaughterhouse, where the Scourge stitches together its abominations.",
    },
  },
  pl = {
    name = "Stratholme",
    info = "Loch 5-osobowy - zrujnowane miasto na północy Eastern Plaguelands. Dwie połowy: strona Live (Main Gate - Scarlet Crusade i Plaga, kończy się na Balnazzarze) i strona Undead (Service Entrance - zigguraty, Ramstein, Baron Rivendare).",
    tips = {
      "Każda strona to osobny pełny run. Ustalcie przed wejściem: Live (Main Gate) czy Undead (Service Entrance).",
      "Baron run: od momentu, gdy Baron zacznie event, macie 45 minut, żeby do niego dotrzeć i uratować Ysidę Harmon (quest 'Dead Man's Plea'). Zaplanujcie szybką trasę przez zigguraty.",
      "Dużo questów: łańcuch Tiriona Fordringa, 'Dead Man's Plea' (ulepszenie setu lochowego), 'The Medallion of Faith' (Aurius), questy Argent Dawn z Light's Hope Chapel.",
      "Nieumarli rzucają zarazy i klątwy - weźcie osoby do czyszczenia; Holy Water (ze skrzyń) pomaga na grupy.",
    },
    trivia = {
      "W Warcraft III książę Arthas oczyścił Stratholme, żeby zatrzymać zarazę; loch 'The Culling of Stratholme' w Caverns of Time odtwarza tę noc.",
      "Grand Crusader Saidan Dathrohan, przywódca Scarlet Crusade, to tak naprawdę przebrany dreadlord Balnazzar.",
      "Baron Rivendare, niegdyś szlachcic Lordaeronu, został rycerzem śmierci Lich Kinga; jego Deathcharger's Reins to słynny rzadki wierzchowiec.",
      "Ramstein the Gorger strzeże Slaughterhouse, gdzie Plaga zszywa swoje abominacje.",
    },
  },
  bosses = {
    {
      key = "unforgiven",
      npc = { 10516 },
      en = {
        name = "The Unforgiven",
        keys = {
          "Live side. Appears after you kill the Vengeful Phantoms near his spot. Frost damage and slows.",
          "Tank holds him, ranged spread, healers keep up with frost damage.",
        },
        lead = "Live side, early in the run. Clear the area before triggering him.",
      },
      pl = {
        name = "The Unforgiven",
        keys = {
          "Strona Live. Pojawia się po zabiciu Vengeful Phantoms w jego miejscu. Obrażenia od mrozu i spowolnienia.",
          "Tank go trzyma, rangedzi rozproszeni, healerzy nadążają z leczeniem mrozu.",
        },
        lead = "Strona Live, wcześnie w runie. Wyczyść okolicę, zanim go wywołasz.",
      },
    },
    {
      key = "timmy",
      npc = { 10808 },
      en = {
        name = "Timmy the Cruel",
        keys = {
          "Live side, Crusaders' Square. Appears once all the undead in the square are dead.",
          "Ravenous Claw lowers the tank's armor; simple fight.",
        },
        lead = "Clear the square fully; he walks in from the side. Good blue loot.",
      },
      pl = {
        name = "Timmy the Cruel",
        keys = {
          "Strona Live, Crusaders' Square. Pojawia się, gdy zginą wszyscy nieumarli na placu.",
          "Ravenous Claw obniża pancerz tanka; prosta walka.",
        },
        lead = "Wyczyść cały plac; wchodzi z boku. Dobry niebieski łup.",
      },
    },
    {
      key = "willey",
      npc = { 10997 },
      en = {
        name = "Cannon Master Willey",
        keys = {
          "Live side. Summons Crimson Riflemen throughout the fight - kill or AoE them.",
          "Knock Away on the tank; Shoot at range.",
        },
        lead = "Fight in his yard, not near the next Scarlet packs. Assign one DPS to the riflemen.",
      },
      pl = {
        name = "Cannon Master Willey",
        keys = {
          "Strona Live. W trakcie walki wzywa Crimson Riflemen - zabijajcie ich lub AoE.",
          "Knock Away na tanka; strzela z dystansu.",
        },
        lead = "Walczcie na jego placu, z dala od kolejnych paczek Scarlet. Przydziel jednego DPS na strzelców.",
      },
    },
    {
      key = "galford",
      npc = { 10811 },
      en = {
        name = "Archivist Galford",
        keys = {
          "Live side, the Scarlet archive. Fire caster: Fire Nova and Burning Winds.",
          "Melee step out on Fire Nova; interrupt and kill fast.",
        },
        lead = "Clear the archive guards first. He is the last stop before the Scarlet Bastion and Balnazzar.",
      },
      pl = {
        name = "Archivist Galford",
        keys = {
          "Strona Live, archiwum Scarlet. Caster ognia: Fire Nova i Burning Winds.",
          "Melee wychodzi przy Fire Nova; przerywajcie i szybko zabijcie.",
        },
        lead = "Najpierw wyczyść strażników archiwum. To ostatni przystanek przed Scarlet Bastion i Balnazzarem.",
      },
    },
    {
      key = "balnazzar",
      npc = { 10812, 10813 },
      kill = { 10813 },
      en = {
        name = "Balnazzar",
        keys = {
          "Live side, end boss. Starts as Grand Crusader Dathrohan and transforms into the dreadlord Balnazzar.",
          "Psychic Scream fears, Domination mind-controls a player, Sleep and Shadow Shock. Fear Ward / Tremor Totem.",
        },
        lead = "Clear the chapel completely - fears into trash are the usual wipe. CC the mind-controlled player, do not kill them.",
        trivia = { "Balnazzar killed the real Saidan Dathrohan and took his place to secretly control the Scarlet Crusade." },
      },
      pl = {
        name = "Balnazzar",
        keys = {
          "Strona Live, ostatni boss. Zaczyna jako Grand Crusader Dathrohan i zmienia się w dreadlorda Balnazzara.",
          "Psychic Scream straszy, Domination przejmuje gracza, Sleep i Shadow Shock. Fear Ward / Tremor Totem.",
        },
        lead = "Wyczyść całą kaplicę - typowy wipe to fear w trash. Gracz pod kontrolą: CC, nie zabijać.",
        trivia = { "Balnazzar zabił prawdziwego Saidana Dathrohana i zajął jego miejsce, żeby potajemnie kierować Scarlet Crusade." },
      },
    },
    {
      key = "barthilas",
      npc = { 10435 },
      en = {
        name = "Magistrate Barthilas",
        keys = {
          "Undead side, near the first gates after the Service Entrance. Draining Blow, Crowd Pummel and Mighty Blow.",
          "Tank with back to a wall; simple fight.",
        },
        lead = "Undead side start. If you are doing a Baron run, keep moving - the timer matters.",
      },
      pl = {
        name = "Magistrate Barthilas",
        keys = {
          "Strona Undead, przy pierwszych bramach za Service Entrance. Draining Blow, Crowd Pummel i Mighty Blow.",
          "Tank plecami do ściany; prosta walka.",
        },
        lead = "Początek strony Undead. Przy Baron runie nie zwlekajcie - liczy się czas.",
      },
    },
    {
      key = "nerubenkan",
      npc = { 10437 },
      en = {
        name = "Nerub'enkan",
        keys = {
          "Undead side, first ziggurat. Nerubian: Encasing Webs and Crypt Scarabs - AoE the scarabs.",
          "Pierce Armor on the tank; heals focus the tank.",
        },
        lead = "Kill the acolytes outside the ziggurat first. Each ziggurat boss must die to open the Slaughterhouse.",
      },
      pl = {
        name = "Nerub'enkan",
        keys = {
          "Strona Undead, pierwszy ziggurat. Nerubianin: Encasing Webs i Crypt Scarabs - AoE na skarabeusze.",
          "Pierce Armor na tanka; healerzy skupieni na tanku.",
        },
        lead = "Najpierw zabijcie akolitów przed zigguratem. Każdy boss zigguratu musi zginąć, żeby otworzyć Slaughterhouse.",
      },
    },
    {
      key = "anastari",
      npc = { 10436 },
      en = {
        name = "Baroness Anastari",
        keys = {
          "Undead side, ziggurat. Banshee: Possess takes control of a player (she becomes untargetable) - CC or wait.",
          "Banshee Wail and Silence - spread a little, interrupt.",
        },
        lead = "Do not panic when someone is possessed - do not kill them, just CC them. Fear Ward helps.",
      },
      pl = {
        name = "Baroness Anastari",
        keys = {
          "Strona Undead, ziggurat. Banshee: Possess przejmuje gracza (ona znika jako cel) - CC albo przeczekajcie.",
          "Banshee Wail i Silence - rozstawcie się trochę, przerywajcie.",
        },
        lead = "Spokojnie, gdy kogoś opęta - nie zabijajcie go, tylko CC. Pomaga Fear Ward.",
      },
    },
    {
      key = "maleki",
      npc = { 10438 },
      en = {
        name = "Maleki the Pallid",
        keys = {
          "Undead side, ziggurat. Frostbolt, Drain Life and Ice Tomb (freezes a player).",
          "Interrupt Frostbolt and Drain Life; dispel Ice Tomb if possible.",
        },
        lead = "Fast kill with good interrupts. After the third ziggurat the Slaughterhouse gate opens.",
      },
      pl = {
        name = "Maleki the Pallid",
        keys = {
          "Strona Undead, ziggurat. Frostbolt, Drain Life i Ice Tomb (zamraża gracza).",
          "Przerywajcie Frostbolt i Drain Life; zdejmujcie Ice Tomb, jeśli się da.",
        },
        lead = "Szybka walka przy dobrych przerwaniach. Po trzecim zigguracie otwiera się brama Slaughterhouse.",
      },
    },
    {
      key = "ramstein",
      npc = { 10439 },
      en = {
        name = "Ramstein the Gorger",
        keys = {
          "Undead side, Slaughterhouse. Clear the abominations first, then Ramstein comes. Trample and Knockout.",
          "After he dies, a group of Black Guard Sentries runs in - be ready to fight them right away.",
        },
        lead = "Drink before the Ramstein pull and save AoE for the Black Guards afterward.",
      },
      pl = {
        name = "Ramstein the Gorger",
        keys = {
          "Strona Undead, Slaughterhouse. Najpierw abominacje, potem przychodzi Ramstein. Trample i Knockout.",
          "Po jego śmierci wbiega grupa Black Guard Sentries - bądźcie gotowi od razu.",
        },
        lead = "Napijcie się przed Ramsteinem i zostawcie AoE na Black Guardów po nim.",
      },
    },
    {
      key = "rivendare",
      npc = { 10440 },
      en = {
        name = "Baron Rivendare",
        keys = {
          "Undead side, end boss. Unholy Aura damages everyone, Mortal Strike and Cleave on the tank.",
          "He raises skeletons and uses Death Pact to sacrifice them and heal - AoE the skeletons fast.",
        },
        lead = "Fight in his room after clearing it; the doors close behind you. Healers watch the whole group (aura). The Deathcharger's Reins drop is rare - roll fairly.",
        trivia = { "Rivendare's death knight mount is one of the most famous rare drops in WoW history." },
      },
      pl = {
        name = "Baron Rivendare",
        keys = {
          "Strona Undead, ostatni boss. Unholy Aura rani wszystkich, Mortal Strike i Cleave na tanka.",
          "Wskrzesza szkielety i używa Death Pact, żeby je poświęcić i się uleczyć - szybko AoE na szkielety.",
        },
        lead = "Walka w jego sali po wyczyszczeniu; drzwi się za wami zamykają. Healerzy pilnują całej grupy (aura). Deathcharger's Reins wypada rzadko - rollujcie uczciwie.",
        trivia = { "Wierzchowiec rycerza śmierci Rivendare'a to jeden z najsłynniejszych rzadkich dropów w historii WoW." },
      },
    },
  },
})
