-- RaidCompass data: Blackrock Depths
local RC = RaidCompass

RC:RegisterInstance({
  key = "BRD",
  order = 160,
  cat = "classic_d",
  level = "52-60",
  maps = {},
  zones = { "Blackrock Depths" },
  en = {
    name = "Blackrock Depths",
    info = "Huge 5-player dungeon inside Blackrock Mountain (between Searing Gorge and Burning Steppes): Shadowforge City, the capital of the Dark Iron dwarves. Many bosses; most groups do it in several runs.",
    tips = {
      "BRD is too big for one run at leveling pace. Pick a goal: prison + Ring of Law, the Grim Guzzler bar route, or the full run to Emperor Thaurissan.",
      "The Shadowforge Key (quest 'Dark Iron Legacy': kill Fineous Darkvire for Ironfel, place it at the Shrine of Thaurissan) opens the Shadowforge City gate; a rogue can also pick the lock.",
      "Molten Core attunement: grab the Core Fragment inside BRD (quest 'Attunement to the Core' from Lothos Riftwaker in the mountain).",
      "In the Grim Guzzler do not attack anyone carelessly - hitting a bar NPC turns the whole tavern hostile.",
    },
    trivia = {
      "Sorcerer-Thane Thaurissan summoned Ragnaros during the War of the Three Hammers; the cataclysm created the Searing Gorge and the Burning Steppes.",
      "Princess Moira Bronzebeard, daughter of King Magni of Ironforge, married Emperor Dagran Thaurissan.",
      "BRD is one of the largest dungeons ever made for WoW, with over twenty bosses.",
      "The Grim Guzzler hosts Coren Direbrew, the boss of the Brewfest world event.",
    },
  },
  pl = {
    name = "Blackrock Depths",
    info = "Ogromny loch 5-osobowy w Blackrock Mountain (między Searing Gorge a Burning Steppes): Shadowforge City, stolica krasnoludów Dark Iron. Wielu bossów; większość grup robi go w kilku podejściach.",
    tips = {
      "BRD jest za duży na jedno podejście podczas levelowania. Wybierz cel: więzienie + Ring of Law, trasa przez bar Grim Guzzler albo pełny run do Emperora Thaurissana.",
      "Shadowforge Key (quest 'Dark Iron Legacy': zabij Fineous Darkvire'a dla Ironfel i połóż go przy Shrine of Thaurissan) otwiera bramę Shadowforge City; łotr też może otworzyć zamek wytrychem.",
      "Attunement do Molten Core: zabierzcie Core Fragment w BRD (quest 'Attunement to the Core' od Lothos Riftwakera w górze).",
      "W Grim Guzzler nie atakujcie nikogo bez sensu - uderzenie NPC w barze zmienia całą karczmę we wrogów.",
    },
    trivia = {
      "Sorcerer-Thane Thaurissan przywołał Ragnarosa podczas War of the Three Hammers; kataklizm stworzył Searing Gorge i Burning Steppes.",
      "Princess Moira Bronzebeard, córka króla Magniego z Ironforge, poślubiła Emperora Dagrana Thaurissana.",
      "BRD to jeden z największych lochów w historii WoW - ponad dwudziestu bossów.",
      "W Grim Guzzler podczas Brewfestu pojawia się Coren Direbrew - boss tego eventu.",
    },
  },
  bosses = {
    {
      key = "roccor",
      npc = { 9025 },
      en = {
        name = "Lord Roccor",
        keys = {
          "Fire/earth elemental near the entrance. Flame Shock and Earth Shock on the tank, Ground Tremor stuns nearby players.",
          "Simple fight; ranged stay out of the Ground Tremor range.",
        },
        lead = "First boss on the way down. Clear the patrols around before pulling.",
      },
      pl = {
        name = "Lord Roccor",
        keys = {
          "Żywiołak ognia/ziemi przy wejściu. Flame Shock i Earth Shock na tanka, Ground Tremor ogłusza osoby w pobliżu.",
          "Prosta walka; rangedzi stoją poza zasięgiem Ground Tremor.",
        },
        lead = "Pierwszy boss na drodze w dół. Przed pullem wyczyść patrole wokół.",
      },
    },
    {
      key = "gerstahn",
      npc = { 9018 },
      en = {
        name = "High Interrogator Gerstahn",
        keys = {
          "Detention Block. Shadow priest: Psychic Scream fears, Mana Burn drains healers.",
          "Interrupt or kill fast; dispel Shadow Word: Pain on the tank.",
        },
        lead = "Fear Ward / Tremor Totem helps. Watch that fears do not run people into the nearby guards.",
      },
      pl = {
        name = "High Interrogator Gerstahn",
        keys = {
          "Detention Block. Kapłanka cienia: Psychic Scream straszy, Mana Burn wypala manę healerom.",
          "Przerywajcie albo szybko zabijcie; zdejmujcie Shadow Word: Pain z tanka.",
        },
        lead = "Pomaga Fear Ward / Tremor Totem. Uważaj, żeby fear nie wpędził ludzi w pobliskich strażników.",
      },
    },
    {
      key = "ringoflaw",
      npc = { 9027, 9028, 9029, 9030, 9031, 9032, 16059 },
      en = {
        name = "Ring of Law",
        keys = {
          "Walk into the arena to start: two waves of beasts/monsters, then one random champion (Anub'shiah, Eviscerator, Gorosh, Grizzle, Hedrum or Ok'thor).",
          "Fight in the middle, not near the gates. After the champion dies, the gates open.",
        },
        lead = "Everyone in the arena must be ready - once started there is no going back. Theldren appears instead if someone uses the Banner of Provocation (quest).",
        trivia = { "High Justice Grimstone presides over the fights while Dark Iron spectators watch from the stands." },
      },
      pl = {
        name = "Ring of Law",
        keys = {
          "Wejdźcie na arenę, żeby zacząć: dwie fale bestii/potworów, potem jeden losowy czempion (Anub'shiah, Eviscerator, Gorosh, Grizzle, Hedrum lub Ok'thor).",
          "Walczcie na środku, nie przy bramach. Po śmierci czempiona bramy się otwierają.",
        },
        lead = "Wszyscy na arenie muszą być gotowi - po starcie nie ma odwrotu. Jeśli ktoś użyje Banner of Provocation (quest), zamiast czempiona pojawia się Theldren.",
        trivia = { "Walkom przewodniczy High Justice Grimstone, a krasnoludy Dark Iron oglądają je z trybun." },
      },
    },
    {
      key = "loregrain",
      npc = { 9024 },
      en = {
        name = "Pyromancer Loregrain",
        keys = {
          "Fire caster with a Searing Totem: kill the totem, interrupt his casts.",
          "Fire Nova hurts melee - step out when he starts it.",
        },
        lead = "Short fight on the way to the Black Anvil. Fire resistance is not needed.",
      },
      pl = {
        name = "Pyromancer Loregrain",
        keys = {
          "Caster ognia z Searing Totem: niszczcie totem, przerywajcie czary.",
          "Fire Nova rani melee - wychodźcie, gdy ją zaczyna.",
        },
        lead = "Krótka walka po drodze do Black Anvil. Odporność na ogień niepotrzebna.",
      },
    },
    {
      key = "incendius",
      npc = { 9017 },
      en = {
        name = "Lord Incendius",
        keys = {
          "At the Black Anvil. Mighty Blow knocks the tank back - tank with back to a wall.",
          "Fire Nova and Fire Storm hit the group; spread out and heal through it.",
        },
        lead = "Clear the Black Anvil area first. Curse of the Elemental Lord lowers fire resistance - mages/druids remove curses.",
      },
      pl = {
        name = "Lord Incendius",
        keys = {
          "Przy Black Anvil. Mighty Blow odrzuca tanka - tank plecami do ściany.",
          "Fire Nova i Fire Storm biją grupę; rozstawcie się i leczcie.",
        },
        lead = "Najpierw wyczyść okolicę Black Anvil. Curse of the Elemental Lord obniża odporność na ogień - magowie/druidzi zdejmują klątwy.",
      },
    },
    {
      key = "fineous",
      npc = { 9056 },
      en = {
        name = "Fineous Darkvire",
        keys = {
          "Dark Iron paladin-type: heals himself - interrupt his heals.",
          "Drops Ironfel for 'Dark Iron Legacy' (Shadowforge Key) and sometimes the mace Ironfoe.",
        },
        lead = "Kill him on every run until someone has the Shadowforge Key; it saves a lot of time later.",
      },
      pl = {
        name = "Fineous Darkvire",
        keys = {
          "Krasnolud w stylu paladyna: leczy się - przerywajcie leczenie.",
          "Wypada z niego Ironfel do 'Dark Iron Legacy' (Shadowforge Key), czasem buława Ironfoe.",
        },
        lead = "Zabijajcie go co run, dopóki ktoś nie ma Shadowforge Key - potem oszczędza to mnóstwo czasu.",
      },
    },
    {
      key = "baelgar",
      npc = { 9016 },
      en = {
        name = "Bael'Gar",
        keys = {
          "Giant fire elemental over the lava. Heavy fire damage on the tank.",
          "Stand out of lava, melee behind him, kill any adds he spawns.",
        },
        lead = "Optional boss for some quests. Healers keep the tank topped up; a fire resistance aura/totem helps.",
      },
      pl = {
        name = "Bael'Gar",
        keys = {
          "Wielki żywiołak ognia nad lawą. Mocne obrażenia od ognia na tanka.",
          "Nie stójcie w lawie, melee za nim, zabijajcie addy, które przywoła.",
        },
        lead = "Opcjonalny boss do kilku questów. Healerzy pilnują tanka; pomaga aura/totem odporności na ogień.",
      },
    },
    {
      key = "angerforge",
      npc = { 9033 },
      en = {
        name = "General Angerforge",
        keys = {
          "West Garrison. At low health he calls Anvilrage Reservists and Medics - save AoE and cooldowns for that.",
          "Kill the Medics first, they heal the general.",
        },
        lead = "Clear the garrison fully before pulling him. Burn him hard from 30% to limit the reinforcements.",
      },
      pl = {
        name = "General Angerforge",
        keys = {
          "West Garrison. Przy niskim HP wzywa Anvilrage Reservists i Medics - zostawcie AoE i cooldowny na tę chwilę.",
          "Najpierw zabijajcie Medyków, leczą generała.",
        },
        lead = "Przed pullem wyczyść cały garnizon. Od 30% palcie go mocno, żeby ograniczyć posiłki.",
      },
    },
    {
      key = "argelmach",
      npc = { 8983 },
      en = {
        name = "Golem Lord Argelmach",
        keys = {
          "Manufactory. He wakes up nearby golems when pulled - clear the golems in the room first.",
          "Interrupt Chain Lightning; Lightning Shield punishes melee.",
        },
        lead = "Pull the room golem by golem, then him. Casters do most damage here because of his shield.",
      },
      pl = {
        name = "Golem Lord Argelmach",
        keys = {
          "Manufactory. Po pullu budzi pobliskie golemy - najpierw wyczyśćcie golemy w sali.",
          "Przerywajcie Chain Lightning; Lightning Shield karze melee.",
        },
        lead = "Pulluj salę golem po golemie, potem jego. Casterzy robią tu większość obrażeń przez jego tarczę.",
      },
    },
    {
      key = "grimguzzler",
      npc = { 9537, 9543, 9499 },
      kill = {},
      en = {
        name = "The Grim Guzzler",
        keys = {
          "Bar area: Hurley Blackbreath, Ribbly Screwspigot and Plugger Spazzring. Attacking anyone turns the whole bar hostile.",
          "Do the bar quests in order and only pull what you are ready for.",
        },
        lead = "Hurley appears with his Blackbreath Crones as part of 'The Lost Thunderbrew Recipe'; Ribbly is a quest kill. Mark it done manually when your bar business is finished.",
        trivia = { "Private Rocknot, the drunk dwarf at the bar, will happily take your Dark Iron Ale - and break things for you." },
      },
      pl = {
        name = "The Grim Guzzler",
        keys = {
          "Bar: Hurley Blackbreath, Ribbly Screwspigot i Plugger Spazzring. Atak na kogokolwiek robi z całego baru wrogów.",
          "Róbcie questy w barze po kolei i pullujcie tylko to, na co jesteście gotowi.",
        },
        lead = "Hurley pojawia się z Blackbreath Crones w ramach 'The Lost Thunderbrew Recipe'; Ribbly to cel questa. Zaznacz ręcznie, gdy skończycie sprawy w barze.",
        trivia = { "Private Rocknot, pijany krasnolud przy barze, chętnie weźmie wasze Dark Iron Ale - i coś dla was rozwali." },
      },
    },
    {
      key = "phalanx",
      npc = { 9502 },
      en = {
        name = "Phalanx",
        keys = {
          "Big golem guarding the bar's back door. Thunderclap and Mighty Blow, plus a Fireball Volley.",
          "Tank faces him away, ranged spread to reduce volley damage.",
        },
        lead = "Kill him to open the route from the Grim Guzzler toward Flamelash and the Seven.",
      },
      pl = {
        name = "Phalanx",
        keys = {
          "Duży golem pilnujący tylnych drzwi baru. Thunderclap i Mighty Blow oraz Fireball Volley.",
          "Tank odwraca go od grupy, rangedzi rozproszeni, żeby zmniejszyć obrażenia z volley.",
        },
        lead = "Zabijcie go, żeby otworzyć drogę z Grim Guzzler w stronę Flamelasha i Siódemki.",
      },
    },
    {
      key = "flamelash",
      npc = { 9156 },
      en = {
        name = "Ambassador Flamelash",
        keys = {
          "Burning Spirits spawn from the runes around the room and walk to him - each one makes him stronger.",
          "Assign one or two people to kill spirits before they reach him; everyone else burns Flamelash.",
        },
        lead = "Fight in the middle of the room so spirits can be intercepted. Fast fight = fewer spirits.",
      },
      pl = {
        name = "Ambassador Flamelash",
        keys = {
          "Z run wokół sali wychodzą Burning Spirits i idą do niego - każdy go wzmacnia.",
          "Wyznacz 1-2 osoby do zabijania duchów, zanim do niego dojdą; reszta pali Flamelasha.",
        },
        lead = "Walczcie na środku sali, żeby przechwytywać duchy. Szybka walka = mniej duchów.",
      },
    },
    {
      key = "theseven",
      npc = { 9034, 9035, 9036, 9037, 9038, 9039, 9040 },
      kill = { 9034, 9035, 9036, 9037, 9038, 9039, 9040 },
      killAll = true,
      en = {
        name = "The Seven",
        keys = {
          "Summoners' Tomb: talk to Doom'rel to start. The seven dwarves attack one at a time, Doom'rel last.",
          "Each has its own trick (healer, caster, warrior...). Kill each one before the next joins.",
        },
        lead = "Do not start with low mana - there is no break between dwarves. After the last one dies, the vault with a chest opens.",
        trivia = { "The Seven are the spirits of the Dark Iron sorcerers who took part in summoning Ragnaros." },
      },
      pl = {
        name = "The Seven",
        keys = {
          "Summoners' Tomb: porozmawiaj z Doom'relem, żeby zacząć. Siedmiu krasnoludów atakuje po kolei, Doom'rel na końcu.",
          "Każdy ma swój trik (healer, caster, wojownik...). Zabijcie każdego, zanim dołączy następny.",
        },
        lead = "Nie zaczynajcie z niską maną - między krasnoludami nie ma przerwy. Po ostatnim otwiera się krypta ze skrzynią.",
        trivia = { "Siódemka to duchy czarowników Dark Iron, którzy brali udział w przywołaniu Ragnarosa." },
      },
    },
    {
      key = "magmus",
      npc = { 9938 },
      en = {
        name = "Magmus",
        keys = {
          "Giant in front of the throne room. During the fight the Ironhand Guardian statues breathe fire down the hall.",
          "Fight him away from the fire lines; War Stomp stuns nearby players.",
        },
        lead = "Clear the Lyceum (light the torches event) first. Move the fight out of the statue fire.",
      },
      pl = {
        name = "Magmus",
        keys = {
          "Olbrzym przed salą tronową. W trakcie walki posągi Ironhand Guardian zieją ogniem przez korytarz.",
          "Walczcie z dala od linii ognia; War Stomp ogłusza osoby w pobliżu.",
        },
        lead = "Najpierw wyczyść Lyceum (event z pochodniami). Przenieście walkę poza ogień z posągów.",
      },
    },
    {
      key = "thaurissan",
      npc = { 9019, 8929 },
      kill = { 9019 },
      en = {
        name = "Emperor Dagran Thaurissan",
        keys = {
          "Princess Moira heals the Emperor - CC or interrupt her, but do NOT kill her if anyone needs her alive for the quest.",
          "Hand of Thaurissan stuns, Avatar of Flame burns melee - healers watch the tank.",
        },
        lead = "Clear the guards in the throne room first. Alliance players on the 'The Princess Saved?' chain need Moira alive; Horde can kill her if they wish.",
        trivia = { "King Magni sends adventurers here believing his daughter was kidnapped and enchanted by Thaurissan." },
      },
      pl = {
        name = "Emperor Dagran Thaurissan",
        keys = {
          "Princess Moira leczy Imperatora - CC lub przerywajcie ją, ale NIE zabijajcie, jeśli ktoś potrzebuje jej żywej do questa.",
          "Hand of Thaurissan ogłusza, Avatar of Flame pali melee - healerzy pilnują tanka.",
        },
        lead = "Najpierw wyczyść strażników w sali tronowej. Gracze Przymierza z łańcucha 'The Princess Saved?' potrzebują żywej Moiry; Horda może ją zabić.",
        trivia = { "Król Magni wysyła tu poszukiwaczy przygód, wierząc, że jego córka została porwana i zaczarowana przez Thaurissana." },
      },
    },
  },
})
