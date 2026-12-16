-- RaidCompass data: The Blood Furnace
local RC = RaidCompass

RC:RegisterInstance({
  key = "BF",
  order = 302,
  cat = "tbc_d",
  level = "61-63",
  maps = {},
  zones = { "The Blood Furnace" },
  en = {
    name = "The Blood Furnace",
    info = "5-player dungeon of Hellfire Citadel in Hellfire Peninsula. Entrance in the courtyard of the citadel, next to Ramparts. Three bosses.",
    tips = {
      "The Broggok event releases four waves of fel orcs from cells before the boss - rest to full mana between waves.",
      "Many packs have casters and Shadowmoon warlocks - interrupt and crowd-control them.",
      "Keli'dan's room has five channelers - pull them one by one if possible before engaging the boss.",
      "Heroic needs the Flamewrought Key (Revered with Honor Hold or Thrallmar).",
    },
    trivia = {
      "This is where the fel orcs are made: the Shadowmoon channelers drain the blood of the captive pit lord Magtheridon to create the Fel Horde.",
      "Keli'dan the Breaker leads the channelers who keep Magtheridon chained in the room below.",
      "The Maker is the warlock responsible for the 'production' of new fel orcs, hence his name.",
    },
  },
  pl = {
    name = "The Blood Furnace",
    info = "Loch 5-osobowy w Hellfire Citadel na Hellfire Peninsula. Wejście na dziedzińcu cytadeli, obok Ramparts. Trzech bossów.",
    tips = {
      "Event Broggoka wypuszcza z cel cztery fale fel orków przed bossem - między falami regenerujcie manę.",
      "W wielu grupach są casterzy i warlocki Shadowmoon - przerywajcie i dawajcie CC.",
      "W sali Keli'dana jest pięciu channelerów - jeśli się da, pullujcie ich po jednym przed bossem.",
      "Heroic wymaga Flamewrought Key (Revered u Honor Hold lub Thrallmar).",
    },
    trivia = {
      "Tutaj powstają fel orki: channelerzy Shadowmoon pobierają krew uwięzionego pit lorda Magtheridona, tworząc Fel Hordę.",
      "Keli'dan the Breaker dowodzi channelerami, którzy trzymają Magtheridona w łańcuchach w sali poniżej.",
      "The Maker to warlock odpowiedzialny za 'produkcję' nowych fel orków - stąd jego imię.",
    },
  },
  bosses = {
    {
      key = "maker",
      npc = { 17381 },
      en = {
        name = "The Maker",
        keys = {
          "Exploding Beaker knocks players back and Acid Spray hits in front - tank faces him away from the group.",
          "Domination mind-controls a player - crowd-control or wait it out, do not kill your friend.",
        },
        lead = "Simple tank-and-spank. Clear the room first so no packs join, and keep crowd-control ready for Domination.",
        hard = "Heroic: Domination lasts longer and Acid Spray hurts - healers watch the tank.",
      },
      pl = {
        name = "The Maker",
        keys = {
          "Exploding Beaker odrzuca graczy, a Acid Spray bije przed nim - tank odwraca go od grupy.",
          "Domination przejmuje kontrolę nad graczem - dajcie mu CC albo przeczekajcie, nie zabijajcie kolegi.",
        },
        lead = "Prosty tank-and-spank. Najpierw wyczyśćcie salę, żeby nikt nie dołączył, i miejcie CC na Domination.",
        hard = "Heroic: Domination trwa dłużej, a Acid Spray mocno boli - healerzy pilnują tanka.",
      },
    },
    {
      key = "broggok",
      npc = { 17380 },
      en = {
        name = "Broggok",
        keys = {
          "Pull the lever: four cells open one after another, each with fel orc Neophytes. Kill each wave in the doorway.",
          "Broggok: Poison Cloud on the ground - move out immediately. Slime Spray hits in front - tank faces him away.",
          "Ranged stay spread so one cloud does not hit everybody.",
        },
        lead = "Rest to full between waves. Use AoE on the Neophyte waves and save cooldowns for Broggok himself.",
        hard = "Heroic: the waves hit much harder - use crowd-control and kill one orc at a time if AoE is not enough.",
      },
      pl = {
        name = "Broggok",
        keys = {
          "Pociągnijcie dźwignię: cztery cele otwierają się po kolei, w każdej fel orki Neophyte. Zabijajcie każdą falę w przejściu.",
          "Broggok: Poison Cloud na ziemi - natychmiast wychodźcie. Slime Spray bije do przodu - tank odwraca go od grupy.",
          "Rangedzi stoją osobno, żeby jedna chmura nie trafiła wszystkich.",
        },
        lead = "Między falami regeneracja do pełna. AoE na fale Neophyte, cooldowny zostawcie na samego Broggoka.",
        hard = "Heroic: fale biją znacznie mocniej - dajcie CC i zabijajcie po jednym orku, jeśli AoE nie wystarcza.",
      },
    },
    {
      key = "kelidan",
      npc = { 17377 },
      en = {
        name = "Keli'dan the Breaker",
        keys = {
          "Kill the five Shadowmoon Channelers around him first - he wakes up when they die or when you attack him.",
          "When he yells 'Closer... come closer!' he pulls everyone in and casts Burning Nova - run out of melee range at once.",
          "Shadow Bolt Volley and Corruption hit the whole group - healers keep everyone topped up.",
        },
        lead = "Pull channelers one at a time if possible. On the boss, call 'run out' at every Burning Nova emote.",
        tank = "Stay in melee, run out only on Burning Nova and come back right after it.",
        hard = "Heroic: Burning Nova is lethal for clothies - everyone must run out, the tank may use a cooldown and stay in.",
      },
      pl = {
        name = "Keli'dan the Breaker",
        keys = {
          "Najpierw zabijcie pięciu Shadowmoon Channelerów wokół niego - budzi się, gdy zginą albo gdy go zaatakujecie.",
          "Gdy krzyczy 'Closer... come closer!', przyciąga wszystkich i rzuca Burning Nova - od razu wybiegajcie z zasięgu melee.",
          "Shadow Bolt Volley i Corruption bije całą grupę - healerzy trzymają wszystkich na pełnym HP.",
        },
        lead = "Jeśli się da, pullujcie channelerów po jednym. Na bossie wołaj 'wybiegać' przy każdym Burning Nova.",
        tank = "Stój w melee, wybiegaj tylko na Burning Nova i wracaj zaraz po nim.",
        hard = "Heroic: Burning Nova zabija kogoś w materiale - wszyscy wybiegają, tank może użyć cooldownu i zostać.",
      },
    },
  },
})
