-- RaidCompass data: The Black Morass (Opening of the Dark Portal)
local RC = RaidCompass

RC:RegisterInstance({
  key = "BM",
  order = 316,
  cat = "tbc_d",
  level = "68-70",
  maps = {},
  zones = { "The Black Morass" },
  en = {
    name = "The Black Morass",
    info = "5-player Caverns of Time dungeon in Tanaris: protect Medivh while he opens the Dark Portal. 18 time rifts, bosses at rifts 6, 12 and 18.",
    tips = {
      "Requires Old Hillsbrad done (quest 'The Black Morass' from the Keepers of Time). Talk to Sa'at at the start for the Chrono-Beacon.",
      "Kill the Rift Keeper or Rift Lord at each portal to close it. Mobs that reach Medivh lower his shield - if it hits 0% you fail.",
      "Split DPS: kill the guardian at the portal, but always pick off the small dragonkin walking to Medivh.",
      "Heroic needs the Key of Time (Revered with the Keepers of Time).",
    },
    trivia = {
      "The event replays Medivh opening the Dark Portal, which let the orcs invade Azeroth and started the First War.",
      "The Infinite Dragonflight wants to stop the opening to change history - ironically you protect the event that led to the orc invasion.",
      "Medivh was the Last Guardian of Tirisfal, possessed by Sargeras from before his birth.",
      "Aeonus is one of the Infinite Dragonflight's lieutenants serving the mysterious leader later revealed as Murozond.",
    },
  },
  pl = {
    name = "The Black Morass",
    info = "Loch 5-osobowy w Caverns of Time w Tanaris: chrońcie Medivha, gdy otwiera Dark Portal. 18 szczelin czasu, bossowie przy szczelinie 6, 12 i 18.",
    tips = {
      "Wymaga ukończenia Old Hillsbrad (quest 'The Black Morass' od Keepers of Time). Na starcie pogadaj z Sa'atem po Chrono-Beacon.",
      "Zabijcie Rift Keepera lub Rift Lorda przy każdym portalu, żeby go zamknąć. Moby docierające do Medivha zbijają jego tarczę - przy 0% porażka.",
      "Podzielcie DPS: bijcie strażnika portalu, ale zawsze zdejmujcie małe smoki idące do Medivha.",
      "Heroic wymaga Key of Time (Revered u Keepers of Time).",
    },
    trivia = {
      "Event odtwarza otwarcie Dark Portal przez Medivha, co pozwoliło orkom najechać Azeroth i rozpoczęło Pierwszą Wojnę.",
      "Infinite Dragonflight chce przeszkodzić w otwarciu, by zmienić historię - paradoksalnie bronicie wydarzenia, które sprowadziło orków.",
      "Medivh był Ostatnim Strażnikiem Tirisfal, opętanym przez Sargerasa jeszcze przed narodzinami.",
      "Aeonus to jeden z dowódców Infinite Dragonflight, służący tajemniczemu przywódcy, którym okazał się później Murozond.",
    },
  },
  bosses = {
    {
      key = "deja",
      npc = { 17879, 21697 },
      en = {
        name = "Chrono Lord Deja",
        keys = {
          "Comes out of rift 6. Arcane Blast knocks the target back, Arcane Discharge hits the whole group.",
          "Time Lapse can turn players around. Keep killing small mobs heading to Medivh.",
        },
        lead = "Tank him at the portal, away from Medivh. Healers keep the group up through Arcane Discharge.",
        hard = "Heroic: replaced by the Infinite Chrono-Lord with similar abilities.",
      },
      pl = {
        name = "Chrono Lord Deja",
        keys = {
          "Wychodzi ze szczeliny 6. Arcane Blast odrzuca cel, Arcane Discharge bije całą grupę.",
          "Time Lapse może obrócić graczy. Dalej zabijajcie małe moby idące do Medivha.",
        },
        lead = "Tank trzyma go przy portalu, z dala od Medivha. Healerzy leczą grupę po Arcane Discharge.",
        hard = "Heroic: zastępuje go Infinite Chrono-Lord z podobnymi umiejętnościami.",
      },
    },
    {
      key = "temporus",
      npc = { 17880, 21698 },
      en = {
        name = "Temporus",
        keys = {
          "Comes out of rift 12. Hasten makes him attack very fast - tank uses cooldowns.",
          "Mortal Wound reduces healing on the tank, Wing Buffet knocks back.",
        },
        lead = "Tank him with his back to a wall. Burn him before the next rift spawns.",
        hard = "Heroic: replaced by the Infinite Timereaver; spell reflection - casters watch out.",
      },
      pl = {
        name = "Temporus",
        keys = {
          "Wychodzi ze szczeliny 12. Hasten sprawia, że bije bardzo szybko - tank używa cooldownów.",
          "Mortal Wound obniża leczenie tanka, Wing Buffet odrzuca.",
        },
        lead = "Tank trzyma go plecami do ściany. Zabijcie go przed kolejną szczeliną.",
        hard = "Heroic: zastępuje go Infinite Timereaver; odbija czary - casterzy uważajcie.",
      },
    },
    {
      key = "aeonus",
      npc = { 17881 },
      en = {
        name = "Aeonus",
        keys = {
          "Comes out of rift 18 and walks straight to Medivh - the tank must grab him before he gets there.",
          "Sand Breath hits in front, Time Stop freezes the group. Frenzy: hunters Tranquilizing Shot.",
        },
        lead = "All cooldowns on Aeonus - if he reaches Medivh, the shield drops fast.",
        trivia = { "When Aeonus dies the Dark Portal opens in the background - the moment that started the First War." },
      },
      pl = {
        name = "Aeonus",
        keys = {
          "Wychodzi ze szczeliny 18 i idzie prosto do Medivha - tank musi go złapać po drodze.",
          "Sand Breath bije do przodu, Time Stop zamraża grupę. Frenzy: hunter używa Tranquilizing Shot.",
        },
        lead = "Wszystkie cooldowny na Aeonusa - jeśli dojdzie do Medivha, tarcza szybko spada.",
        trivia = { "Gdy Aeonus ginie, w tle otwiera się Dark Portal - moment, który rozpoczął Pierwszą Wojnę." },
      },
    },
  },
})
