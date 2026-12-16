-- RaidCompass data: Azjol-Nerub
local RC = RaidCompass

RC:RegisterInstance({
  key = "AN",
  order = 504,
  cat = "wotlk_d",
  level = "72-74",
  maps = { "AzjolNerub" },
  zones = { "Azjol-Nerub" },
  en = {
    name = "Azjol-Nerub",
    info = "5-player dungeon in Dragonblight, entered through the Pit of Narjun. Short: three bosses - Krik'thir the Gatewatcher, Hadronox and Anub'arak.",
    tips = {
      "One of the shortest dungeons in the game - a quick run, good for a fast heroic.",
      "Before Krik'thir three Watchers guard the room; each pull of a Watcher brings its group of nerubians.",
      "After Hadronox you jump down a big hole to reach Anub'arak - everyone jumps, nobody gets left behind.",
    },
    trivia = {
      "Azjol-Nerub was the capital of the nerubian empire, destroyed by the Scourge in the War of the Spider.",
      "Anub'arak was the last king of Azjol-Nerub; after his death the Lich King raised him as a crypt lord. In Warcraft III he guided Arthas through these tunnels.",
      "The lower, older part of the city is a separate dungeon: Ahn'kahet: The Old Kingdom.",
      "Anub'arak appears again as a raid boss in the Trial of the Crusader.",
    },
  },
  pl = {
    name = "Azjol-Nerub",
    info = "Loch na 5 osób w Dragonblight, wejście przez Pit of Narjun. Krótki: trzech bossów - Krik'thir the Gatewatcher, Hadronox i Anub'arak.",
    tips = {
      "Jeden z najkrótszych lochów w grze - szybki run, dobry na szybki heroic.",
      "Przed Krik'thirem salę pilnuje trzech Watcherów; każdy pull Watchera ściąga jego grupę nerubian.",
      "Po Hadronoxie skaczecie w dół wielkiej dziury do Anub'araka - skaczą wszyscy, nikt nie zostaje.",
    },
    trivia = {
      "Azjol-Nerub było stolicą imperium nerubian, zniszczoną przez Plagę w War of the Spider.",
      "Anub'arak był ostatnim królem Azjol-Nerub; po śmierci Lich King wskrzesił go jako crypt lorda. W Warcraft III prowadził Arthasa przez te tunele.",
      "Niższa, starsza część miasta to osobny loch: Ahn'kahet: The Old Kingdom.",
      "Anub'arak wraca jako boss raidowy w Trial of the Crusader.",
    },
  },
  bosses = {
    {
      key = "krikthir",
      npc = { 28684 },
      en = {
        name = "Krik'thir the Gatewatcher",
        keys = {
          "Kill the three Watchers (Gashra, Narjil, Silthik) and their packs first unless going for the achievement.",
          "Curse of Fatigue slows players - decurse it. Mind Flay on the tank - interrupt when you can.",
          "He summons Skittering Swarmers - AoE them. Frenzy at 10% - burn.",
        },
        lead = "Pull the Watchers one at a time and rest in between. Krik'thir himself is simple once the room is clear.",
        hard = "Achievement 'Watch Him Die': kill Krik'thir on heroic while Gashra, Narjil and Silthik are still alive - pull all, burn the boss, heavy AoE healing needed.",
      },
      pl = {
        name = "Krik'thir the Gatewatcher",
        keys = {
          "Najpierw zabijcie trzech Watcherów (Gashra, Narjil, Silthik) z ich paczkami, chyba że robicie achievement.",
          "Curse of Fatigue spowalnia - zdejmujcie klątwę. Mind Flay na tanku - przerywajcie, gdy się da.",
          "Przyzywa Skittering Swarmers - AoE na nie. Frenzy na 10% - palcie go.",
        },
        lead = "Pulluj Watcherów pojedynczo i odpoczywajcie pomiędzy. Sam Krik'thir jest prosty, gdy sala jest czysta.",
        hard = "Achievement 'Watch Him Die': zabij Krik'thira na heroicu, gdy Gashra, Narjil i Silthik żyją - pull wszystkiego, palenie bossa, dużo leczenia AoE.",
      },
    },
    {
      key = "hadronox",
      npc = { 28921 },
      en = {
        name = "Hadronox",
        keys = {
          "He climbs up the web fighting nerubians on the way - wait for him at the top or meet him on the slope.",
          "Acid Cloud: move out of the green cloud. Leech Poison and Pierce Armor on the tank.",
          "Web Grab pulls a player to him - healers watch out.",
        },
        lead = "Clear the nerubian adds coming from the side tunnels and let Hadronox come to you. Tank him with his back to the group.",
        hard = "Achievement 'Hadronox Denied': kill him on heroic before he webs the top doors - go down the web early and engage him while he still fights the nerubians.",
      },
      pl = {
        name = "Hadronox",
        keys = {
          "Wspina się po sieci, walcząc po drodze z nerubianami - czekajcie na niego na górze albo spotkajcie go na zboczu.",
          "Acid Cloud: wyjdźcie z zielonej chmury. Leech Poison i Pierce Armor na tanku.",
          "Web Grab przyciąga gracza do bossa - healerzy uważajcie.",
        },
        lead = "Czyśćcie addy nerubian z bocznych tuneli i pozwól Hadronoxowi przyjść do was. Tank trzyma go tyłem do grupy.",
        hard = "Achievement 'Hadronox Denied': zabij go na heroicu, zanim zasnuje siecią górne drzwi - zejdźcie po sieci wcześnie i walczcie, gdy jeszcze bije nerubian.",
      },
    },
    {
      key = "anubarak",
      npc = { 29120 },
      en = {
        name = "Anub'arak",
        keys = {
          "Impale: spikes erupt under players - keep moving out of the marked spots.",
          "Pound: frontal stun hit - tank faces him away, nobody stands in front.",
          "At 75/50/25% he burrows and adds spawn (Darters, Assassins, Guardians, Venomancers) - kill the adds, then he returns.",
          "Carrion Beetles: AoE or tank them.",
        },
        lead = "Tell DPS to switch to adds while he is underground and keep moving during Impale. Save Bloodlust for the last 25%.",
        hard = "Heroic: speed-kill achievement 'Gotta Go!' - kill him very quickly; high DPS and Bloodlust on the pull.",
      },
      pl = {
        name = "Anub'arak",
        keys = {
          "Impale: kolce wybijają spod graczy - ciągle schodźcie z zaznaczonych miejsc.",
          "Pound: uderzenie z ogłuszeniem przed bossem - tank obraca go od grupy, nikt nie stoi z przodu.",
          "Na 75/50/25% zakopuje się i wychodzą addy (Darters, Assassins, Guardians, Venomancers) - zabijcie addy, potem wraca.",
          "Carrion Beetles: AoE albo tank je bierze.",
        },
        lead = "Powiedz DPS, żeby przełączali się na addy, gdy boss jest pod ziemią, i ruszali się przy Impale. Bloodlust na ostatnie 25%.",
        hard = "Heroic: achievement na szybkie zabicie 'Gotta Go!' - zabijcie go bardzo szybko; wysoki DPS i Bloodlust na pull.",
      },
    },
  },
})
