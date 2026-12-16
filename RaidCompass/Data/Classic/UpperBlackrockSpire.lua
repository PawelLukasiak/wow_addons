-- RaidCompass data: Upper Blackrock Spire
local RC = RaidCompass

RC:RegisterInstance({
  key = "UBRS",
  order = 174,
  cat = "classic_d",
  level = "58-60",
  maps = {},
  zones = { "Blackrock Spire" },
  en = {
    name = "Upper Blackrock Spire",
    info = "Upper half of the orc fortress on Blackrock Mountain, a 10-player dungeon raid. Shares the zone 'Blackrock Spire' with Lower Blackrock Spire, so pick it manually in the addon. Dark Horde, black dragonflight, Rend Blackhand and General Drakkisath.",
    tips = {
      "It is a 10-player instance: form a raid group. At 60 a 5-man group with good gear can still do it, at leveling pace bring 10.",
      "In vanilla the gate needed the Seal of Ascension key (made in LBRS); it was removed in Wrath of the Lich King, so you can go straight in.",
      "Rend's event (Halls of the Ancestors) is a long series of waves; do not stop in the middle of it and keep mana up between waves.",
      "Horde players can hand in Rend's head to Thrall for the Warchief's Blessing buff for everyone in Orgrimmar.",
    },
    trivia = {
      "Warchief Rend Blackhand, son of Blackhand the Destroyer, leads the Dark Horde and refuses to accept Thrall as Warchief.",
      "Lord Victor Nefarius (Nefarian in disguise) taunts the group during the Rend event.",
      "Killing General Drakkisath was part of the old Onyxia's Lair attunement for both factions.",
      "UBRS originally allowed up to 15 players and was later capped at 10.",
    },
  },
  pl = {
    name = "Upper Blackrock Spire",
    info = "Górna część orczej twierdzy na Blackrock Mountain - raid lochowy na 10 osób. Dzieli strefę 'Blackrock Spire' z Lower Blackrock Spire, więc wybierz go w addonie ręcznie. Dark Horde, czarne smoki, Rend Blackhand i General Drakkisath.",
    tips = {
      "To instancja na 10 osób: zróbcie grupę raidową. Na 60 dobrze ubrana piątka da radę, podczas levelowania weźcie dziesięć osób.",
      "W klasyku brama wymagała klucza Seal of Ascension (robionego w LBRS); w Wrath of the Lich King go usunięto, więc wchodzicie od razu.",
      "Event Renda (Halls of the Ancestors) to długa seria fal; nie przerywajcie go w połowie i dbajcie o manę między falami.",
      "Gracze Hordy mogą oddać głowę Renda Thrallowi - wszyscy w Orgrimmarze dostają buff Warchief's Blessing.",
    },
    trivia = {
      "Warchief Rend Blackhand, syn Blackhanda Niszczyciela, dowodzi Dark Horde i nie uznaje Thralla za Wodza.",
      "Lord Victor Nefarius (przebrany Nefarian) drwi z grupy podczas eventu Renda.",
      "Zabicie Generała Drakkisatha było częścią dawnego attunementu do Leża Onyksji dla obu frakcji.",
      "UBRS początkowo mieścił do 15 graczy, później limit obniżono do 10.",
    },
  },
  bosses = {
    {
      key = "emberseer",
      npc = { 9816 },
      en = {
        name = "Pyroguard Emberseer",
        keys = {
          "Clicking the altar wakes the Blackhand Incarcerators around the room - kill them all, then Emberseer breaks free.",
          "Fire Nova and Flamebuffet (stacking fire damage taken) - tank swap or heal through, ranged spread.",
        },
        lead = "Have the group in position before the altar is used. Fire resistance helps the tank; the door onward opens after he dies.",
      },
      pl = {
        name = "Pyroguard Emberseer",
        keys = {
          "Kliknięcie ołtarza budzi Blackhand Incarceratorów w sali - zabijcie wszystkich, wtedy Emberseer się uwalnia.",
          "Fire Nova i Flamebuffet (rosnące obrażenia od ognia) - zmiana tanków albo mocne leczenie, rangedzi rozproszeni.",
        },
        lead = "Ustaw grupę, zanim ktoś kliknie ołtarz. Odporność na ogień pomaga tankowi; drzwi dalej otwierają się po jego śmierci.",
      },
    },
    {
      key = "solakar",
      npc = { 10264 },
      en = {
        name = "Solakar Flamewreath",
        keys = {
          "Rookery: using the Father Flame starts waves of Rookery Guardians and Hatchers, then Solakar arrives.",
          "Do NOT walk over the dragon eggs - they hatch into whelps. Stay on the path.",
        },
        lead = "Pick a spot near the entrance with no eggs. AoE the waves, kill Hatchers fast (they break eggs).",
      },
      pl = {
        name = "Solakar Flamewreath",
        keys = {
          "Rookery: użycie Father Flame zaczyna fale Rookery Guardians i Hatchers, potem przychodzi Solakar.",
          "NIE chodźcie po smoczych jajach - wykluwają się smoczęta. Trzymajcie się ścieżki.",
        },
        lead = "Wybierz miejsce przy wejściu bez jaj. AoE na fale, szybko zabijajcie Hatcherów (rozbijają jaja).",
      },
    },
    {
      key = "jed",
      npc = { 10509 },
      en = {
        name = "Jed Runewatcher",
        keys = {
          "Rare spawn near the Rookery - not always present.",
          "Shield Slam and Shield Charge on random players; simple kill.",
        },
        lead = "Optional. Kill him if he is up - drops good blue items.",
      },
      pl = {
        name = "Jed Runewatcher",
        keys = {
          "Rzadki boss w pobliżu Rookery - nie zawsze jest.",
          "Shield Slam i Shield Charge na losowych graczy; łatwy.",
        },
        lead = "Opcjonalny. Jeśli jest, zabijcie go - wypadają dobre niebieskie przedmioty.",
      },
    },
    {
      key = "goraluk",
      npc = { 10899 },
      en = {
        name = "Goraluk Anvilcrack",
        keys = {
          "Orc blacksmith with guards. Simple fight - kill the guards first.",
          "Blacksmiths need him for some plans and quests.",
        },
        lead = "Short optional stop next to the Rend event hall.",
      },
      pl = {
        name = "Goraluk Anvilcrack",
        keys = {
          "Ork-kowal ze strażą. Prosta walka - najpierw strażnicy.",
          "Kowale potrzebują go do niektórych planów i questów.",
        },
        lead = "Krótki opcjonalny przystanek obok sali eventu Renda.",
      },
    },
    {
      key = "rend",
      npc = { 10429, 10339 },
      kill = { 10429 },
      en = {
        name = "Warchief Rend Blackhand",
        keys = {
          "Start at the throne: many waves of orcs and dragonkin enter the arena. Fight near the doors you came in, not in the middle.",
          "Then Rend comes riding Gyth. Kill Gyth (flame breath, knockback), then Rend dismounts and fights on foot.",
          "Rend: Whirlwind and Cleave - melee step out on Whirlwind.",
        },
        lead = "Assign targets for the waves (kill dragonkin casters first). Keep everyone at the entrance side and drink between waves. Horde: loot the head.",
        trivia = { "Rend's father Blackhand was Warchief of the Horde in the First War, until Orgrim Doomhammer killed him and took his place." },
      },
      pl = {
        name = "Warchief Rend Blackhand",
        keys = {
          "Start przy tronie: na arenę wchodzi wiele fal orków i smoczych istot. Walczcie przy drzwiach, którymi weszliście, nie na środku.",
          "Potem Rend wjeżdża na Gyth. Zabijcie Gyth (ogień, odrzut), wtedy Rend zsiada i walczy pieszo.",
          "Rend: Whirlwind i Cleave - melee wychodzi przy Whirlwind.",
        },
        lead = "Przydziel cele na fale (najpierw casterzy smoczych istot). Wszyscy przy wejściu, piją między falami. Horda: zabierzcie głowę.",
        trivia = { "Ojciec Renda, Blackhand, był Wodzem Hordy w Pierwszej Wojnie, dopóki Orgrim Doomhammer go nie zabił i nie zajął jego miejsca." },
      },
    },
    {
      key = "beast",
      npc = { 10430 },
      en = {
        name = "The Beast",
        keys = {
          "Huge beast: Terrifying Roar (fear), Fireball and Berserker Charge on random players.",
          "Tank near a wall; Fear Ward / Tremor Totem on the tank; ranged spread out.",
        },
        lead = "Clear the corridor before him carefully. Feared players running into trash is the usual wipe.",
      },
      pl = {
        name = "The Beast",
        keys = {
          "Wielka bestia: Terrifying Roar (fear), Fireball i Berserker Charge na losowych graczy.",
          "Tank przy ścianie; Fear Ward / Tremor Totem na tanka; rangedzi rozproszeni.",
        },
        lead = "Ostrożnie wyczyść korytarz przed nim. Typowy wipe to wystraszeni gracze wbiegający w trash.",
      },
    },
    {
      key = "drakkisath",
      npc = { 10363 },
      en = {
        name = "General Drakkisath",
        keys = {
          "Comes with two Chromatic Elite Guards - off-tanks or CC hold them away from the general.",
          "Flamestrike and Conflagration (fire, disorient) - move out of fire, tank faces him away.",
        },
        lead = "Clear the hall first. Pull the guards apart from Drakkisath if you can; kill guards first in a weaker group.",
        trivia = { "Drakkisath guards the way into Blackwing Lair; touching the orb behind him was the BWL attunement." },
      },
      pl = {
        name = "General Drakkisath",
        keys = {
          "Przychodzi z dwoma Chromatic Elite Guards - offtanki lub CC trzymają ich z dala od generała.",
          "Flamestrike i Conflagration (ogień, dezorientacja) - wychodźcie z ognia, tank odwraca go od grupy.",
        },
        lead = "Najpierw wyczyść halę. Jeśli się da, rozdziel strażników i Drakkisatha; słabsza grupa zabija najpierw strażników.",
        trivia = { "Drakkisath strzeże wejścia do Blackwing Lair; dotknięcie kuli za nim było attunementem do BWL." },
      },
    },
  },
})
