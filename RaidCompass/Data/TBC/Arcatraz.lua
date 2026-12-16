-- RaidCompass data: The Arcatraz
local RC = RaidCompass

RC:RegisterInstance({
  key = "ARC",
  order = 328,
  cat = "tbc_d",
  level = "70",
  maps = {},
  zones = { "The Arcatraz" },
  en = {
    name = "The Arcatraz",
    info = "5-player dungeon of Tempest Keep in Netherstorm - the naaru prison, now run by Kael'thas's blood elves. Four bosses.",
    tips = {
      "Entry needed the Key to the Arcatraz: Top Shard (Pathaleon, Mechanar) + Bottom Shard (Warp Splinter, Botanica). Rogues can pick the door.",
      "Trash is tough: void creatures, Eredar and Protean spawns - use crowd-control and kill casters first.",
      "Dalliah and Soccothrates sit close together - pull them one at a time.",
      "Heroic needs the Warpforged Key (Revered with The Sha'tar). The Third Key Fragment for Karazhan is here.",
    },
    trivia = {
      "The Arcatraz was a prison where the naaru held dangerous beings - Kael'thas's forces now control it.",
      "Millhouse Manastorm, a gnome mage, is one of the prisoners released by Warden Mellichar - and he fights on your side.",
      "Millhouse later became a fan favourite and appeared in Pandaria and as a famous Hearthstone card.",
      "Dalliah the Doomsayer and Wrath-Scryer Soccothrates mock each other while you fight them.",
    },
  },
  pl = {
    name = "The Arcatraz",
    info = "Loch 5-osobowy w Tempest Keep w Netherstorm - więzienie naaru, przejęte przez krwawe elfy Kael'thasa. Czterech bossów.",
    tips = {
      "Wejście wymagało Key to the Arcatraz: Top Shard (Pathaleon, Mechanar) + Bottom Shard (Warp Splinter, Botanica). Rogue może otworzyć drzwi wytrychem.",
      "Trash jest trudny: istoty pustki, Eredarzy i Protean spawny - CC i najpierw casterzy.",
      "Dalliah i Soccothrates stoją blisko siebie - pullujcie ich po jednym.",
      "Heroic wymaga Warpforged Key (Revered u The Sha'tar). Jest tu Third Key Fragment do Karazhanu.",
    },
    trivia = {
      "Arcatraz to więzienie, w którym naaru trzymały niebezpieczne istoty - teraz kontrolują je siły Kael'thasa.",
      "Millhouse Manastorm, gnomi mag, to jeden z więźniów uwalnianych przez Warden Mellichar - i walczy po waszej stronie.",
      "Millhouse stał się ulubieńcem fanów i pojawił się później w Pandarii oraz jako słynna karta w Hearthstone.",
      "Dalliah the Doomsayer i Wrath-Scryer Soccothrates obrażają się nawzajem, gdy z nimi walczycie.",
    },
  },
  bosses = {
    {
      key = "zereketh",
      npc = { 20870 },
      en = {
        name = "Zereketh the Unbound",
        keys = {
          "Seed of Corruption on a player - that player moves away from the group, it explodes on nearby allies.",
          "Void Zone on the ground - move out. Shadow Nova hits everyone.",
        },
        lead = "Spread out. Healers dispel what they can and top up after Shadow Nova.",
      },
      pl = {
        name = "Zereketh the Unbound",
        keys = {
          "Seed of Corruption na graczu - ta osoba odchodzi od grupy, bo wybucha na pobliskich sojuszników.",
          "Void Zone na ziemi - wychodźcie. Shadow Nova bije wszystkich.",
        },
        lead = "Rozstawcie się. Healerzy dispelują, co mogą, i doleczają po Shadow Nova.",
      },
    },
    {
      key = "dalliah",
      npc = { 20885 },
      en = {
        name = "Dalliah the Doomsayer",
        keys = {
          "Whirlwind hits everyone near her - melee step out. She heals herself after Whirlwind - interrupt the heal.",
          "Gift of the Doomsayer on the tank: healing the target heals her - dispel it when you can.",
        },
        lead = "Pull her alone, away from Soccothrates. Interrupt every heal.",
      },
      pl = {
        name = "Dalliah the Doomsayer",
        keys = {
          "Whirlwind bije wszystkich obok - melee wychodzi. Po Whirlwind leczy się - przerwijcie leczenie.",
          "Gift of the Doomsayer na tanku: leczenie celu leczy ją - dispelujcie, gdy się da.",
        },
        lead = "Pullujcie ją samą, z dala od Soccothratesa. Przerywajcie każde leczenie.",
      },
    },
    {
      key = "soccothrates",
      npc = { 20886 },
      en = {
        name = "Wrath-Scryer Soccothrates",
        keys = {
          "Charge leaves a line of fire behind him - step out. Felfire Shock damages and burns over time.",
          "Knock Away throws the tank back - tank fights with a wall behind.",
        },
        lead = "Pull him alone. Tank against a wall, healers ready for fire damage.",
      },
      pl = {
        name = "Wrath-Scryer Soccothrates",
        keys = {
          "Charge zostawia za nim linię ognia - wychodźcie. Felfire Shock rani i pali przez czas.",
          "Knock Away odrzuca tanka - tank walczy plecami do ściany.",
        },
        lead = "Pullujcie go samego. Tank przy ścianie, healerzy gotowi na obrażenia od ognia.",
      },
    },
    {
      key = "skyriss",
      npc = { 20912 },
      en = {
        name = "Harbinger Skyriss",
        keys = {
          "Warden Mellichar releases prisoners from the pods in waves (Millhouse helps you), then Skyriss attacks.",
          "At 66% and 33% he splits into illusions - kill the illusions quickly, they share his abilities.",
          "Mind Rend, Fear and Domination (mind control) - crowd-control mind-controlled players, Fear Ward helps.",
        },
        lead = "Rest between prisoner waves. Keep Millhouse alive - his AoE is a big help.",
        hard = "Heroic: illusions hit harder and Domination is frequent - kill illusions before the boss.",
      },
      pl = {
        name = "Harbinger Skyriss",
        keys = {
          "Warden Mellichar wypuszcza więźniów z kapsuł falami (Millhouse wam pomaga), potem atakuje Skyriss.",
          "Na 66% i 33% dzieli się na iluzje - szybko je zabijcie, mają jego umiejętności.",
          "Mind Rend, Fear i Domination (mind control) - CC na opanowanych graczy, Fear Ward pomaga.",
        },
        lead = "Regeneracja między falami więźniów. Pilnujcie życia Millhouse'a - jego AoE bardzo pomaga.",
        hard = "Heroic: iluzje biją mocniej, a Domination jest częste - zabijajcie iluzje przed bossem.",
      },
    },
  },
})
