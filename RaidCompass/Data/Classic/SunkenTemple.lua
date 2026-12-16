-- RaidCompass data: Temple of Atal'Hakkar (Sunken Temple)
local RC = RaidCompass

RC:RegisterInstance({
  key = "ST",
  order = 156,
  cat = "classic_d",
  level = "50-56",
  maps = {},
  zones = { "The Temple of Atal'Hakkar", "Sunken Temple" },
  en = {
    name = "Sunken Temple",
    info = "5-player Temple of Atal'Hakkar beneath the Pool of Tears in the Swamp of Sorrows. Atal'ai trolls, corrupted green dragons and the Shade of Eranikus at the bottom.",
    tips = {
      "The layout is confusing (several floors around a central pit). Decide the route before you start: balconies with the six troll minibosses, then Jammal'an, then the dragons and Eranikus.",
      "Most classes get a level 50 class quest that leads here (ask your class trainer). Many groups run ST mainly for those rewards.",
      "Kill all six troll minibosses on the balconies - the force field around Jammal'an only drops when they are dead.",
      "The Shade of Eranikus drops the Essence of Eranikus, which starts a quest for a nice trinket.",
    },
    trivia = {
      "The Atal'ai priests were exiled from the Gurubashi empire for worshipping Hakkar the Soulflayer and built this temple in the swamp.",
      "Ysera, Aspect of the green dragons, sank the temple into the swamp and set her dragons, led by her consort Eranikus, to guard it.",
      "Over time the guardians were corrupted by the Emerald Nightmare; Eranikus is later redeemed in a Moonglade quest chain.",
      "The Avatar of Hakkar is the Atal'ai's attempt to summon their god into the world - a prelude to Hakkar's return in Zul'Gurub.",
    },
  },
  pl = {
    name = "Sunken Temple",
    info = "Loch 5-osobowy - Temple of Atal'Hakkar pod Pool of Tears w Swamp of Sorrows. Trolle Atal'ai, zepsute zielone smoki i Shade of Eranikus na samym dole.",
    tips = {
      "Układ jest mylący (kilka pięter wokół centralnej studni). Ustalcie trasę przed startem: balkony z sześcioma trollami, potem Jammal'an, potem smoki i Eranikus.",
      "Większość klas dostaje quest klasowy na 50 poziomie, który prowadzi tutaj (zapytaj trenera klasy). Wiele grup chodzi do ST głównie dla tych nagród.",
      "Zabijcie wszystkich sześciu trolli na balkonach - bariera wokół Jammal'ana znika dopiero po ich śmierci.",
      "Z Shade of Eranikus wypada Essence of Eranikus, który zaczyna quest na fajny trinket.",
    },
    trivia = {
      "Kapłani Atal'ai zostali wygnani z imperium Gurubashi za kult Hakkara the Soulflayer i zbudowali tę świątynię na bagnach.",
      "Ysera, Aspekt zielonych smoków, zatopiła świątynię w bagnie i postawiła na straży swoje smoki pod wodzą swojego partnera Eranikusa.",
      "Z czasem strażnicy zostali zepsuci przez Emerald Nightmare; Eranikus zostaje później odkupiony w łańcuchu questów w Moonglade.",
      "Avatar of Hakkar to próba Atal'ai przywołania swego boga na świat - zapowiedź powrotu Hakkara w Zul'Gurub.",
    },
  },
  bosses = {
    {
      key = "atalalarion",
      npc = { 8580 },
      en = {
        name = "Atal'alarion",
        keys = {
          "Optional. Appears after activating the statues on the lowest floor in the correct order.",
          "Sweeping Slam knocks back - tank against a wall, everyone else behind him.",
        },
        lead = "Only worth it for loot or the quest - skip if the group is short on time.",
      },
      pl = {
        name = "Atal'alarion",
        keys = {
          "Opcjonalny. Pojawia się po aktywacji posągów na najniższym piętrze w odpowiedniej kolejności.",
          "Sweeping Slam odrzuca - tank przy ścianie, reszta za bossem.",
        },
        lead = "Opłaca się tylko dla łupu albo questa - pomiń, jeśli grupa nie ma czasu.",
      },
    },
    {
      key = "trolls",
      npc = { 5712, 5713, 5714, 5715, 5716, 5717 },
      kill = { 5712, 5713, 5714, 5715, 5716, 5717 },
      killAll = true,
      en = {
        name = "Atal'ai Troll Minibosses",
        keys = {
          "Six trolls on the balconies (Gasher, Loro, Hukku, Zolo, Mijan, Zul'Lor). All must die to open Jammal'an's barrier.",
          "Casters among them: interrupt heals and Chain Lightning, kill totems and Hukku's voidwalker.",
        },
        lead = "Go around the upper ring balcony by balcony. Each has a small trash pack - pull it first, then the troll.",
      },
      pl = {
        name = "Atal'ai Troll Minibosses",
        keys = {
          "Sześć trolli na balkonach (Gasher, Loro, Hukku, Zolo, Mijan, Zul'Lor). Wszyscy muszą zginąć, żeby zniknęła bariera Jammal'ana.",
          "Wśród nich są casterzy: przerywajcie leczenie i Chain Lightning, niszczcie totemy i voidwalkera Hukku.",
        },
        lead = "Idźcie górnym pierścieniem balkon po balkonie. Przy każdym jest mała paczka trasha - najpierw ona, potem troll.",
      },
    },
    {
      key = "avatar",
      npc = { 8443 },
      en = {
        name = "Avatar of Hakkar",
        keys = {
          "Quest event: kill Hakkari Bloodkeepers and use their blood on the four eternal flames to summon the Avatar.",
          "Cause Insanity mind-controls a player - CC or wait it out. Dispel Curse of Tongues.",
        },
        lead = "Optional, needed for 'The God Hakkar' (Egg of Hakkar). Keep the event area clear of adds before starting.",
      },
      pl = {
        name = "Avatar of Hakkar",
        keys = {
          "Event questowy: zabijajcie Hakkari Bloodkeeperów i używajcie ich krwi na czterech wiecznych płomieniach, żeby przywołać Avatara.",
          "Cause Insanity przejmuje kontrolę nad graczem - CC albo przeczekajcie. Zdejmujcie Curse of Tongues.",
        },
        lead = "Opcjonalny, potrzebny do 'The God Hakkar' (Egg of Hakkar). Przed startem oczyść teren eventu z addów.",
      },
    },
    {
      key = "jammalan",
      npc = { 5710, 5711 },
      kill = { 5710 },
      en = {
        name = "Jammal'an the Prophet",
        keys = {
          "Fights with Ogom the Wretched. Interrupt Jammal'an's Healing Wave, kill his Earthgrab totem.",
          "Hex of Jammal'an affects a player - dispel it quickly.",
        },
        lead = "Barrier opens only after the six balcony trolls die. Kill Jammal'an first; Ogom is a weak shadow caster.",
      },
      pl = {
        name = "Jammal'an the Prophet",
        keys = {
          "Walczy razem z Ogom the Wretched. Przerywajcie Healing Wave Jammal'ana, niszczcie jego totem Earthgrab.",
          "Hex of Jammal'an trafia gracza - szybko go zdejmujcie.",
        },
        lead = "Bariera znika dopiero po śmierci sześciu trolli z balkonów. Najpierw Jammal'an; Ogom to słaby caster cienia.",
      },
    },
    {
      key = "dreamscythe",
      npc = { 5721, 5720 },
      kill = { 5721, 5720 },
      killAll = true,
      en = {
        name = "Dreamscythe and Weaver",
        keys = {
          "Two green dragons, usually pulled together. Acid Breath in front, Wing Flap knocks back.",
          "Tank faces both away from the group; kill one at a time.",
        },
        lead = "Fight in a spot without trash behind you. Healers stay at the sides, never in front of a dragon.",
      },
      pl = {
        name = "Dreamscythe and Weaver",
        keys = {
          "Dwa zielone smoki, zwykle razem. Acid Breath z przodu, Wing Flap odrzuca.",
          "Tank odwraca oba od grupy; zabijamy po jednym.",
        },
        lead = "Walczcie w miejscu bez trasha za plecami. Healerzy z boku, nigdy przed smokiem.",
      },
    },
    {
      key = "morphaz",
      npc = { 5719, 5722 },
      kill = { 5719, 5722 },
      killAll = true,
      en = {
        name = "Morphaz and Hazzas",
        keys = {
          "Another pair of green dragons before Eranikus. Acid Breath and sleep effects - do not stand in front.",
          "Kill one, then the other; the tank keeps both facing away.",
        },
        lead = "Rest and drink before this pull. Druids and priests with class quests may need items from Morphaz.",
      },
      pl = {
        name = "Morphaz and Hazzas",
        keys = {
          "Kolejna para zielonych smoków przed Eranikusem. Acid Breath i usypianie - nie stójcie z przodu.",
          "Zabijcie jednego, potem drugiego; tank trzyma oba odwrócone.",
        },
        lead = "Odpocznijcie i napijcie się przed pullem. Druidzi i kapłani z questami klasowymi mogą potrzebować przedmiotów z Morphaza.",
      },
    },
    {
      key = "eranikus",
      npc = { 5709 },
      en = {
        name = "Shade of Eranikus",
        keys = {
          "Acid Breath in front and Deep Slumber (sleep). Tank faces him away, others spread at the sides.",
          "Kill the Nightmare Suppressors that run in during the fight before they reach him.",
          "Loot the Essence of Eranikus - it starts a quest for a trinket.",
        },
        lead = "Hardest boss here. Fear Ward or Tremor Totem helps, and a backup healer (paladin/druid) is useful when the main healer is slept.",
        trivia = { "Eranikus is the consort of Ysera; his redemption is part of the Silithus/Moonglade storyline before Ahn'Qiraj." },
      },
      pl = {
        name = "Shade of Eranikus",
        keys = {
          "Acid Breath z przodu i Deep Slumber (sen). Tank odwraca go od grupy, reszta rozstawiona po bokach.",
          "Zabijajcie Nightmare Suppressorów, którzy wbiegają w trakcie walki, zanim do niego dojdą.",
          "Zlootujcie Essence of Eranikus - zaczyna quest na trinket.",
        },
        lead = "Najtrudniejszy boss tutaj. Pomaga Fear Ward lub Tremor Totem, a zapasowy healer (paladyn/druid) przydaje się, gdy główny zaśnie.",
        trivia = { "Eranikus jest partnerem Ysery; jego odkupienie to część fabuły Silithus/Moonglade przed Ahn'Qiraj." },
      },
    },
  },
})
