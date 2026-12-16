-- RaidCompass data: The Shattered Halls
local RC = RaidCompass

RC:RegisterInstance({
  key = "SHH",
  order = 326,
  cat = "tbc_d",
  level = "70",
  maps = {},
  zones = { "The Shattered Halls" },
  en = {
    name = "The Shattered Halls",
    info = "5-player dungeon of Hellfire Citadel in Hellfire Peninsula, home of the Shattered Hand clan. Three bosses, plus Blood Guard Porung in heroic.",
    tips = {
      "Entry needs the Shattered Halls Key (quest chain in Hellfire Peninsula) - rogues with 350 Lockpicking can open the door too.",
      "Very dense trash: big fel orc packs and the archer gauntlet in the long hall. Use crowd-control on every pull.",
      "The gauntlet before Porung/O'mrogg: run through quickly, archers rain arrows on the corridor.",
      "Heroic needs the Flamewrought Key (Revered with Honor Hold or Thrallmar).",
    },
    trivia = {
      "Kargath Bladefist cut off his own hand to escape captivity and replaced it with a blade - his Shattered Hand clan mutilate their hands in his honour.",
      "The Shattered Hand served under Magtheridon as the core of the Fel Horde in Outland.",
      "In heroic a timed event lets you save captured soldiers from Kargath's Executioner before time runs out.",
      "The Badlands outpost Kargath in Azeroth is named after Kargath Bladefist.",
    },
  },
  pl = {
    name = "The Shattered Halls",
    info = "Loch 5-osobowy w Hellfire Citadel na Hellfire Peninsula, siedziba klanu Shattered Hand. Trzech bossów, w heroicu także Blood Guard Porung.",
    tips = {
      "Wejście wymaga Shattered Halls Key (łańcuch questów na Hellfire Peninsula) - rogue z 350 Lockpicking też otworzy drzwi.",
      "Bardzo gęsty trash: duże grupy fel orków i korytarz z łucznikami. CC przy każdym pullu.",
      "Korytarz przed Porungiem/O'mroggiem: przebiegnijcie szybko, łucznicy zasypują go strzałami.",
      "Heroic wymaga Flamewrought Key (Revered u Honor Hold lub Thrallmar).",
    },
    trivia = {
      "Kargath Bladefist odciął sobie dłoń, by uciec z niewoli, i zastąpił ją ostrzem - jego klan Shattered Hand okalecza dłonie na jego cześć.",
      "Shattered Hand służył Magtheridonowi jako trzon Fel Hordy w Outland.",
      "W heroicu event na czas pozwala uratować pojmanych żołnierzy przed Kargath's Executioner, zanim minie czas.",
      "Posterunek Kargath w Badlands w Azeroth nosi imię Kargatha Bladefista.",
    },
  },
  bosses = {
    {
      key = "nethekurse",
      npc = { 16807 },
      en = {
        name = "Grand Warlock Nethekurse",
        keys = {
          "Before the fight he kills his own orc prisoners and you fight them in small groups - then he joins.",
          "Shadow Fissure leaves void zones - move out. Death Coil fears and damages.",
          "At 25% he uses Dark Spin (shadow cleave around him) - melee step back if low.",
        },
        lead = "Kill the orcs in his room in waves, then focus the warlock. Interrupts help.",
      },
      pl = {
        name = "Grand Warlock Nethekurse",
        keys = {
          "Przed walką zabija swoich orkowych więźniów, a wy walczycie z nimi małymi grupami - potem on dołącza.",
          "Shadow Fissure zostawia strefy cienia - wychodźcie. Death Coil straszy i rani.",
          "Na 25% używa Dark Spin (cios cienia wokół siebie) - melee z niskim HP odsuwa się.",
        },
        lead = "Zabijajcie orki w jego sali falami, potem skupcie się na warlocku. Przerwania pomagają.",
      },
    },
    {
      key = "porung",
      npc = { 20923 },
      en = {
        name = "Blood Guard Porung",
        keys = {
          "Heroic only. Cleave hits in front - only the tank in front of him.",
          "He comes with Shattered Hand guards - crowd-control or kill the adds first.",
        },
        lead = "Clear the archers' gauntlet carefully first, then pull Porung with his guards.",
      },
      pl = {
        name = "Blood Guard Porung",
        keys = {
          "Tylko heroic. Cleave bije do przodu - przed nim tylko tank.",
          "Przychodzi ze strażnikami Shattered Hand - najpierw CC albo zabijcie addy.",
        },
        lead = "Najpierw ostrożnie wyczyśćcie korytarz z łucznikami, potem pullujcie Porunga ze strażą.",
      },
    },
    {
      key = "omrogg",
      npc = { 16809 },
      en = {
        name = "Warbringer O'mrogg",
        keys = {
          "The two heads argue and he switches targets at random - healers, be ready when he turns on you.",
          "Thunderclap hits everyone in melee, Blast Wave knocks back casters near him - ranged stay at range.",
        },
        lead = "Expect random target swaps - the tank taunts him back fast. Healers stand away from melee.",
        hard = "Heroic: Burning Maul adds fire damage around him - melee watch their health.",
        trivia = { "His two heads, Mrogg and O'mrogg, quarrel during the fight - a classic ogre gag in WoW." },
      },
      pl = {
        name = "Warbringer O'mrogg",
        keys = {
          "Dwie głowy się kłócą i losowo zmienia cel - healerzy bądźcie gotowi, gdy rzuci się na was.",
          "Thunderclap bije wszystkich w melee, Blast Wave odrzuca casterów obok - rangedzi stoją z daleka.",
        },
        lead = "Spodziewajcie się losowych zmian celu - tank szybko tauntuje. Healerzy z dala od melee.",
        hard = "Heroic: Burning Maul dodaje obrażenia od ognia wokół niego - melee pilnuje HP.",
        trivia = { "Jego dwie głowy kłócą się w trakcie walki - klasyczny ogrowy żart w WoW." },
      },
    },
    {
      key = "kargath",
      npc = { 16808 },
      en = {
        name = "Warchief Kargath Bladefist",
        keys = {
          "Blade Dance: he whirls and charges between random players - everyone spreads out.",
          "Adds pour in from both sides (Heathen, Reaver, Sharpshooter guards) - an off-tank or AoE handles them.",
          "Burn Kargath - the adds keep coming as long as he lives.",
        },
        lead = "Clear the room, then pull. Kill or control adds that threaten healers, but focus the boss.",
        hard = "Heroic: Blade Dance hits hard and adds spawn faster - DPS race with healer cooldowns.",
      },
      pl = {
        name = "Warchief Kargath Bladefist",
        keys = {
          "Blade Dance: wiruje i szarżuje między losowymi graczami - wszyscy się rozstawiają.",
          "Z obu stron wbiegają addy (Heathen, Reaver, Sharpshooter guard) - offtank albo AoE się nimi zajmuje.",
          "Bijcie Kargatha - addy przychodzą, dopóki żyje.",
        },
        lead = "Wyczyśćcie salę i pullujcie. Zabijcie albo kontrolujcie addy groźne dla healerów, ale skupcie się na bossie.",
        hard = "Heroic: Blade Dance mocno bije, a addy pojawiają się szybciej - wyścig DPS z cooldownami healerów.",
      },
    },
  },
})
