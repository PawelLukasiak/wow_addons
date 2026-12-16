-- RaidCompass data: Sethekk Halls
local RC = RaidCompass

RC:RegisterInstance({
  key = "SETH",
  order = 314,
  cat = "tbc_d",
  level = "67-69",
  maps = {},
  zones = { "Sethekk Halls" },
  en = {
    name = "Sethekk Halls",
    info = "5-player dungeon of Auchindoun in the Bone Wastes of Terokkar Forest, home of the Sethekk arakkoa. Two bosses, plus Anzu in heroic.",
    tips = {
      "Arakkoa casters polymorph and silence - interrupt and kill them first, watch patrols in the wide halls.",
      "Ikiss's Arcane Explosion can wipe the group - learn the pillars in his room before the pull.",
      "Druids: Anzu is summoned with the Raven Stone from the epic flight form quest line (heroic only).",
      "Heroic needs the Auchenai Key (Revered with Lower City).",
    },
    trivia = {
      "The Sethekk are arakkoa who abandoned the old gods for Anzu, the Raven God, and want to summon him to the mortal world.",
      "Talon King Ikiss rules the Sethekk from his throne deep in the halls.",
      "Anzu's summoning was tied to the druid quest for Swift Flight Form - only a druid could call him, which made him a rare heroic boss.",
    },
  },
  pl = {
    name = "Sethekk Halls",
    info = "Loch 5-osobowy w Auchindoun, w Bone Wastes w Terokkar Forest - siedziba arakkoa Sethekk. Dwóch bossów, w heroicu także Anzu.",
    tips = {
      "Casterzy arakkoa rzucają polymorph i silence - przerywajcie i zabijajcie ich pierwszych, uważajcie na patrole w szerokich salach.",
      "Arcane Explosion Ikissa potrafi zabić całą grupę - przed pullem poznajcie filary w jego sali.",
      "Druidzi: Anzu przywołuje się kamieniem Raven Stone z łańcucha questów epickiej formy lotu (tylko heroic).",
      "Heroic wymaga Auchenai Key (Revered u Lower City).",
    },
    trivia = {
      "Sethekk to arakkoa, którzy porzucili dawnych bogów dla Anzu, Boga Kruka, i chcą go przywołać do świata śmiertelników.",
      "Talon King Ikiss rządzi Sethekkami ze swojego tronu w głębi sal.",
      "Przywołanie Anzu było związane z questem druidów na Swift Flight Form - tylko druid mógł go wezwać, więc był to rzadki boss heroic.",
    },
  },
  bosses = {
    {
      key = "syth",
      npc = { 18472 },
      en = {
        name = "Darkweaver Syth",
        keys = {
          "At about 90%, 55% and 15% he summons four elementals (fire, frost, arcane, shadow) - kill them or AoE them down.",
          "He casts Chain Lightning and elemental shocks on random players - spread out a little.",
        },
        lead = "Save AoE for the elemental waves. The tank picks the elementals up quickly so they do not hit healers.",
      },
      pl = {
        name = "Darkweaver Syth",
        keys = {
          "Przy około 90%, 55% i 15% przywołuje cztery żywiołaki (ogień, lód, arcane, cień) - zabijcie je albo AoE.",
          "Rzuca Chain Lightning i żywiołowe shocki w losowych graczy - rozstawcie się lekko.",
        },
        lead = "AoE zostawcie na fale żywiołaków. Tank szybko je zbiera, żeby nie biły healerów.",
      },
    },
    {
      key = "ikiss",
      npc = { 18473 },
      en = {
        name = "Talon King Ikiss",
        keys = {
          "Arcane Explosion: he blinks to the middle and casts - everyone hides behind a pillar to break line of sight.",
          "Polymorph and Slow on random players. Arcane Volley hits the group.",
        },
        lead = "Point out the pillars before the pull. Call 'hide!' as soon as he blinks.",
        hard = "Heroic: Arcane Explosion is a certain kill without line of sight. Polymorph can be dispelled.",
      },
      pl = {
        name = "Talon King Ikiss",
        keys = {
          "Arcane Explosion: teleportuje się na środek i castuje - wszyscy chowają się za filarem, żeby zerwać linię wzroku.",
          "Polymorph i Slow na losowych graczy. Arcane Volley bije grupę.",
        },
        lead = "Przed pullem pokaż filary. Wołaj 'chować się!', gdy tylko się teleportuje.",
        hard = "Heroic: Arcane Explosion bez osłony to pewna śmierć. Polymorph można zdispelować.",
      },
    },
    {
      key = "anzu",
      npc = { 23035 },
      en = {
        name = "Anzu",
        keys = {
          "Heroic only, summoned by a druid with the Raven Stone. Paralyzing Screech stuns, Spell Bomb hurts casters.",
          "He summons Brood of Anzu (birds) and becomes immune - kill or AoE the birds, then continue on the boss.",
          "Bird god spirits around the room give buffs - stand near them when you need help.",
        },
        lead = "Optional heroic boss. Bring a druid with the quest and a group ready for AoE.",
      },
      pl = {
        name = "Anzu",
        keys = {
          "Tylko heroic, przywołuje go druid kamieniem Raven Stone. Paralyzing Screech ogłusza, Spell Bomb rani casterów.",
          "Przywołuje Brood of Anzu (ptaki) i staje się niewrażliwy - zabijcie albo AoE ptaki, potem dalej boss.",
          "Duchy ptasich bogów w sali dają buffy - stańcie przy nich, gdy potrzebujecie pomocy.",
        },
        lead = "Opcjonalny boss heroic. Zabierzcie druida z questem i grupę gotową na AoE.",
      },
    },
  },
})
