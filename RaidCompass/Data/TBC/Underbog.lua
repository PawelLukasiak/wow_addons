-- RaidCompass data: The Underbog
local RC = RaidCompass

RC:RegisterInstance({
  key = "UB",
  order = 306,
  cat = "tbc_d",
  level = "63-65",
  maps = {},
  zones = { "The Underbog" },
  en = {
    name = "The Underbog",
    info = "5-player dungeon of Coilfang Reservoir in Zangarmarsh, a fungal cave under the reservoir. Four bosses.",
    tips = {
      "Bog giants and fungal creatures hit hard - pull carefully and watch for patrols on the narrow paths.",
      "Ghaz'an the hydra comes to you when you walk along the wooden walkway - be ready before the bridge.",
      "Pick up the Sporeggar and Cenarion Expedition quests; Underbog spores count for Sporeggar reputation.",
      "Heroic needs the Reservoir Key (Revered with the Cenarion Expedition).",
    },
    trivia = {
      "The Underbog is a huge cave of giant mushrooms that grew from the waters the naga are draining.",
      "The Black Stalker is a giant sporebat - a reminder of how big Zangarmarsh's fauna can grow.",
      "Swamplord Musel'ek fights together with his bear Claw, one of the few pet-and-master boss pairs in TBC dungeons.",
    },
  },
  pl = {
    name = "The Underbog",
    info = "Loch 5-osobowy w Coilfang Reservoir w Zangarmarsh - grzybowa jaskinia pod zbiornikiem. Czterech bossów.",
    tips = {
      "Bog giganty i grzybowe stwory mocno biją - pullujcie ostrożnie i uważajcie na patrole na wąskich ścieżkach.",
      "Hydra Ghaz'an przychodzi do was, gdy idziecie drewnianym pomostem - bądźcie gotowi przed mostem.",
      "Weźcie questy Sporeggar i Cenarion Expedition; zarodniki z Underbog liczą się do reputacji Sporeggar.",
      "Heroic wymaga Reservoir Key (Revered u Cenarion Expedition).",
    },
    trivia = {
      "Underbog to ogromna jaskinia z gigantycznymi grzybami, wyrosłymi z wód wypompowywanych przez nagi.",
      "The Black Stalker to olbrzymi sporebat - pokazuje, jak wielka potrafi być fauna Zangarmarsh.",
      "Swamplord Musel'ek walczy razem ze swoim niedźwiedziem Claw - jedna z nielicznych par pan-zwierzak wśród bossów lochów TBC.",
    },
  },
  bosses = {
    {
      key = "hungarfen",
      npc = { 17770 },
      en = {
        name = "Hungarfen",
        keys = {
          "Underbog Mushrooms spawn around him, grow and release Spore Clouds - move away from mushrooms.",
          "At 20% he channels Foul Spores - everyone runs away from him until the channel ends.",
        },
        lead = "Tank keeps moving him to clean ground as mushrooms grow. Call 'run out' at 20%.",
        hard = "Heroic: mushrooms spawn faster and the spores hit hard - keep the fight mobile.",
      },
      pl = {
        name = "Hungarfen",
        keys = {
          "Wokół niego wyrastają Underbog Mushrooms, które rosną i wypuszczają Spore Cloud - odsuwajcie się od grzybów.",
          "Na 20% channeluje Foul Spores - wszyscy uciekają od niego, aż skończy.",
        },
        lead = "Tank przestawia go na czyste miejsce, gdy rosną grzyby. Na 20% wołaj 'uciekać'.",
        hard = "Heroic: grzyby rosną szybciej, a zarodniki mocno bolą - walczcie w ruchu.",
      },
    },
    {
      key = "ghazan",
      npc = { 18105 },
      en = {
        name = "Ghaz'an",
        keys = {
          "Acid Breath and Acid Spit hit in front, Tail Sweep hits behind - stand on his sides.",
          "He enrages at 20% - healers and tank use cooldowns.",
        },
        lead = "He swims to the walkway - wait for him on solid ground. Nobody in front or behind him.",
      },
      pl = {
        name = "Ghaz'an",
        keys = {
          "Acid Breath i Acid Spit bije do przodu, Tail Sweep do tyłu - stójcie po bokach.",
          "Na 20% wpada w szał - healerzy i tank używają cooldownów.",
        },
        lead = "Hydra podpływa do pomostu - czekajcie na nią na twardym gruncie. Nikt przed nią ani za nią.",
      },
    },
    {
      key = "muselek",
      npc = { 17826, 17827 },
      kill = { 17826 },
      en = {
        name = "Swamplord Musel'ek",
        keys = {
          "Claw the bear and Musel'ek come together - tank Claw, a second player keeps Musel'ek busy or kill him first.",
          "Musel'ek throws Freezing Traps and uses Aimed Shot and Multi-Shot - stay in melee range of him to stop the shots.",
        },
        lead = "Burn Musel'ek first, then Claw. Melee stick to the hunter so he cannot shoot.",
      },
      pl = {
        name = "Swamplord Musel'ek",
        keys = {
          "Niedźwiedź Claw i Musel'ek przychodzą razem - tank bierze Claw, druga osoba zajmuje Musel'eka albo zabijcie go pierwszego.",
          "Musel'ek rzuca Freezing Trap i strzela Aimed Shot oraz Multi-Shot - stójcie przy nim w melee, żeby nie strzelał.",
        },
        lead = "Najpierw Musel'ek, potem Claw. Melee trzymają się huntera, żeby nie mógł strzelać.",
      },
    },
    {
      key = "stalker",
      npc = { 17882 },
      en = {
        name = "The Black Stalker",
        keys = {
          "Levitate lifts a player and drops them - slow fall or a quick heal saves them.",
          "Chain Lightning jumps between players and Static Charge damages people near the target - spread out.",
        },
        lead = "Spread out around the tank. Healers keep levitated players alive.",
        hard = "Heroic: she summons Spore Striders - kill them quickly, they shoot the group.",
      },
      pl = {
        name = "The Black Stalker",
        keys = {
          "Levitate podnosi gracza i go upuszcza - slow fall albo szybki heal go ratuje.",
          "Chain Lightning skacze między graczami, a Static Charge rani osoby obok celu - rozstawcie się.",
        },
        lead = "Rozstawcie się wokół tanka. Healerzy pilnują podniesionych graczy.",
        hard = "Heroic: przywołuje Spore Striderów - zabijajcie je szybko, ostrzeliwują grupę.",
      },
    },
  },
})
