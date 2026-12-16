-- RaidCompass data: Shadow Labyrinth
local RC = RaidCompass

RC:RegisterInstance({
  key = "SLABS",
  order = 324,
  cat = "tbc_d",
  level = "70",
  maps = {},
  zones = { "Shadow Labyrinth" },
  en = {
    name = "Shadow Labyrinth",
    info = "5-player dungeon of Auchindoun in the Bone Wastes of Terokkar Forest, the Shadow Council's lair. Four bosses, long run with many packs.",
    tips = {
      "In original TBC the door needed the Shadow Labyrinth Key (rogues could pick it); the requirement was later removed.",
      "Many fel orc and Cabal packs with casters and fear - pull carefully, use crowd-control.",
      "The First Key Fragment for the Karazhan attunement is in an Arcane Container here (summons a guardian).",
      "Heroic needs the Auchenai Key (Revered with Lower City).",
    },
    trivia = {
      "The Shadow Council summoned Murmur, a lord of sound, here - the ritual went wrong and shattered Auchindoun.",
      "Grandmaster Vorpil and the Cabal still serve the Shadow Council deep in the labyrinth.",
      "Murmur is held in chains and cannot move - one of the few stationary bosses of TBC.",
    },
  },
  pl = {
    name = "Shadow Labyrinth",
    info = "Loch 5-osobowy w Auchindoun, w Bone Wastes w Terokkar Forest - leże Shadow Council. Czterech bossów, długi przebieg z wieloma grupami.",
    tips = {
      "W oryginalnym TBC drzwi wymagały Shadow Labyrinth Key (rogue mógł je otworzyć wytrychem); później ten wymóg usunięto.",
      "Wiele grup fel orków i Cabal z casterami i fearem - pullujcie ostrożnie, używajcie CC.",
      "W Arcane Container jest tu First Key Fragment do attunementu Karazhanu (przywołuje strażnika).",
      "Heroic wymaga Auchenai Key (Revered u Lower City).",
    },
    trivia = {
      "Shadow Council przywołała tu Murmura, władcę dźwięku - rytuał się nie udał i zniszczył Auchindoun.",
      "Grandmaster Vorpil i Cabal wciąż służą Shadow Council w głębi labiryntu.",
      "Murmur jest skuty łańcuchami i nie może się ruszać - jeden z nielicznych nieruchomych bossów TBC.",
    },
  },
  bosses = {
    {
      key = "hellmaw",
      npc = { 18731 },
      en = {
        name = "Ambassador Hellmaw",
        keys = {
          "He is banished by Cabal Ritualists - kill the ritualists around his area to free him and start the fight.",
          "Fear hits the group, Corrosive Acid lowers the tank's armor. Clear patrols first so feared players do not pull them.",
        },
        lead = "Fear Ward / Tremor Totem help. Keep the fight in the middle of his room.",
        hard = "Heroic: he enrages after about 3 minutes - DPS race.",
      },
      pl = {
        name = "Ambassador Hellmaw",
        keys = {
          "Jest zbanishowany przez Cabal Ritualistów - zabijcie ritualistów wokół, żeby go uwolnić i zacząć walkę.",
          "Fear straszy grupę, Corrosive Acid obniża pancerz tanka. Najpierw wyczyśćcie patrole, żeby wystraszeni ich nie pullowali.",
        },
        lead = "Fear Ward / Tremor Totem pomagają. Walczcie na środku jego sali.",
        hard = "Heroic: po około 3 minutach wpada w szał - wyścig DPS.",
      },
    },
    {
      key = "blackheart",
      npc = { 18667 },
      en = {
        name = "Blackheart the Inciter",
        keys = {
          "Incite Chaos: everyone is mind-controlled and attacks each other for a few seconds - aggro resets afterwards.",
          "War Stomp stuns, Charge hits a random player. Tank picks him up again quickly after each Chaos.",
        },
        lead = "Clear the whole room first. After every Incite Chaos let the tank re-establish threat.",
      },
      pl = {
        name = "Blackheart the Inciter",
        keys = {
          "Incite Chaos: wszyscy są pod mind controlem i biją siebie nawzajem przez kilka sekund - potem aggro się resetuje.",
          "War Stomp ogłusza, Charge trafia losowego gracza. Tank szybko przejmuje go po każdym Chaos.",
        },
        lead = "Najpierw wyczyśćcie całą salę. Po każdym Incite Chaos dajcie tankowi odzyskać aggro.",
      },
    },
    {
      key = "vorpil",
      npc = { 18732 },
      en = {
        name = "Grandmaster Vorpil",
        keys = {
          "Void portals spawn Voidwalkers (Void Travelers) that walk to him and explode, healing him - kill them on the way.",
          "Draw Shadows teleports everyone onto his platform, then Rain of Fire - run down the stairs at once.",
        },
        lead = "Fight at the bottom of his stairs. Ranged kill Void Travelers before they reach him.",
        hard = "Heroic: more Void Travelers - AoE them, they hit hard when they reach him.",
      },
      pl = {
        name = "Grandmaster Vorpil",
        keys = {
          "Z portali wychodzą Void Travelery, które idą do niego i wybuchają, lecząc go - zabijajcie je po drodze.",
          "Draw Shadows teleportuje wszystkich na jego platformę, potem Rain of Fire - od razu zbiegajcie po schodach.",
        },
        lead = "Walczcie u podnóża schodów. Rangedzi zabijają Void Travelery, zanim do niego dojdą.",
        hard = "Heroic: więcej Void Travelerów - AoE, mocno bolą, gdy do niego dojdą.",
      },
    },
    {
      key = "murmur",
      npc = { 18708 },
      en = {
        name = "Murmur",
        keys = {
          "Sonic Boom: when he draws energy, everyone runs out of range at once - otherwise it takes most of your health.",
          "Murmur's Touch: the target runs away from the group before it explodes.",
          "Someone must always stand in melee, or he casts Resonance on the group. Magnetic Pull drags a player in.",
        },
        lead = "Call 'out!' on every Sonic Boom emote. Clear the trash in the corridor before the pull.",
        hard = "Heroic: Thundering Storm hits everyone far away from him - ranged stand mid-distance, healers watch HP.",
      },
      pl = {
        name = "Murmur",
        keys = {
          "Sonic Boom: gdy zbiera energię, wszyscy od razu wybiegają z zasięgu - inaczej zabiera większość życia.",
          "Murmur's Touch: cel odbiega od grupy, zanim wybuchnie.",
          "Ktoś zawsze musi stać w melee, inaczej rzuca Resonance na grupę. Magnetic Pull przyciąga gracza.",
        },
        lead = "Wołaj 'wybiegać!' przy każdym Sonic Boom. Przed pullem wyczyśćcie trash w korytarzu.",
        hard = "Heroic: Thundering Storm bije wszystkich daleko od niego - rangedzi stoją w średnim dystansie, healerzy pilnują HP.",
      },
    },
  },
})
