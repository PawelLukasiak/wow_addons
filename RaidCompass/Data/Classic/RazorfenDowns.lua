-- RaidCompass data: Razorfen Downs
local RC = RaidCompass

RC:RegisterInstance({
  key = "RFD",
  order = 124,
  cat = "classic_d",
  level = "37-46",
  maps = {},
  zones = { "Razorfen Downs" },
  en = {
    name = "Razorfen Downs",
    info = "5-player dungeon on the border of the southern Barrens and Thousand Needles. A quillboar warren taken over by the Scourge; final boss the lich Amnennar the Coldbringer.",
    tips = {
      "Quests: Extinguishing the Idol (Belnistrasz inside - escort event that summons waves), A Host of Evil (Myriam Moonsinger at the entrance), Bring the End (Horde, Andrew Brownell, Undercity) / Bring the Light (Alliance, Archbishop Bendictus, Stormwind) - both kill Amnennar.",
      "Before the idol event clear the area around Belnistrasz and keep everyone close - adds come from several directions and he must survive.",
      "Quillboar casters and undead in tight tunnels - kill healers and casters first, watch for disease and poison.",
    },
    trivia = {
      "Like the Kraul, the Downs grew from the thorns of the fallen demigod Agamaggan; here the quillboar allied with the Scourge.",
      "Amnennar the Coldbringer is a lich sent by the Lich King to win the quillboar over to the undead cause.",
      "Tuten'kash is a giant crypt spider that only appears when the gong in the dungeon is rung three times.",
    },
  },
  pl = {
    name = "Razorfen Downs",
    info = "Loch dla 5 osób na granicy południowego Barrens i Thousand Needles. Nora quillboarów zajęta przez Scourge; ostatni boss to lisz Amnennar the Coldbringer.",
    tips = {
      "Questy: Extinguishing the Idol (Belnistrasz w środku - eskorta z falami mobów), A Host of Evil (Myriam Moonsinger przy wejściu), Bring the End (Horda, Andrew Brownell, Undercity) / Bring the Light (Przymierze, Archbishop Bendictus, Stormwind) - oba to zabicie Amnennara.",
      "Przed eventem z idolem wyczyść okolice Belnistrasza i trzymajcie się blisko - moby przychodzą z kilku stron, a on musi przeżyć.",
      "Casterzy quillboarów i nieumarli w ciasnych tunelach - najpierw healerzy i casterzy, uważajcie na choroby i trucizny.",
    },
    trivia = {
      "Podobnie jak Kraul, Downs wyrosło z cierni poległego półboga Agamaggana; tutaj quillboary sprzymierzyły się ze Scourge.",
      "Amnennar the Coldbringer to lisz wysłany przez Króla Lisza, by przeciągnąć quillboary na stronę nieumarłych.",
      "Tuten'kash to olbrzymi pająk krypt, który pojawia się dopiero po trzykrotnym uderzeniu w gong w lochu.",
    },
  },
  bosses = {
    {
      key = "tutenkash",
      npc = { 7355 },
      en = {
        name = "Tuten'kash",
        keys = {
          "Ring the gong: each ring brings a wave of spiders, the third summons Tuten'kash.",
          "Web Spray roots, Curse of Tuten'kash slows - remove curses, cure poison.",
        },
        lead = "Optional. Ring the gong only after resting to full; handle each wave before the next ring.",
      },
      pl = {
        name = "Tuten'kash",
        keys = {
          "Uderzcie w gong: każde uderzenie to fala pająków, trzecie przywołuje Tuten'kasha.",
          "Web Spray unieruchamia, Curse of Tuten'kash spowalnia - zdejmujcie klątwy i truciznę.",
        },
        lead = "Opcjonalny. Uderzajcie w gong dopiero po pełnym odpoczynku; rozprawcie się z falą przed kolejnym uderzeniem.",
      },
    },
    {
      key = "plaguemaw",
      npc = { 7356 },
      en = {
        name = "Plaguemaw the Rotting",
        keys = {
          "Undead boar with Putrid Stench and disease - cure disease on the tank.",
          "Simple fight; keep the group behind him.",
        },
        lead = "Easy boss along the main path.",
      },
      pl = {
        name = "Plaguemaw the Rotting",
        keys = {
          "Nieumarły dzik z Putrid Stench i chorobą - zdejmujcie chorobę z tanka.",
          "Prosta walka; grupa za nim.",
        },
        lead = "Łatwy boss na głównej ścieżce.",
      },
    },
    {
      key = "mordresh",
      npc = { 7357 },
      en = {
        name = "Mordresh Fire Eye",
        keys = {
          "Skeletal caster: Fireball and Fire Nova - interrupt Fireball, casters stay out of the nova.",
          "He stands with skeleton adds - kill them first or keep them on the tank.",
        },
        lead = "Assign interrupts. Pull him so the adds come to the tank, not the healer.",
      },
      pl = {
        name = "Mordresh Fire Eye",
        keys = {
          "Szkieletowy caster: Fireball i Fire Nova - przerywajcie Fireball, casterzy poza zasięgiem novy.",
          "Stoi ze szkieletami - zabijcie je najpierw albo niech trzyma je tank.",
        },
        lead = "Przydziel przerwania. Pull tak, by dodatki szły na tanka, nie na healera.",
      },
    },
    {
      key = "glutton",
      npc = { 8567 },
      en = {
        name = "Glutton",
        keys = {
          "Fat abomination with Disease Cloud around him and Frenzy at low health.",
          "Cure disease; healer stays at range, save cooldowns for the frenzy.",
        },
        lead = "Simple fight. Rest to full before the pull.",
      },
      pl = {
        name = "Glutton",
        keys = {
          "Gruba abominacja z Disease Cloud wokół siebie i Frenzy przy niskim HP.",
          "Zdejmujcie chorobę; healer na dystans, cooldowny na frenzy.",
        },
        lead = "Prosta walka. Odpocznijcie do pełna przed pullem.",
      },
    },
    {
      key = "ragglesnout",
      npc = { 7354 },
      en = {
        name = "Ragglesnout",
        keys = {
          "Rare quillboar - Shadow Word: Pain and Dominate Mind; dispel and CC the controlled player.",
          "Not always present.",
        },
        lead = "Optional rare. Kill him if he is up.",
      },
      pl = {
        name = "Ragglesnout",
        keys = {
          "Rzadki quillboar - Shadow Word: Pain i Dominate Mind; zdejmujcie i kontrolujcie przejętą osobę.",
          "Nie zawsze jest.",
        },
        lead = "Opcjonalny rzadki boss. Jeśli jest, zabijcie.",
      },
    },
    {
      key = "amnennar",
      npc = { 7358 },
      en = {
        name = "Amnennar the Coldbringer",
        keys = {
          "Frost Nova roots melee - step back after it, healer stays far.",
          "Summons Frozen Spectres (around 50%) - kill or AoE them quickly.",
          "Amnennar's Wrath hits the whole group - keep everyone topped up.",
        },
        lead = "Final boss. Clear the room, assign someone to pick up the spectres, then burn the lich. His skull completes Bring the End / Bring the Light.",
      },
      pl = {
        name = "Amnennar the Coldbringer",
        keys = {
          "Frost Nova unieruchamia melee - potem odejdźcie, healer daleko.",
          "Przyzywa Frozen Spectres (ok. 50%) - szybko je zabijcie lub AoE.",
          "Amnennar's Wrath trafia całą grupę - wszyscy na pełnym HP.",
        },
        lead = "Ostatni boss. Wyczyść salę, przydziel osobę do spectre'ów, potem spalcie lisza. Jego czaszka kończy Bring the End / Bring the Light.",
      },
    },
  },
})
