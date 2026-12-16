-- RaidCompass data: The Culling of Stratholme
local RC = RaidCompass

RC:RegisterInstance({
  key = "COS",
  order = 522,
  cat = "wotlk_d",
  level = "79-80",
  maps = { "CoTStratholme" },
  zones = { "The Culling of Stratholme" },
  en = {
    name = "The Culling of Stratholme",
    info = "5-player Caverns of Time dungeon in Tanaris. Help Arthas purge Stratholme while the Infinite Dragonflight tries to change history. Bosses: Meathook, Salramm the Fleshcrafter, Chrono-Lord Epoch, Infinite Corruptor (heroic, timed) and Mal'Ganis.",
    tips = {
      "Talk to Chromie at the entrance, take the Arcane Disruptor and use it at the 5 plagued grain crates in the town to start the event.",
      "Heroic: a 25-minute timer starts (Guardian of Time) - kill the Infinite Corruptor before it ends to earn the Reins of the Bronze Drake mount.",
      "After the first event, talking to Chromie again skips the intro on later runs (teleport near the city entrance).",
      "Arthas must survive; follow him through the houses after the waves and let him lead the way to Mal'Ganis.",
    },
    trivia = {
      "The dungeon recreates 'The Culling', a Warcraft III mission where Arthas purges plagued Stratholme and Uther and Jaina leave him.",
      "The Infinite Dragonflight tries to stop the purge so that Arthas never becomes the Lich King - and the timeline would collapse.",
      "In Warcraft III the mission asked the player to kill 100 zombies before Mal'Ganis did - the 'Zombiefest!' achievement is a nod to that.",
      "Mal'Ganis escapes here, and Arthas follows him to Northrend, where he takes up Frostmourne and kills him.",
    },
  },
  pl = {
    name = "The Culling of Stratholme",
    info = "Loch na 5 osób w Caverns of Time w Tanaris. Pomagacie Arthasowi oczyścić Stratholme, a Infinite Dragonflight próbuje zmienić historię. Bossowie: Meathook, Salramm the Fleshcrafter, Chrono-Lord Epoch, Infinite Corruptor (heroic, na czas) i Mal'Ganis.",
    tips = {
      "Porozmawiajcie z Chromie przy wejściu, weźcie Arcane Disruptor i użyjcie go przy 5 zarażonych skrzyniach ze zbożem w mieście, żeby zacząć event.",
      "Heroic: rusza licznik 25 minut (Guardian of Time) - zabijcie Infinite Corruptora przed końcem, żeby zdobyć wierzchowca Reins of the Bronze Drake.",
      "Po pierwszym przejściu rozmowa z Chromie pozwala pominąć intro (teleport przy wejściu do miasta).",
      "Arthas musi przeżyć; po falach idźcie za nim przez domy i pozwólcie mu prowadzić do Mal'Ganisa.",
    },
    trivia = {
      "Loch odtwarza 'The Culling', misję z Warcraft III, w której Arthas oczyszcza zarażone Stratholme, a Uther i Jaina go opuszczają.",
      "Infinite Dragonflight próbuje powstrzymać czystkę, by Arthas nigdy nie został Lich Kingiem - a linia czasu by się rozpadła.",
      "W Warcraft III misja polegała na zabiciu 100 zombie przed Mal'Ganisem - achievement 'Zombiefest!' to ukłon w tę stronę.",
      "Mal'Ganis tu ucieka, a Arthas ściga go do Northrend, gdzie bierze Frostmourne i go zabija.",
    },
  },
  bosses = {
    {
      key = "meathook",
      npc = { 26529 },
      en = {
        name = "Meathook",
        keys = {
          "Appears after wave 5 of the scourge waves in the streets.",
          "Constricting Chains roots and damages a player; Disease Expulsion hits nearby - cure disease.",
          "Frenzy at low health - burn him.",
        },
        lead = "Short tank-and-spank. Clear the waves quickly so Arthas and the group stay together.",
      },
      pl = {
        name = "Meathook",
        keys = {
          "Pojawia się po 5. fali Plagi na ulicach.",
          "Constricting Chains unieruchamia i rani gracza; Disease Expulsion bije w pobliżu - zdejmujcie choroby.",
          "Frenzy przy niskim HP - palcie go.",
        },
        lead = "Krótki tank-and-spank. Szybko czyśćcie fale, żeby Arthas i grupa trzymali się razem.",
      },
    },
    {
      key = "salramm",
      npc = { 26530 },
      en = {
        name = "Salramm the Fleshcrafter",
        keys = {
          "Appears after wave 10. Summons ghouls and makes them explode (Explode Ghoul) - kill or move away from ghouls.",
          "Curse of Twisted Flesh and Steal Flesh on players - decurse.",
          "Shadow Bolt on the tank - interrupt when possible.",
        },
        lead = "AoE the ghouls early so he has nothing to explode near the group.",
      },
      pl = {
        name = "Salramm the Fleshcrafter",
        keys = {
          "Pojawia się po 10. fali. Przyzywa ghule i je wysadza (Explode Ghoul) - zabijajcie je lub odsuńcie się.",
          "Curse of Twisted Flesh i Steal Flesh na graczach - zdejmujcie klątwy.",
          "Shadow Bolt na tanku - przerywajcie, gdy się da.",
        },
        lead = "Wcześnie AoE na ghule, żeby nie miał czego wysadzić przy grupie.",
      },
    },
    {
      key = "epoch",
      npc = { 26532 },
      en = {
        name = "Chrono-Lord Epoch",
        keys = {
          "Fought in the town hall after following Arthas through the burning houses. Time Warp slows the whole group.",
          "Curse of Exertion (decurse) and Wounding Strike on the tank - healers keep the tank up.",
          "Heroic: Time Stop freezes everyone - pre-heal.",
        },
        lead = "Simple fight; keep the tank topped through Wounding Strike.",
      },
      pl = {
        name = "Chrono-Lord Epoch",
        keys = {
          "Walka w ratuszu, po przejściu z Arthasem przez płonące domy. Time Warp spowalnia całą grupę.",
          "Curse of Exertion (zdejmujcie) i Wounding Strike na tanku - healerzy trzymają tanka.",
          "Heroic: Time Stop zamraża wszystkich - leczcie z wyprzedzeniem.",
        },
        lead = "Prosta walka; trzymajcie tanka na wysokim HP mimo Wounding Strike.",
      },
    },
    {
      key = "corruptor",
      npc = { 32273 },
      en = {
        name = "Infinite Corruptor",
        keys = {
          "Heroic only, timed: reach and kill him before the 25-minute Guardian of Time timer runs out.",
          "Corrupting Blight on players - cure disease. Void Strike on the tank.",
        },
        lead = "Do not waste time - skip optional trash, pull big. Kill the Corruptor before Mal'Ganis if the timer is tight.",
        hard = "Achievement 'The Culling of Time' for beating the timer; the Reins of the Bronze Drake mount is then guaranteed in the final chest.",
      },
      pl = {
        name = "Infinite Corruptor",
        keys = {
          "Tylko heroic, na czas: dojdźcie i zabijcie go, zanim skończy się 25-minutowy licznik Guardian of Time.",
          "Corrupting Blight na graczach - zdejmujcie choroby. Void Strike na tanku.",
        },
        lead = "Nie traćcie czasu - pomijajcie zbędny trash, pullujcie duże paczki. Przy ciasnym czasie zabijcie Corruptora przed Mal'Ganisem.",
        hard = "Achievement 'The Culling of Time' za zmieszczenie się w czasie; wierzchowiec Reins of the Bronze Drake jest wtedy pewny w końcowej skrzyni.",
      },
    },
    {
      key = "malganis",
      npc = { 26533 },
      kill = {},
      en = {
        name = "Mal'Ganis",
        keys = {
          "Carrion Swarm (frontal cone) - face him away. Mind Blast and Sleep on players - dispel Sleep.",
          "Vampiric Touch: his damage heals him - purge or spellsteal it if you can.",
          "He escapes at low health instead of dying - the chest appears.",
        },
        lead = "Arthas fights alongside you. Mark the encounter done manually when he flees.",
        hard = "Achievement 'Zombiefest!' (normal): kill 100 Risen Zombies within 1 minute during the street event.",
        trivia = { "'Your journey has just begun, young prince' - Mal'Ganis' parting words lead Arthas to Northrend." },
      },
      pl = {
        name = "Mal'Ganis",
        keys = {
          "Carrion Swarm (stożek przed nim) - obróć go od grupy. Mind Blast i Sleep na graczach - dispelujcie Sleep.",
          "Vampiric Touch: jego obrażenia go leczą - purge albo spellsteal, jeśli możecie.",
          "Przy niskim HP ucieka zamiast zginąć - pojawia się skrzynia.",
        },
        lead = "Arthas walczy razem z wami. Gdy Mal'Ganis ucieknie, zalicz walkę ręcznie.",
        hard = "Achievement 'Zombiefest!' (normal): zabij 100 Risen Zombies w ciągu minuty podczas eventu na ulicach.",
        trivia = { "Pożegnalne słowa Mal'Ganisa o tym, że podróż księcia dopiero się zaczyna, prowadzą Arthasa do Northrend." },
      },
    },
  },
})
