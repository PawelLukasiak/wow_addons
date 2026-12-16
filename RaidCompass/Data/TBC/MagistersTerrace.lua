-- RaidCompass data: Magisters' Terrace
local RC = RaidCompass

RC:RegisterInstance({
  key = "MGT",
  order = 330,
  cat = "tbc_d",
  level = "70",
  maps = {},
  zones = { "Magisters' Terrace" },
  en = {
    name = "Magisters' Terrace",
    info = "5-player dungeon on the Isle of Quel'Danas (patch 2.4). Four bosses, ending with Kael'thas Sunstrider himself.",
    tips = {
      "Selin's Fel Crystals and Kael's Phoenix need focused DPS - assign targets before each pull.",
      "Priestess Delrissa fights with 4 random companions out of 8 - it plays like a PvP fight: crowd-control and kill healers.",
      "Heroic mode historically required Honored with the Shattered Sun Offensive.",
      "Do the Shattered Sun Offensive quests that lead here - the questline continues with Kalecgos after Kael'thas.",
    },
    trivia = {
      "Magisters' Terrace was added in patch 2.4 together with the Sunwell Plateau and the Isle of Quel'Danas.",
      "Kael'thas survived his 'death' in The Eye thanks to fel magic - here he is finally killed for good.",
      "Kalecgos, the blue dragon, appears in human form after the instance to continue the story of Anveena and the Sunwell.",
      "The terrace belonged to the magisters of Silvermoon, the arcane elite of the blood elves.",
    },
  },
  pl = {
    name = "Magisters' Terrace",
    info = "Loch 5-osobowy na Isle of Quel'Danas (patch 2.4). Czterech bossów, na końcu sam Kael'thas Sunstrider.",
    tips = {
      "Fel Crystals Selina i Phoenix Kaela wymagają skupionego DPS - przed każdym pullem przydziel cele.",
      "Priestess Delrissa walczy z 4 losowymi towarzyszami spośród 8 - to jak walka PvP: CC i najpierw healerzy.",
      "Tryb heroic wymagał kiedyś Honored u Shattered Sun Offensive.",
      "Róbcie questy Shattered Sun Offensive prowadzące tutaj - łańcuch kontynuuje się z Kalecgosem po Kael'thasie.",
    },
    trivia = {
      "Magisters' Terrace dodano w patchu 2.4 razem z Sunwell Plateau i Isle of Quel'Danas.",
      "Kael'thas przeżył swoją 'śmierć' w The Eye dzięki magii fel - tutaj ginie na dobre.",
      "Kalecgos, niebieski smok, pojawia się po instancji w ludzkiej postaci, by kontynuować historię Anveeny i Sunwell.",
      "Taras należał do magistrów Silvermoon - arkanowej elity krwawych elfów.",
    },
  },
  bosses = {
    {
      key = "selin",
      npc = { 24723 },
      en = {
        name = "Selin Fireheart",
        keys = {
          "He drains a Fel Crystal to restore mana and gain Mana Rage - destroy the crystal he channels on immediately.",
          "Drain Life and Drain Mana on random players. Without mana he cannot cast his big Fel Explosion.",
        },
        lead = "Option: kill all crystals before the pull, or assign DPS to break each crystal he uses. Mana drainers help.",
      },
      pl = {
        name = "Selin Fireheart",
        keys = {
          "Wysysa Fel Crystal, żeby odzyskać manę i dostać Mana Rage - od razu zniszczcie kryształ, z którego czerpie.",
          "Drain Life i Drain Mana na losowych graczach. Bez many nie rzuci dużego Fel Explosion.",
        },
        lead = "Opcja: zniszczcie wszystkie kryształy przed pullem albo przydziel DPS do każdego kryształu, którego użyje. Palenie many pomaga.",
      },
    },
    {
      key = "vexallus",
      npc = { 24744 },
      en = {
        name = "Vexallus",
        keys = {
          "Pure Energy adds spawn - kill them. Each kill gives Energy Feedback (stacking damage taken) - rotate who kills them.",
          "Chain Lightning and Arcane Shock hit the group. At 20% Overload: burn him fast.",
        },
        lead = "Assign 2 players to alternate on Pure Energy. Healers save mana for the last 20%.",
      },
      pl = {
        name = "Vexallus",
        keys = {
          "Pojawiają się addy Pure Energy - zabijajcie je. Każde zabicie daje Energy Feedback (więcej otrzymanych obrażeń) - zmieniajcie się.",
          "Chain Lightning i Arcane Shock bije grupę. Na 20% Overload: szybko go dobijcie.",
        },
        lead = "Przydziel 2 osoby do zmiany na Pure Energy. Healerzy oszczędzają manę na ostatnie 20%.",
      },
    },
    {
      key = "delrissa",
      npc = { 24560 },
      en = {
        name = "Priestess Delrissa",
        keys = {
          "She brings 4 random companions (rogue, warlock, mage, hunter, shaman, druid, warrior, engineer) - crowd-control as many as you can.",
          "Kill order: Delrissa (she heals) or the most dangerous companion, then the rest. Loot appears when all are dead.",
        },
        lead = "Look at the companions before the pull and assign crowd-control and kill order. Interrupt Delrissa's heals.",
        hard = "Heroic: very hard without crowd-control - Polymorph, Sap, Shackle and Banish are gold here.",
      },
      pl = {
        name = "Priestess Delrissa",
        keys = {
          "Przychodzi z 4 losowymi towarzyszami (rogue, warlock, mag, hunter, szaman, druid, wojownik, inżynier) - CC na ilu się da.",
          "Kolejność: Delrissa (leczy) albo najgroźniejszy towarzysz, potem reszta. Loot pojawia się, gdy wszyscy zginą.",
        },
        lead = "Przed pullem obejrzyj towarzyszy i przydziel CC oraz kolejność zabijania. Przerywajcie leczenie Delrissy.",
        hard = "Heroic: bardzo trudno bez CC - Polymorph, Sap, Shackle i Banish są tu na wagę złota.",
      },
    },
    {
      key = "kaelthas",
      npc = { 24664 },
      en = {
        name = "Kael'thas Sunstrider",
        keys = {
          "Phase 1: interrupt Fireball. Kill the Phoenix, then its Egg before it hatches again. Move out of Flame Strike.",
          "Phase 2 at 50%: Gravity Lapse - everyone floats. Fly away from Arcane Spheres and keep attacking him.",
        },
        lead = "Assign interrupts on Fireball and DPS on Phoenix + Egg. In phase 2 everyone uses the floating to dodge spheres.",
        hard = "Heroic: Shock Barrier then Pyroblast - break the barrier and interrupt Pyroblast or someone dies.",
        trivia = { "Players fight Kael'thas twice in TBC: as the last boss of The Eye (25 players) and here in a 5-player dungeon." },
      },
      pl = {
        name = "Kael'thas Sunstrider",
        keys = {
          "Faza 1: przerywajcie Fireball. Zabijcie Phoenixa, potem Jajo, zanim się znów wykluje. Wychodźcie z Flame Strike.",
          "Faza 2 na 50%: Gravity Lapse - wszyscy unoszą się w powietrzu. Odlatujcie od Arcane Spheres i dalej bijcie go.",
        },
        lead = "Przydziel przerwania na Fireball i DPS na Phoenixa + Jajo. W fazie 2 wszyscy latają, unikając kul.",
        hard = "Heroic: Shock Barrier, potem Pyroblast - rozbijcie tarczę i przerwijcie Pyroblast, inaczej ktoś zginie.",
        trivia = { "W TBC walczy się z Kael'thasem dwa razy: jako ostatnim bossem The Eye (25 osób) i tutaj, w lochu 5-osobowym." },
      },
    },
  },
})
