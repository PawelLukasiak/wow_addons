-- RaidCompass data: Utgarde Pinnacle
local RC = RaidCompass

RC:RegisterInstance({
  key = "UP",
  order = 520,
  cat = "wotlk_d",
  level = "79-80",
  maps = { "UtgardePinnacle" },
  zones = { "Utgarde Pinnacle" },
  en = {
    name = "Utgarde Pinnacle",
    info = "5-player dungeon at the top of Utgarde in Howling Fjord (entrance reached by flying to the top of the keep). Bosses: Svala Sorrowgrave, Gortok Palehoof, Skadi the Ruthless and King Ymiron.",
    tips = {
      "The entrance is at the top of the Utgarde tower - a flying mount (or a summon) is the easy way.",
      "Gortok's event starts at the orb; it frees his beasts one at a time, the next one after the previous dies - keep mana in mind.",
      "Skadi's gauntlet: collect harpoons from the floor while running down the hall, then fire them from the Harpoon Launchers.",
    },
    trivia = {
      "King Ymiron rules the vrykul of Howling Fjord and swore loyalty to the Lich King, who promised to lift the Curse of Flesh.",
      "Ymiron once ordered the death of all weak, human-like vrykul newborns; children who were hidden away are said to be the ancestors of humans.",
      "Svala Sorrowgrave is a vrykul whom the Lich King turns into a val'kyr right in front of the party.",
      "Skadi rides the proto-drake Grauf; harpooning a flying drake out of the sky is the dungeon's signature mechanic.",
    },
  },
  pl = {
    name = "Utgarde Pinnacle",
    info = "Loch na 5 osób na szczycie Utgarde w Howling Fjord (do wejścia leci się na szczyt twierdzy). Bossowie: Svala Sorrowgrave, Gortok Palehoof, Skadi the Ruthless i King Ymiron.",
    tips = {
      "Wejście jest na szczycie wieży Utgarde - najprościej latającym wierzchowcem (albo przez summon).",
      "Event Gortoka zaczyna się przy kuli; uwalnia ona bestie po kolei, następną po śmierci poprzedniej - pilnujcie many.",
      "Gauntlet Skadiego: zbierajcie harpuny z podłogi, biegnąc korytarzem, potem strzelajcie nimi z Harpoon Launchers.",
    },
    trivia = {
      "King Ymiron rządzi vrykulami z Howling Fjord i przysiągł wierność Lich Kingowi, który obiecał zdjąć Curse of Flesh.",
      "Ymiron kazał niegdyś zabijać słabe, ludzkie z wyglądu noworodki vrykuli; ukryte dzieci uważa się za przodków ludzi.",
      "Svala Sorrowgrave to vrykulka, którą Lich King na oczach drużyny zmienia w val'kyr.",
      "Skadi dosiada proto-draka Graufa; strącanie latającego smoka harpunami to znak rozpoznawczy tego lochu.",
    },
  },
  bosses = {
    {
      key = "svala",
      npc = { 26668, 29281 },
      kill = { 26668 },
      en = {
        name = "Svala Sorrowgrave",
        keys = {
          "Ritual of the Sword: she lifts a player and three Ritual Channelers start channeling - kill all channelers fast.",
          "Call Flames sends fire at players; Sinister Strike on the tank.",
          "AoE classes can kill the channelers quickly - save AoE for each ritual.",
        },
        lead = "Assign all DPS to the channelers during each ritual; healers keep the sacrifice target alive.",
        hard = "Achievement 'The Incredible Hulk': get Svala to kill a Scourge Hulk with her Ritual of the Sword on heroic.",
      },
      pl = {
        name = "Svala Sorrowgrave",
        keys = {
          "Ritual of the Sword: unosi gracza, a trzech Ritual Channelers zaczyna rytuał - szybko zabijcie wszystkich channelerów.",
          "Call Flames wysyła ogień w graczy; Sinister Strike na tanku.",
          "Klasy z AoE szybko zabiją channelerów - zostawcie AoE na każdy rytuał.",
        },
        lead = "Podczas każdego rytuału wszyscy DPS na channelerów; healerzy utrzymują ofiarę przy życiu.",
        hard = "Achievement 'The Incredible Hulk': niech Svala zabije Scourge Hulka swoim Ritual of the Sword na heroicu.",
      },
    },
    {
      key = "gortok",
      npc = { 26687 },
      en = {
        name = "Gortok Palehoof",
        keys = {
          "Click the orb: it releases two beasts (four on heroic) one at a time - Worgen, Furbolg, Jormungar, Rhino - then Gortok.",
          "Ferocious Rhino: Gore bleed and Stomp. Massive Jormungar: poison spit and Acid Spit. Ravenous Furbolg: Chain Lightning.",
          "Gortok: Withering Roar (AoE), Impale and Arcing Smash - face him away.",
        },
        lead = "Drink before clicking the orb - there is little downtime between beasts. Gortok himself is simple.",
      },
      pl = {
        name = "Gortok Palehoof",
        keys = {
          "Kliknij kulę: uwalnia dwie bestie (cztery na heroicu) po kolei - Worgen, Furbolg, Jormungar, Rhino - a potem Gortoka.",
          "Ferocious Rhino: krwawienie Gore i Stomp. Massive Jormungar: plucie trucizną i Acid Spit. Ravenous Furbolg: Chain Lightning.",
          "Gortok: Withering Roar (AoE), Impale i Arcing Smash - obróć go od grupy.",
        },
        lead = "Napijcie się przed kliknięciem kuli - między bestiami jest mało przerwy. Sam Gortok jest prosty.",
      },
    },
    {
      key = "skadi",
      npc = { 26693, 26893 },
      kill = { 26693 },
      en = {
        name = "Skadi the Ruthless",
        keys = {
          "Gauntlet: run down the hall killing adds and picking up harpoons; Grauf breathes Freezing Cloud on one side - stay on the other.",
          "Use the Harpoon Launchers at the end to shoot Grauf 3 times - Skadi then jumps down.",
          "Skadi: Crush on the tank, Poisoned Spear (cure it), Whirlwind - melee step out.",
        },
        lead = "Assign one or two players to grab harpoons and man the launchers; the tank holds the add waves.",
        hard = "Achievement 'Lodi Dodi We Loves the Skadi': kill Skadi on heroic within 3 minutes of starting the gauntlet.",
        trivia = { "The achievement name references the hip-hop track 'Lodi Dodi' (Snoop Dogg, 1993), itself a cover of Slick Rick's 'La Di Da Di'." },
      },
      pl = {
        name = "Skadi the Ruthless",
        keys = {
          "Gauntlet: biegnijcie korytarzem, zabijając addy i zbierając harpuny; Grauf zieje Freezing Cloud po jednej stronie - stójcie po drugiej.",
          "Na końcu z Harpoon Launchers trafcie Graufa 3 razy - wtedy Skadi zeskakuje.",
          "Skadi: Crush na tanku, Poisoned Spear (zdejmujcie), Whirlwind - melee wychodzą.",
        },
        lead = "Przydziel jedną-dwie osoby do zbierania harpunów i strzelania; tank trzyma fale addów.",
        hard = "Achievement 'Lodi Dodi We Loves the Skadi': zabij Skadiego na heroicu w ciągu 3 minut od rozpoczęcia gauntletu.",
        trivia = { "Nazwa achievementu nawiązuje do utworu hip-hop 'Lodi Dodi' (Snoop Dogg, 1993), coveru 'La Di Da Di' Slick Ricka." },
      },
    },
    {
      key = "ymiron",
      npc = { 26861 },
      en = {
        name = "King Ymiron",
        keys = {
          "Bane: while it is up, attacks against him hurt the attacker - stop attacking until it fades.",
          "Fetid Rot (disease) and Dark Slash (halves a player's health) - healers watch the tank.",
          "He visits ancestor boats and gains spirit powers (Bjorn, Haldor, Ranulf, Tor) - avoid Bjorn's Spirit Fount orb and Tor's Avenging Spirits.",
        },
        lead = "Call out Bane every time - it is the main way groups die here.",
        hard = "Achievement 'King's Bane': kill King Ymiron on heroic without anyone being hit by Bane.",
      },
      pl = {
        name = "King Ymiron",
        keys = {
          "Bane: gdy jest aktywne, ataki w bossa ranią atakującego - przestańcie bić, aż minie.",
          "Fetid Rot (choroba) i Dark Slash (zabiera połowę HP gracza) - healerzy pilnują tanka.",
          "Odwiedza łodzie przodków i zyskuje moce duchów (Bjorn, Haldor, Ranulf, Tor) - unikajcie kuli Spirit Fount od Bjorna i Avenging Spirits od Tora.",
        },
        lead = "Ogłaszaj Bane za każdym razem - to główna przyczyna wipe'ów.",
        hard = "Achievement 'King's Bane': zabij Kinga Ymirona na heroicu tak, by nikt nie oberwał od Bane.",
      },
    },
  },
})
