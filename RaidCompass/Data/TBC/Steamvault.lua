-- RaidCompass data: The Steamvault
local RC = RaidCompass

RC:RegisterInstance({
  key = "SV",
  order = 322,
  cat = "tbc_d",
  level = "70",
  maps = {},
  zones = { "The Steamvault" },
  en = {
    name = "The Steamvault",
    info = "5-player dungeon of Coilfang Reservoir in Zangarmarsh, the pumping station of the naga. Three bosses.",
    tips = {
      "Kalithresh's door opens only after both Access Panels are used - one near Thespia, one near Steamrigger.",
      "Naga packs and water elementals hit hard; Coilfang Oracles heal and silence - kill or crowd-control them first.",
      "The Second Key Fragment for the Karazhan attunement is in an Arcane Container here (summons a guardian).",
      "Heroic needs the Reservoir Key (Revered with the Cenarion Expedition).",
    },
    trivia = {
      "The Steamvault holds the giant pumps that drain the water of Zangarmarsh for Lady Vashj.",
      "Warlord Kalithresh oversees the distillers and the pumping works.",
      "The Karazhan attunement sent players into Shadow Labyrinth, Steamvault and Arcatraz to collect the three key fragments.",
    },
  },
  pl = {
    name = "The Steamvault",
    info = "Loch 5-osobowy w Coilfang Reservoir w Zangarmarsh - przepompownia nag. Trzech bossów.",
    tips = {
      "Drzwi do Kalithresha otwierają się dopiero po użyciu obu Access Paneli - jeden przy Thespii, drugi przy Steamriggerze.",
      "Grupy nag i żywiołaki wody mocno biją; Coilfang Oracle leczą i wyciszają - zabijcie albo dajcie im CC najpierw.",
      "W Arcane Container jest tu Second Key Fragment do attunementu Karazhanu (przywołuje strażnika).",
      "Heroic wymaga Reservoir Key (Revered u Cenarion Expedition).",
    },
    trivia = {
      "W Steamvault stoją wielkie pompy, które wysysają wodę z Zangarmarsh dla Lady Vashj.",
      "Warlord Kalithresh nadzoruje destylatory i pompownie.",
      "Attunement do Karazhanu wysyłał graczy do Shadow Labyrinth, Steamvault i Arcatraz po trzy fragmenty klucza.",
    },
  },
  bosses = {
    {
      key = "thespia",
      npc = { 17797 },
      en = {
        name = "Hydromancer Thespia",
        keys = {
          "Lightning Cloud drops on the ground - move out of it immediately.",
          "Lung Burst damages a random player, Enveloping Winds stuns. Two water elementals fight with her.",
        },
        lead = "Off-tank or crowd-control the water elementals, burn Thespia.",
      },
      pl = {
        name = "Hydromancer Thespia",
        keys = {
          "Lightning Cloud spada na ziemię - natychmiast z niej wychodźcie.",
          "Lung Burst rani losowego gracza, Enveloping Winds ogłusza. Walczą z nią dwa żywiołaki wody.",
        },
        lead = "Offtank albo CC na żywiołaki wody, bijcie Thespię.",
      },
    },
    {
      key = "steamrigger",
      npc = { 17796 },
      en = {
        name = "Mekgineer Steamrigger",
        keys = {
          "Steamrigger Mechanics come to repair him at 75%, 50% and 25% - kill them before they reach him.",
          "Super Shrink Ray shrinks the tank (less damage), Electrified Net roots, Saw Blade hits.",
        },
        lead = "Assign one DPS or AoE to the Mechanics. Use the Access Panel near him afterwards.",
      },
      pl = {
        name = "Mekgineer Steamrigger",
        keys = {
          "Na 75%, 50% i 25% przychodzą Steamrigger Mechanics, żeby go naprawić - zabijcie ich po drodze.",
          "Super Shrink Ray zmniejsza tanka (mniej obrażeń), Electrified Net unieruchamia, Saw Blade bije.",
        },
        lead = "Przydziel jednego DPS albo AoE na mechaników. Potem użyjcie Access Panelu przy nim.",
      },
    },
    {
      key = "kalithresh",
      npc = { 17798 },
      en = {
        name = "Warlord Kalithresh",
        keys = {
          "He channels to a Naga Distiller to gain Warlord's Rage - kill the distiller he is channeling on.",
          "Spell Reflection - casters stop casting while it is up. Impale and Head Cracker hit the tank.",
        },
        lead = "Assign ranged to the distiller he channels to. Tank keeps him away from the distillers if possible.",
        hard = "Heroic: Warlord's Rage makes him hit very hard - never let the channel finish.",
      },
      pl = {
        name = "Warlord Kalithresh",
        keys = {
          "Channeluje do Naga Distillera, żeby dostać Warlord's Rage - zabijcie destylator, do którego channeluje.",
          "Spell Reflection - casterzy nie castują, dopóki trwa. Impale i Head Cracker bije tanka.",
        },
        lead = "Przydziel rangedów do destylatora, do którego channeluje. Tank w miarę możliwości trzyma go z dala od destylatorów.",
        hard = "Heroic: Warlord's Rage sprawia, że bije bardzo mocno - nie pozwólcie skończyć channela.",
      },
    },
  },
})
