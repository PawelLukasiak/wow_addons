-- RaidCompass data: The Nexus
local RC = RaidCompass

RC:RegisterInstance({
  key = "NEX",
  order = 502,
  cat = "wotlk_d",
  level = "71-73",
  maps = { "TheNexus" },
  zones = { "The Nexus" },
  en = {
    name = "The Nexus",
    info = "5-player dungeon in Coldarra, Borean Tundra - the stronghold of Malygos and the blue dragonflight. Bosses: Grand Magus Telestra, Anomalus, Ormorok the Tree-Shaper and Keristrasza (plus the Frozen Commander on heroic).",
    tips = {
      "Telestra, Anomalus and Ormorok can be done in any order; each one breaks a seal on Keristrasza's prison - she needs all three dead.",
      "The entrance is reached by flying down into the Coldarra crater; use a flying mount or the summoning stone.",
      "Lots of frozen trash and mage packs - interrupt and crowd-control the casters.",
      "On heroic the opening hall holds the Frozen Commander - an opposite-faction leader (Kolurg or Stoutbeard).",
    },
    trivia = {
      "The Nexus is the ancient seat of Malygos, the Aspect of Magic, from which he wages the Nexus War against mortal spellcasters.",
      "Keristrasza is a red dragon whom Malygos took as his consort and kept frozen; players first meet her in the Borean Tundra quest chain.",
      "The Nexus has two more wings: The Oculus above it and the Eye of Eternity raid where Malygos himself is fought.",
      "Malygos redirects Azeroth's ley lines into the Nexus to drain the world's magic - the visible energy beams in Coldarra are those ley lines.",
    },
  },
  pl = {
    name = "The Nexus",
    info = "Loch na 5 osób w Coldarra, Borean Tundra - twierdza Malygosa i niebieskiego smoczego stada. Bossowie: Grand Magus Telestra, Anomalus, Ormorok the Tree-Shaper i Keristrasza (plus Frozen Commander na heroicu).",
    tips = {
      "Telestra, Anomalus i Ormorok w dowolnej kolejności; każdy łamie jedną pieczęć więzienia Keristraszy - wszyscy trzej muszą zginąć.",
      "Do wejścia leci się w dół krateru Coldarra; użyjcie latającego wierzchowca albo kamienia przywołania.",
      "Dużo zamrożonego trashu i paczek magów - przerywajcie i kontrolujcie casterów.",
      "Na heroicu w pierwszej sali stoi Frozen Commander - dowódca przeciwnej frakcji (Kolurg albo Stoutbeard).",
    },
    trivia = {
      "Nexus to pradawna siedziba Malygosa, Aspektu Magii, skąd prowadzi on Nexus War przeciwko śmiertelnym magom.",
      "Keristrasza to czerwona smoczyca, którą Malygos uczynił swoją małżonką i trzymał zamrożoną; gracze poznają ją w questach w Borean Tundra.",
      "Nexus ma jeszcze dwa skrzydła: The Oculus nad nim oraz raid Eye of Eternity, gdzie walczy się z samym Malygosem.",
      "Malygos przekierowuje linie mocy (ley lines) Azeroth do Nexusa, by wyssać magię świata - widoczne promienie energii w Coldarze to właśnie one.",
    },
  },
  bosses = {
    {
      key = "commander",
      npc = { 26798, 26796 },
      en = {
        name = "Commander Kolurg / Commander Stoutbeard",
        keys = {
          "Heroic only. Horde groups face Stoutbeard, Alliance groups face Kolurg.",
          "Whirlwind: melee step out. Frightening Shout fears the group - Fear Ward / Tremor Totem help.",
          "Clear the adds around him first, then tank him away from the group.",
        },
        lead = "Pull the commander's escort carefully; he charges the healer. A warrior-type boss - nothing fancy beyond Whirlwind and fear.",
      },
      pl = {
        name = "Commander Kolurg / Commander Stoutbeard",
        keys = {
          "Tylko heroic. Horda walczy ze Stoutbeardem, Przymierze z Kolurgiem.",
          "Whirlwind: melee wychodzą. Frightening Shout straszy grupę - Fear Ward / Tremor Totem pomagają.",
          "Najpierw wyczyśćcie addy wokół niego, potem tank odciąga go od grupy.",
        },
        lead = "Ostrożnie pulluj eskortę dowódcy; szarżuje na healera. Boss typu wojownik - poza Whirlwindem i fearem nic skomplikowanego.",
      },
    },
    {
      key = "telestra",
      npc = { 26731 },
      en = {
        name = "Grand Magus Telestra",
        keys = {
          "At 50% she splits into three images: Fire, Frost and Arcane. Kill all three to bring her back.",
          "Frost image: Blizzard and Ice Barb. Fire image: Fire Blast and Scorch. Arcane image: Critter (polymorph) and Time Stop.",
          "Interrupt Firebomb / Ice Nova when possible; move out of Blizzard and Gravity Well.",
        },
        lead = "Assign a kill order for the images (Arcane or Fire first is common). Try to kill them close together.",
        hard = "Heroic: she splits a second time at 15%. Achievement 'Split Personality': kill all her images within 5 seconds of each other twice.",
      },
      pl = {
        name = "Grand Magus Telestra",
        keys = {
          "Na 50% dzieli się na trzy kopie: Fire, Frost i Arcane. Zabijcie wszystkie trzy, żeby wróciła.",
          "Frost: Blizzard i Ice Barb. Fire: Fire Blast i Scorch. Arcane: Critter (polimorf) i Time Stop.",
          "Przerywajcie Firebomb / Ice Nova; wychodźcie z Blizzarda i Gravity Well.",
        },
        lead = "Ustal kolejność kopii (często najpierw Arcane albo Fire). Starajcie się zabić je blisko siebie w czasie.",
        hard = "Heroic: dzieli się drugi raz na 15%. Achievement 'Split Personality': zabij wszystkie kopie w ciągu 5 sekund od siebie, dwa razy.",
      },
    },
    {
      key = "anomalus",
      npc = { 26763 },
      en = {
        name = "Anomalus",
        keys = {
          "Creates Chaotic Rifts that spawn Crazed Mana Wraiths - kill the rift (and wraiths) quickly.",
          "At 50% he shields himself (Rift Shield) and opens a charged rift - kill the rift to drop the shield.",
          "Spark hits random players; healers watch the group.",
        },
        lead = "Assign one DPS to swap to rifts. Otherwise a simple tank-and-spank in the middle of the room.",
        hard = "Achievement 'Chaos Theory': kill Anomalus on heroic without destroying any Chaotic Rift - tank the wraiths and burn him.",
      },
      pl = {
        name = "Anomalus",
        keys = {
          "Tworzy Chaotic Rifty, z których wychodzą Crazed Mana Wraithy - szybko zabijajcie rift (i wraithy).",
          "Na 50% osłania się (Rift Shield) i otwiera naładowany rift - zabijcie rift, żeby zdjąć tarczę.",
          "Spark trafia losowych graczy; healerzy pilnują grupy.",
        },
        lead = "Wyznacz jednego DPS do przełączania na rifty. Poza tym zwykły tank-and-spank na środku sali.",
        hard = "Achievement 'Chaos Theory': zabij Anomalusa na heroicu bez niszczenia żadnego Chaotic Rifta - tank bierze wraithy, reszta pali bossa.",
      },
    },
    {
      key = "ormorok",
      npc = { 26794 },
      en = {
        name = "Ormorok the Tree-Shaper",
        keys = {
          "Crystal Spikes erupt from the ground in lines - move out of them.",
          "Spell Reflection: stop casting at him while the shield is up.",
          "Trample hits nearby players; Frenzy at 25% - burn him and use cooldowns.",
        },
        lead = "Watch for Spell Reflection and call it for casters. Stay spread enough that spikes don't hit everyone.",
        hard = "Heroic: Crystalline Tanglers spawn and root players - kill them or have the tank pick them up.",
      },
      pl = {
        name = "Ormorok the Tree-Shaper",
        keys = {
          "Crystal Spikes wyrastają z ziemi liniami - zejdźcie z nich.",
          "Spell Reflection: nie castujcie w niego, gdy tarcza jest aktywna.",
          "Trample bije graczy w pobliżu; Frenzy na 25% - palcie go i używajcie cooldownów.",
        },
        lead = "Obserwuj Spell Reflection i ogłaszaj go casterom. Stójcie na tyle rozproszeni, żeby kolce nie trafiały wszystkich.",
        hard = "Heroic: pojawiają się Crystalline Tanglery i unieruchamiają graczy - zabijajcie je albo tank je bierze.",
      },
    },
    {
      key = "keristrasza",
      npc = { 26723 },
      en = {
        name = "Keristrasza",
        keys = {
          "Intense Cold stacks while you stand still - keep moving or jumping to drop stacks.",
          "Tank faces her away (Crystalfire Breath) and nobody stands behind her (Tail Sweep).",
          "Crystal Chains roots a player; Crystallize (heroic) freezes everyone - healers pre-heal.",
          "Enrage at 25% - burn her down.",
        },
        lead = "Remind everyone to keep moving or jumping during the fight. She only becomes attackable after the other three bosses are dead.",
        hard = "Achievement 'Intense Cold': no player may exceed 2 stacks of Intense Cold on heroic - jump constantly.",
        trivia = { "Keristrasza is the mate of Malygos only by force - she was corrupted and enslaved after the death of his first consort Saragosa." },
      },
      pl = {
        name = "Keristrasza",
        keys = {
          "Intense Cold kumuluje się, gdy stoisz w miejscu - ruszaj się albo skacz, żeby zrzucać stacki.",
          "Tank obraca ją od grupy (Crystalfire Breath), nikt nie stoi za nią (Tail Sweep).",
          "Crystal Chains unieruchamia gracza; Crystallize (heroic) zamraża wszystkich - healerzy leczą z wyprzedzeniem.",
          "Enrage na 25% - palcie ją.",
        },
        lead = "Przypomnij wszystkim, żeby ruszali się albo skakali przez całą walkę. Można ją atakować dopiero po zabiciu trzech pozostałych bossów.",
        hard = "Achievement 'Intense Cold': żaden gracz nie może mieć więcej niż 2 stacki Intense Cold na heroicu - skaczcie cały czas.",
        trivia = { "Keristrasza jest partnerką Malygosa z przymusu - została spaczona i zniewolona po śmierci jego pierwszej małżonki Saragosy." },
      },
    },
  },
})
