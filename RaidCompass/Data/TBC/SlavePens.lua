-- RaidCompass data: The Slave Pens
local RC = RaidCompass

RC:RegisterInstance({
  key = "SP",
  order = 304,
  cat = "tbc_d",
  level = "62-64",
  maps = {},
  zones = { "The Slave Pens" },
  en = {
    name = "The Slave Pens",
    info = "5-player dungeon of Coilfang Reservoir in Zangarmarsh. The entrance is underwater in the lake in the middle of the zone. Three bosses.",
    tips = {
      "Swim down at the central pipe in Serpent Lake - the instance portals of Coilfang are below the surface.",
      "Many naga packs include casters and slaves (Broken) - free the captives for the Cenarion Expedition quests.",
      "Mennu's totems must die fast; Rokmar and Quagmirran are mostly tank-and-spank with frontal attacks.",
      "Heroic needs the Reservoir Key (Revered with the Cenarion Expedition).",
    },
    trivia = {
      "Lady Vashj's naga built Coilfang Reservoir to drain the water of Zangarmarsh - the Cenarion Expedition tries to stop them.",
      "The Slave Pens hold Broken and Lost Ones captured by the naga as forced labour.",
      "Since 2008 the Midsummer Fire Festival boss Ahune, the Frost Lord, is summoned in the Slave Pens.",
    },
  },
  pl = {
    name = "The Slave Pens",
    info = "Loch 5-osobowy w Coilfang Reservoir w Zangarmarsh. Wejście jest pod wodą, w jeziorze na środku krainy. Trzech bossów.",
    tips = {
      "Zanurkujcie przy centralnej rurze w Serpent Lake - portale Coilfang są pod powierzchnią wody.",
      "W wielu grupach nag są casterzy i niewolnicy (Broken) - uwalniajcie jeńców do questów Cenarion Expedition.",
      "Totemy Mennu muszą szybko ginąć; Rokmar i Quagmirran to głównie tank-and-spank z atakami do przodu.",
      "Heroic wymaga Reservoir Key (Revered u Cenarion Expedition).",
    },
    trivia = {
      "Nagi Lady Vashj zbudowały Coilfang Reservoir, żeby wypompować wodę z Zangarmarsh - Cenarion Expedition próbuje je powstrzymać.",
      "W Slave Pens nagi trzymają Broken i Lost Ones jako niewolników do pracy.",
      "Od 2008 roku w Slave Pens przywołuje się Ahune, Frost Lorda - bossa święta Midsummer Fire Festival.",
    },
  },
  bosses = {
    {
      key = "mennu",
      npc = { 17941 },
      en = {
        name = "Mennu the Betrayer",
        keys = {
          "He drops totems: Healing Ward, Earthgrab, Stoneskin and Corrupted Nova - kill the totems immediately, Healing first.",
          "Lightning Bolt hits hard on casters - interrupt when you can.",
        },
        lead = "Assign one DPS to totem duty. The tank pulls Mennu away from his totems if possible.",
      },
      pl = {
        name = "Mennu the Betrayer",
        keys = {
          "Stawia totemy: Healing Ward, Earthgrab, Stoneskin i Corrupted Nova - zabijajcie totemy od razu, najpierw Healing.",
          "Lightning Bolt mocno bije casterów - przerywajcie, gdy się da.",
        },
        lead = "Przydziel jednego DPS do totemów. Tank w miarę możliwości odciąga Mennu od totemów.",
      },
    },
    {
      key = "rokmar",
      npc = { 17991 },
      en = {
        name = "Rokmar the Crackler",
        keys = {
          "Grievous Wound is a bleed on the tank - heal through it, it falls off at full health.",
          "Water Spit hits everyone around him, Ensnaring Moss roots. Enrages at 20% - burn him.",
        },
        lead = "Tank-and-spank. Save cooldowns for the 20% enrage.",
      },
      pl = {
        name = "Rokmar the Crackler",
        keys = {
          "Grievous Wound to krwawienie na tanku - leczcie przez nie, schodzi przy pełnym HP.",
          "Water Spit bije wszystkich wokół, Ensnaring Moss unieruchamia. Na 20% wpada w szał - dobijcie go szybko.",
        },
        lead = "Tank-and-spank. Cooldowny zostawcie na szał przy 20%.",
      },
    },
    {
      key = "quagmirran",
      npc = { 17942 },
      en = {
        name = "Quagmirran",
        keys = {
          "Acid Spray and Cleave hit in front - only the tank stands in front of him.",
          "Poison Bolt Volley poisons the whole group - cure poison, healers keep everyone up.",
          "Uppercut knocks the tank back - tank stays with his back to a wall.",
        },
        lead = "Tank him against a wall, everybody else behind. Shamans and druids cure poisons.",
        hard = "Heroic: Poison Bolt Volley is very dangerous - poison cleansing and Nature resistance help.",
      },
      pl = {
        name = "Quagmirran",
        keys = {
          "Acid Spray i Cleave bije do przodu - przed nim stoi tylko tank.",
          "Poison Bolt Volley truje całą grupę - zdejmujcie trucizny, healerzy trzymają wszystkich.",
          "Uppercut odrzuca tanka - tank stoi plecami do ściany.",
        },
        lead = "Tank trzyma go przy ścianie, reszta za bossem. Szamani i druidzi zdejmują trucizny.",
        hard = "Heroic: Poison Bolt Volley jest bardzo groźny - zdejmowanie trucizn i odporność na Nature pomagają.",
      },
    },
  },
})
