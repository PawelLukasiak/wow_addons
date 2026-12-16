-- RaidCompass data: Dire Maul West
local RC = RaidCompass

RC:RegisterInstance({
  key = "DMW",
  order = 168,
  cat = "classic_d",
  level = "57-60",
  maps = {},
  zones = { "Dire Maul" },
  en = {
    name = "Dire Maul: West",
    info = "5-player western wing (Capital Gardens) of Dire Maul in Feralas. Home of the last Highborne, the Shen'dralar, who keep the demon Immol'thar imprisoned behind five pylons. All wings share the zone 'Dire Maul', so pick the wing manually.",
    tips = {
      "You need the Crescent Key (from Pusillin in DM East) or a rogue to open the inner doors.",
      "Turn in Librams (Libram of Rapidity, Focus, Protection...) at the Shen'dralar library for good head/leg enchants.",
      "Five pylons around the gardens each have elemental guardians; destroy all five to drop Immol'thar's shield.",
      "Warlocks do part of the Dreadsteed epic mount quest here (summoning Lord Hel'nurath).",
    },
    trivia = {
      "The Shen'dralar drain power from the imprisoned demon Immol'thar to keep their magic alive.",
      "Prince Tortheldrin rules the Shen'dralar and has kept his people alive for ten thousand years by any means necessary.",
      "The Athenaeum library of Dire Maul holds class books and tomes sought by players for years.",
    },
  },
  pl = {
    name = "Dire Maul: West",
    info = "Loch 5-osobowy - zachodnie skrzydło (Capital Gardens) Dire Maul w Feralas. Dom ostatnich Highborne, Shen'dralar, którzy trzymają demona Immol'thara uwięzionego za pięcioma pylonami. Wszystkie skrzydła mają strefę 'Dire Maul', więc wybierz skrzydło ręcznie.",
    tips = {
      "Do wewnętrznych drzwi potrzebny jest Crescent Key (z Pusillina w DM East) albo łotr.",
      "Oddawajcie Libramy (Libram of Rapidity, Focus, Protection...) w bibliotece Shen'dralar - dobre zaklęcia na głowę/nogi.",
      "Pięć pylonów w ogrodach ma strażników-żywiołaki; zniszczcie wszystkie pięć, żeby zdjąć tarczę Immol'thara.",
      "Warlocki robią tu część questa na epickiego wierzchowca Dreadsteed (przywołanie Lorda Hel'nuratha).",
    },
    trivia = {
      "Shen'dralar czerpią moc z uwięzionego demona Immol'thara, żeby utrzymać swoją magię.",
      "Prince Tortheldrin rządzi Shen'dralar i od dziesięciu tysięcy lat utrzymuje swój lud przy życiu wszelkimi sposobami.",
      "Biblioteka Athenaeum w Dire Maul kryje księgi klasowe i tomy, których gracze szukali latami.",
    },
  },
  bosses = {
    {
      key = "tendris",
      npc = { 11489 },
      en = {
        name = "Tendris Warpwood",
        keys = {
          "Treant boss with Ancient Warpwood treant guards. Entangle roots players, Trample hits around him.",
          "Kill or pull the guards away first; tank Tendris, others stay behind.",
        },
        lead = "Pull carefully - the treants around him are linked to the fight in many cases.",
      },
      pl = {
        name = "Tendris Warpwood",
        keys = {
          "Boss-drzewiec ze strażą Ancient Warpwood. Entangle unieruchamia, Trample bije wokół niego.",
          "Najpierw zabijcie lub odciągnijcie strażników; tank bierze Tendrisa, reszta za nim.",
        },
        lead = "Pulluj ostrożnie - drzewce wokół niego często dołączają do walki.",
      },
    },
    {
      key = "illyanna",
      npc = { 11488 },
      en = {
        name = "Illyanna Ravenoak",
        keys = {
          "Elf huntress with her bear Ferra. Volley, Concussive Shot and Immolation Trap.",
          "Tank the bear, burn Illyanna (or kill the bear first if healing is weak). Spread out for Volley.",
        },
        lead = "Fight on the stairs or in the courtyard away from the pylon guardians.",
      },
      pl = {
        name = "Illyanna Ravenoak",
        keys = {
          "Elfka-łowczyni z niedźwiedziem Ferrą. Volley, Concussive Shot i Immolation Trap.",
          "Tank bierze niedźwiedzia, palcie Illyannę (albo najpierw niedźwiedzia, jeśli leczenie słabe). Rozproszcie się na Volley.",
        },
        lead = "Walczcie na schodach albo na dziedzińcu, z dala od strażników pylonów.",
      },
    },
    {
      key = "kalendris",
      npc = { 11487 },
      en = {
        name = "Magister Kalendris",
        keys = {
          "Shadow caster: Mind Blast, Shadow Word: Pain and Dominate Mind. Interrupt his casts.",
          "CC or wait out the mind-controlled player; do not kill them.",
        },
        lead = "Clear the hall before him. Short fight with good interrupts.",
      },
      pl = {
        name = "Magister Kalendris",
        keys = {
          "Caster cienia: Mind Blast, Shadow Word: Pain i Dominate Mind. Przerywajcie czary.",
          "Gracz pod kontrolą umysłu: CC albo przeczekajcie, nie zabijajcie go.",
        },
        lead = "Wyczyść korytarz przed nim. Krótka walka przy dobrych przerwaniach.",
      },
    },
    {
      key = "immolthar",
      npc = { 11496 },
      en = {
        name = "Immol'thar",
        keys = {
          "Destroy all five pylons first. Infected Bite stacks on the tank, Trample hits around him.",
          "Eye of Immol'thar adds appear - kill them. He can teleport players (Portal of Immol'thar).",
        },
        lead = "Optional but recommended for loot. Killing him also unlocks the way to Prince Tortheldrin. Full mana before the pull.",
      },
      pl = {
        name = "Immol'thar",
        keys = {
          "Najpierw zniszczcie pięć pylonów. Infected Bite kumuluje się na tanku, Trample bije wokół.",
          "Pojawiają się Eye of Immol'thar - zabijajcie je. Potrafi teleportować graczy (Portal of Immol'thar).",
        },
        lead = "Opcjonalny, ale warto dla łupu. Jego śmierć otwiera też drogę do Prince'a Tortheldrina. Pełna mana przed pullem.",
      },
    },
    {
      key = "tortheldrin",
      npc = { 11486 },
      en = {
        name = "Prince Tortheldrin",
        keys = {
          "Highborne prince: Whirlwind (melee step out), Arcane Blast and Counterspell.",
          "Tank him away from his Shen'dralar ancients; burn him fast.",
        },
        lead = "He becomes hostile after Immol'thar dies. Clear the guards around his throne first.",
      },
      pl = {
        name = "Prince Tortheldrin",
        keys = {
          "Książę Highborne: Whirlwind (melee wychodzi), Arcane Blast i Counterspell.",
          "Tank trzyma go z dala od Shen'dralar ancients; palcie go szybko.",
        },
        lead = "Staje się wrogi po śmierci Immol'thara. Najpierw wyczyść strażników wokół tronu.",
      },
    },
  },
})
