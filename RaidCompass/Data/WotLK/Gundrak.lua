-- RaidCompass data: Gundrak
local RC = RaidCompass

RC:RegisterInstance({
  key = "GD",
  order = 512,
  cat = "wotlk_d",
  level = "76-78",
  maps = { "Gundrak" },
  zones = { "Gundrak" },
  en = {
    name = "Gundrak",
    info = "5-player dungeon in Zul'Drak, the capital of the Drakkari trolls. Bosses: Slad'ran, Drakkari Colossus, Moorabi, Eck the Ferocious (heroic only) and Gal'darah.",
    tips = {
      "After Slad'ran, the Colossus and Moorabi, click each boss's altar - all three must be activated to open the bridge to Gal'darah.",
      "Gundrak has two entrances (north and south) in Zul'Drak - agree where to meet.",
      "Eck the Ferocious (heroic) is behind a gate that opens after Moorabi; he is optional.",
    },
    trivia = {
      "The Drakkari, desperate against the Scourge, sacrificed their own loa gods to steal their power.",
      "Each boss is the high prophet of a loa: Slad'ran of Sseratus the snake, Moorabi of Mam'toth the mammoth and Gal'darah of Akali the rhino.",
      "Gundrak is the oldest troll capital of Northrend, and the Drakkari are among the oldest troll empires on Azeroth.",
    },
  },
  pl = {
    name = "Gundrak",
    info = "Loch na 5 osób w Zul'Drak, stolica trolli Drakkari. Bossowie: Slad'ran, Drakkari Colossus, Moorabi, Eck the Ferocious (tylko heroic) i Gal'darah.",
    tips = {
      "Po Slad'ranie, Kolosie i Moorabim kliknijcie ołtarz każdego bossa - wszystkie trzy muszą być aktywne, żeby otworzyć most do Gal'daraha.",
      "Gundrak ma dwa wejścia (północne i południowe) w Zul'Drak - ustalcie, gdzie się spotykacie.",
      "Eck the Ferocious (heroic) jest za bramą, która otwiera się po Moorabim; jest opcjonalny.",
    },
    trivia = {
      "Drakkari, zdesperowani walką z Plagą, poświęcili własnych bogów loa, by ukraść ich moc.",
      "Każdy boss to arcykapłan jakiegoś loa: Slad'ran węża Sseratusa, Moorabi mamuta Mam'totha, a Gal'darah nosorożca Akalego.",
      "Gundrak to najstarsza stolica trolli w Northrend, a Drakkari to jedno z najstarszych imperiów trolli na Azeroth.",
    },
  },
  bosses = {
    {
      key = "sladran",
      npc = { 29304 },
      en = {
        name = "Slad'ran",
        keys = {
          "Poison Nova: AoE poison around him - move away when he casts it.",
          "Snakes (Constrictors and Vipers) come from the edges - kill or AoE them; Constrictors grip players.",
          "Powerful Bite and Venom Bolt - healers cleanse poison.",
        },
        lead = "Have the group fight him near the middle and AoE snakes as they arrive.",
        hard = "Achievement 'Snakes. Why'd It Have To Be Snakes?': kill Slad'ran on heroic without getting snake-wrapped by a Constrictor.",
      },
      pl = {
        name = "Slad'ran",
        keys = {
          "Poison Nova: trujące AoE wokół niego - odsuńcie się, gdy castuje.",
          "Węże (Constrictors i Vipers) przychodzą z krawędzi - zabijajcie je albo AoE; Constrictory łapią graczy.",
          "Powerful Bite i Venom Bolt - healerzy zdejmują trucizny.",
        },
        lead = "Walczcie z nim blisko środka i AoE na węże, gdy przychodzą.",
        hard = "Achievement 'Snakes. Why'd It Have To Be Snakes?': zabij Slad'rana na heroicu tak, żeby nikogo nie oplótł Constrictor.",
      },
    },
    {
      key = "colossus",
      npc = { 29307, 29573 },
      kill = { 29573, 29307 },
      en = {
        name = "Drakkari Colossus",
        keys = {
          "At 50% the Colossus freezes and the Drakkari Elemental steps out - kill the Elemental down to half, it then merges back.",
          "Living Mojo puddles join the Colossus - kill them before they reach him.",
          "Elemental: Surge on random players and Mojo Volley. Colossus: Mighty Blow on the tank.",
        },
        lead = "Pull the mojo puddles first (one at a time). Then a two-phase fight - the encounter ends when the Elemental dies.",
      },
      pl = {
        name = "Drakkari Colossus",
        keys = {
          "Na 50% Kolos zamiera i wychodzi Drakkari Elemental - zbijcie Elementala do połowy, wtedy wraca do Kolosa.",
          "Kałuże Living Mojo łączą się z Kolosem - zabijcie je, zanim do niego dotrą.",
          "Elemental: Surge na losowych graczy i Mojo Volley. Kolos: Mighty Blow na tanku.",
        },
        lead = "Najpierw pulluj kałuże mojo (po jednej). Potem walka dwufazowa - kończy się, gdy zginie Elemental.",
      },
    },
    {
      key = "moorabi",
      npc = { 29305 },
      en = {
        name = "Moorabi",
        keys = {
          "Interrupt Transformation every time - in mammoth form he hits much harder.",
          "Numbing Roar slows attacks and casts; Determined Stab on the tank.",
          "Ground Tremor / Quake in mammoth form - healers be ready.",
        },
        lead = "Set up an interrupt rotation for Transformation before the pull.",
        hard = "Achievement 'Less-rabi': kill Moorabi on heroic without letting him transform into a mammoth.",
      },
      pl = {
        name = "Moorabi",
        keys = {
          "Przerywajcie Transformation za każdym razem - w formie mamuta bije dużo mocniej.",
          "Numbing Roar spowalnia ataki i casty; Determined Stab na tanku.",
          "Ground Tremor / Quake w formie mamuta - healerzy w gotowości.",
        },
        lead = "Przed pullem ustal rotację przerwań na Transformation.",
        hard = "Achievement 'Less-rabi': zabij Moorabiego na heroicu, nie pozwalając mu zmienić się w mamuta.",
      },
    },
    {
      key = "eck",
      npc = { 29932 },
      en = {
        name = "Eck the Ferocious",
        keys = {
          "Heroic only. Eck Spit leaves Eck Residue on players; Eck Spring jumps to a random player.",
          "Eck Bite on the tank; he berserks after a while - kill him fast.",
        },
        lead = "Optional heroic boss; a DPS race against his berserk.",
        hard = "Achievement 'What the Eck?': be affected by Eck Residue, then defeat Gal'darah on heroic.",
      },
      pl = {
        name = "Eck the Ferocious",
        keys = {
          "Tylko heroic. Eck Spit zostawia na graczach Eck Residue; Eck Spring skacze na losowego gracza.",
          "Eck Bite na tanku; po pewnym czasie wpada w berserk - zabijcie go szybko.",
        },
        lead = "Opcjonalny boss heroic; wyścig DPS z jego berserkiem.",
        hard = "Achievement 'What the Eck?': miej na sobie Eck Residue, a potem pokonaj Gal'daraha na heroicu.",
      },
    },
    {
      key = "galdarah",
      npc = { 29306 },
      en = {
        name = "Gal'darah",
        keys = {
          "Troll form: Whirling Slash and Punishing Blow; he summons rhinos (Stampede) that charge players.",
          "Rhino form: Impaling Charge throws a player and Stomp hits nearby - spread a little.",
          "Enrage - burn him in rhino form and keep healers out of the charge lines.",
        },
        lead = "Tell melee to stay spread behind him; move out of rhino charge paths.",
        hard = "Achievement 'Share The Love': have Gal'darah impale 5 different party members on heroic.",
      },
      pl = {
        name = "Gal'darah",
        keys = {
          "Forma trolla: Whirling Slash i Punishing Blow; przyzywa nosorożce (Stampede), które szarżują na graczy.",
          "Forma nosorożca: Impaling Charge podrzuca gracza, a Stomp bije w pobliżu - trochę się rozproszcie.",
          "Enrage - palcie go w formie nosorożca, healerzy poza liniami szarży.",
        },
        lead = "Melee rozproszeni za nim; schodźcie z linii szarży nosorożców.",
        hard = "Achievement 'Share The Love': Gal'darah musi nadziać 5 różnych członków drużyny na heroicu.",
      },
    },
  },
})
