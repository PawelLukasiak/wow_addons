-- RaidCompass data: The Forge of Souls
local RC = RaidCompass

RC:RegisterInstance({
  key = "FOS",
  order = 526,
  cat = "wotlk_d",
  level = "80",
  maps = { "TheForgeofSouls" },
  zones = { "The Forge of Souls" },
  en = {
    name = "The Forge of Souls",
    info = "5-player dungeon in the Frozen Halls of Icecrown Citadel - the first of three ICC 5-mans (then Pit of Saron and Halls of Reflection). Bosses: Bronjahm and the Devourer of Souls.",
    tips = {
      "Start of the Frozen Halls quest chain: talk to Jaina Proudmoore (Alliance) or Sylvanas Windrunner (Horde) at the entrance and pick up the quests.",
      "The Dungeon Finder asks for item level 200 on normal and 219 on heroic for the Frozen Halls.",
      "Short instance with dense trash - the Soulguard casters and Spiteful Apparitions hit hard; interrupt and kite.",
      "Finish Forge of Souls first: its quest leads into Pit of Saron, which leads into Halls of Reflection.",
    },
    trivia = {
      "The Forge of Souls is where captured souls are brought to fuel the Scourge; the Devourer of Souls is a giant construct made of tormented spirits.",
      "Jaina and Sylvanas enter the Frozen Halls hoping to reach Frostmourne and learn the Lich King's weaknesses.",
      "The Frozen Halls dungeons were added in patch 3.3 together with the Icecrown Citadel raid.",
    },
  },
  pl = {
    name = "The Forge of Souls",
    info = "Loch na 5 osób w Frozen Halls w Icecrown Citadel - pierwszy z trzech 5-osobowych lochów ICC (potem Pit of Saron i Halls of Reflection). Bossowie: Bronjahm i Devourer of Souls.",
    tips = {
      "Początek łańcucha questów Frozen Halls: porozmawiaj z Jainą Proudmoore (Przymierze) albo Sylvanas Windrunner (Horda) przy wejściu i weź questy.",
      "Dungeon Finder wymaga item level 200 na normalu i 219 na heroicu w Frozen Halls.",
      "Krótki loch z gęstym trashem - casterzy Soulguard i Spiteful Apparitions mocno biją; przerywajcie i kitujcie.",
      "Najpierw Forge of Souls: jego quest prowadzi do Pit of Saron, a ten do Halls of Reflection.",
    },
    trivia = {
      "Forge of Souls to miejsce, do którego trafiają pojmane dusze, by zasilać Plagę; Devourer of Souls to olbrzymi twór z udręczonych duchów.",
      "Jaina i Sylvanas wchodzą do Frozen Halls w nadziei, że dotrą do Frostmourne i poznają słabości Lich Kinga.",
      "Lochy Frozen Halls dodano w patchu 3.3 razem z raidem Icecrown Citadel.",
    },
  },
  bosses = {
    {
      key = "bronjahm",
      npc = { 36497 },
      en = {
        name = "Bronjahm",
        keys = {
          "Corrupt Soul: the marked player runs away from the boss - when it ends a Soul Fragment spawns and crawls back to heal him.",
          "Kill or slow the Soul Fragments before they reach Bronjahm.",
          "At 30% he channels Soulstorm - everyone stacks right next to him, inside the storm.",
        },
        lead = "Call the Corrupt Soul target and tell them to run out. At 30% everybody moves into melee range.",
        hard = "Achievement 'Soul Power': kill Bronjahm on heroic while 4 Soul Fragments are alive.",
      },
      pl = {
        name = "Bronjahm",
        keys = {
          "Corrupt Soul: oznaczony gracz odbiega od bossa - gdy debuff minie, pojawia się Soul Fragment, który pełznie go leczyć.",
          "Zabijajcie albo spowalniajcie Soul Fragmenty, zanim dojdą do Bronjahma.",
          "Na 30% channeluje Soulstorm - wszyscy stają tuż przy nim, wewnątrz burzy.",
        },
        lead = "Ogłaszaj cel Corrupt Soul i każ mu odbiec. Na 30% wszyscy podchodzą do melee.",
        hard = "Achievement 'Soul Power': zabij Bronjahma na heroicu, gdy żyją 4 Soul Fragmenty.",
      },
    },
    {
      key = "devourer",
      npc = { 36502 },
      en = {
        name = "Devourer of Souls",
        keys = {
          "Mirrored Soul: damage dealt to the boss is copied to the marked player - STOP DPS while it is up.",
          "Wailing Souls: he sweeps a beam in a cone - move behind him.",
          "Interrupt Phantom Blast; move out of Well of Souls; Unleashed Souls hit the group - healers be ready.",
        },
        lead = "Assign an interrupt rotation on Phantom Blast and call 'stop DPS' on Mirrored Soul.",
        hard = "Heroic achievement 'Three Faced' is earned on the Devourer of Souls - check the requirement in the achievement UI.",
      },
      pl = {
        name = "Devourer of Souls",
        keys = {
          "Mirrored Soul: obrażenia zadane bossowi kopiują się na oznaczonego gracza - PRZESTAŃCIE BIĆ, gdy jest aktywny.",
          "Wailing Souls: zamiata promieniem w stożku - przejdźcie za niego.",
          "Przerywajcie Phantom Blast; wychodźcie z Well of Souls; Unleashed Souls bije grupę - healerzy w gotowości.",
        },
        lead = "Ustal rotację przerwań na Phantom Blast i wołaj 'stop DPS' przy Mirrored Soul.",
        hard = "Achievement heroic 'Three Faced' zdobywa się na Devourer of Souls - sprawdź wymaganie w oknie achievementów.",
      },
    },
  },
})
