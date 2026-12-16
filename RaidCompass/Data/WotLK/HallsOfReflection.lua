-- RaidCompass data: Halls of Reflection
local RC = RaidCompass

RC:RegisterInstance({
  key = "HOR",
  order = 530,
  cat = "wotlk_d",
  level = "80",
  maps = { "HallsofReflection" },
  zones = { "Halls of Reflection" },
  en = {
    name = "Halls of Reflection",
    info = "5-player dungeon in the Frozen Halls of Icecrown Citadel, the last ICC 5-man. Encounters: spirit waves with Falric and Marwyn, the Frostsworn General, and the escape from the Lich King.",
    tips = {
      "Outside the Dungeon Finder, entry requires finishing the Pit of Saron quest chain ('Deliverance from the Pit').",
      "The spirit waves come one after another (Falric arrives as the 5th wave, Marwyn as the 10th) - pull every wave away from the doors and AoE; kill priests and riflemen first.",
      "The escape: Jaina or Sylvanas breaks ice walls while the Lich King follows; kill every add wave quickly or he catches you.",
      "Have a full-mana pull plan before the escape - there is no time to drink during it.",
    },
    trivia = {
      "Uther the Lightbringer's spirit, trapped in Frostmourne, reveals that if the Lich King dies someone must take his place, or the Scourge will run rampant.",
      "Falric and Marwyn were Arthas' captains in Lordaeron who helped him purge Stratholme.",
      "At the end the gunship (The Skybreaker or Orgrim's Hammer) blasts the ice and pulls the party to safety.",
      "The escape is one of the few encounters in WoW where the 'boss' is an unbeatable Lich King chasing the party.",
    },
  },
  pl = {
    name = "Halls of Reflection",
    info = "Loch na 5 osób w Frozen Halls w Icecrown Citadel, ostatni z 5-osobowych lochów ICC. Walki: fale duchów z Falrikiem i Marwynem, Frostsworn General i ucieczka przed Lich Kingiem.",
    tips = {
      "Poza Dungeon Finderem wejście wymaga ukończenia łańcucha questów Pit of Saron ('Deliverance from the Pit').",
      "Fale duchów idą jedna po drugiej (Falric przychodzi jako 5. fala, Marwyn jako 10.) - odciągajcie każdą falę od drzwi i AoE; najpierw kapłani i strzelcy.",
      "Ucieczka: Jaina albo Sylvanas rozbija lodowe ściany, a Lich King idzie za wami; szybko zabijajcie każdą falę addów, bo was dogoni.",
      "Przed ucieczką miejcie pełną manę i plan - w trakcie nie ma czasu na picie.",
    },
    trivia = {
      "Duch Uthera Lightbringera, uwięziony we Frostmourne, wyjawia, że jeśli Lich King zginie, ktoś musi zająć jego miejsce, inaczej Plaga wymknie się spod kontroli.",
      "Falric i Marwyn byli kapitanami Arthasa w Lordaeronie, którzy pomogli mu oczyścić Stratholme.",
      "Na koniec okręt powietrzny (The Skybreaker albo Orgrim's Hammer) rozbija lód i zabiera drużynę w bezpieczne miejsce.",
      "Ucieczka to jedna z niewielu walk w WoW, gdzie 'bossem' jest niepokonany Lich King goniący drużynę.",
    },
  },
  bosses = {
    {
      key = "falric",
      npc = { 38112 },
      en = {
        name = "Falric",
        keys = {
          "Comes after the first 4 spirit waves. Impending Despair and Quivering Strike on the tank.",
          "Defiling Horror (at 66% and 33%) fears the group - Fear Ward / Tremor Totem.",
        },
        lead = "Recover between waves if possible; save cooldowns for Falric's fears.",
      },
      pl = {
        name = "Falric",
        keys = {
          "Przychodzi po pierwszych 4 falach duchów. Impending Despair i Quivering Strike na tanku.",
          "Defiling Horror (na 66% i 33%) straszy grupę - Fear Ward / Tremor Totem.",
        },
        lead = "Odnawiajcie się między falami, jeśli się da; cooldowny na feary Falrika.",
      },
    },
    {
      key = "marwyn",
      npc = { 38113 },
      en = {
        name = "Marwyn",
        keys = {
          "Comes after the next 4 spirit waves. Well of Corruption on the floor - move out.",
          "Corrupted Flesh is a frontal cone - face him away. Shared Suffering on a player - healers watch.",
          "Obliterate hits the tank very hard.",
        },
        lead = "Tank faces him away from the group; everyone avoids the Well of Corruption.",
      },
      pl = {
        name = "Marwyn",
        keys = {
          "Przychodzi po kolejnych 4 falach duchów. Well of Corruption na podłodze - wychodźcie.",
          "Corrupted Flesh to stożek przed nim - obróć go od grupy. Shared Suffering na graczu - healerzy uważajcie.",
          "Obliterate bardzo mocno bije tanka.",
        },
        lead = "Tank obraca go od grupy; wszyscy unikają Well of Corruption.",
      },
    },
    {
      key = "general",
      npc = { 36723 },
      en = {
        name = "Frostsworn General",
        keys = {
          "In the corridor after Marwyn. He summons Spiritual Reflections - mirror images of each party member; kill them.",
          "Ice Shards and Throw Shield on players - healers keep the group up.",
        },
        lead = "AoE the reflections, then finish the general.",
      },
      pl = {
        name = "Frostsworn General",
        keys = {
          "W korytarzu po Marwynie. Przyzywa Spiritual Reflections - lustrzane odbicia każdego gracza; zabijcie je.",
          "Ice Shards i Throw Shield na graczach - healerzy trzymają grupę.",
        },
        lead = "AoE na odbicia, potem dobijcie generała.",
      },
    },
    {
      key = "escape",
      npc = { 36954 },
      kill = {},
      en = {
        name = "Escape from the Lich King",
        keys = {
          "Follow Jaina/Sylvanas; at each ice wall waves of Raging Ghouls, Risen Witch Doctors and Lumbering Abominations spawn.",
          "Kill every wave fast - the wall breaks only when all adds are dead, and the Lich King keeps walking.",
          "Tank grabs the ghouls, DPS kill Witch Doctors first; never stand in the abominations' Vomit Spray.",
        },
        lead = "4 ice walls in total; pull the adds to the wall, AoE, and run after Jaina/Sylvanas. Mark done manually when the gunship arrives.",
        hard = "Achievement 'We're Not Retreating; We're Advancing in a Different Direction': a timed heroic achievement for escaping the Lich King quickly - check the time limit in the achievement UI.",
      },
      pl = {
        name = "Escape from the Lich King",
        keys = {
          "Idźcie za Jainą/Sylvanas; przy każdej lodowej ścianie pojawiają się fale Raging Ghouls, Risen Witch Doctors i Lumbering Abominations.",
          "Zabijajcie każdą falę szybko - ściana pęka dopiero, gdy padną wszystkie addy, a Lich King idzie dalej.",
          "Tank łapie ghule, DPS najpierw Witch Doctory; nigdy nie stójcie w Vomit Spray abominacji.",
        },
        lead = "Razem 4 lodowe ściany; ściągajcie addy pod ścianę, AoE i biegnijcie za Jainą/Sylvanas. Gdy przyleci okręt, zalicz ręcznie.",
        hard = "Achievement 'We're Not Retreating; We're Advancing in a Different Direction': achievement heroic na czas za szybką ucieczkę przed Lich Kingiem - limit czasu sprawdź w oknie achievementów.",
      },
    },
  },
})
