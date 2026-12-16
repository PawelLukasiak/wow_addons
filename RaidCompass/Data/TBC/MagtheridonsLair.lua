-- RaidCompass data: Magtheridon's Lair
local RC = RaidCompass

RC:RegisterInstance({
  key = "MAG",
  order = 402,
  cat = "tbc_r",
  level = "70",
  maps = {},
  zones = { "Magtheridon's Lair" },
  en = {
    name = "Magtheridon's Lair",
    info = "25-player raid under Hellfire Citadel in Hellfire Peninsula. One boss: Magtheridon, the former Lord of Outland, chained by five Hellfire Channelers.",
    tips = {
      "At level 80 Magtheridon still casts Blast Nova - five players clicking the Manticron Cubes at once stops it; small groups can also just burn him fast.",
      "At 70 assign 5 cube clickers plus backups (Mind Exhaustion prevents the same player clicking twice in a row).",
      "Kill the five Hellfire Channelers within 2 minutes, before Magtheridon breaks free - their adds and fears are dangerous.",
      "Bring his head: Magtheridon's Head starts a quest for a strong ring.",
    },
    trivia = {
      "Magtheridon, a pit lord, ruled Outland after the second war until Illidan, Kael'thas and Lady Vashj defeated him.",
      "The fel orcs of Hellfire Citadel are created from Magtheridon's blood, harvested while he is chained.",
      "The Manticron Cubes were used by Illidan's forces to imprison Magtheridon; players use them to stop Blast Nova.",
      "Magtheridon's Lair is a single room - one of the shortest raids in the game.",
    },
  },
  pl = {
    name = "Magtheridon's Lair",
    info = "Raid na 25 osób pod Hellfire Citadel na Hellfire Peninsula. Jeden boss: Magtheridon, były Władca Outlandu, spętany przez pięciu Hellfire Channelerów.",
    tips = {
      "Na 80 Magtheridon nadal rzuca Blast Nova - pięć osób klikających Manticron Cube naraz to przerywa; małe grupy mogą też po prostu szybko go spalić.",
      "Na 70 przydziel 5 osób do kostek plus zmienników (Mind Exhaustion nie pozwala tej samej osobie kliknąć dwa razy z rzędu).",
      "Zabijcie pięciu Hellfire Channelerów w 2 minuty, zanim Magtheridon się uwolni - ich addy i feary są groźne.",
      "Zabierz głowę: Magtheridon's Head zaczyna quest na mocny pierścień.",
    },
    trivia = {
      "Magtheridon, pit lord, rządził Outlandem po drugiej wojnie, dopóki Illidan, Kael'thas i Lady Vashj go nie pokonali.",
      "Fel orki z Hellfire Citadel powstają z krwi Magtheridona, upuszczanej, gdy jest spętany.",
      "Siły Illidana używały Manticron Cube, by uwięzić Magtheridona; gracze używają ich, by przerwać Blast Nova.",
      "Magtheridon's Lair to jedna sala - jeden z najkrótszych raidów w grze.",
    },
  },
  bosses = {
    {
      key = "magtheridon",
      npc = { 17257, 17256 },
      kill = { 17257 },
      en = {
        name = "Magtheridon",
        keys = {
          "P1: kill the 5 Hellfire Channelers (one tank each); interrupt Shadow Bolt Volley, dispel Dark Mending, kill Burning Abyssals.",
          "P2: Magtheridon free after 2 minutes. Tank faces him away (Cleave). Cube clickers stand at their cubes.",
          "Blast Nova every ~60s: all 5 cube clickers click at the same moment on the call and hold until it is interrupted.",
          "P3 (30%): the ceiling collapses - rocks stun and hurt, spread and keep clicking cubes. Avoid fire on the floor (Conflagration).",
        },
        tank = "P1: one tank per channeler, pulled apart so their Dark Mending heals don't reach each other. P2: main tank holds Magtheridon in the centre facing away; Cleave hits hard.",
        heal = "P1: Shadow Bolt Volley and Burning Abyssals hurt the raid. P2: heavy tank damage, Blast Nova if a cube fails kills the raid - keep everyone high. Debris in P3.",
        dps = "P1: kill channelers in order, interrupt Shadow Bolt Volley; kill Burning Abyssals. P2: burn Magtheridon, stay out of Conflagration and debris.",
        lead = "Assign 5 cube clickers and 5 backups by cube, and one person to count down 'CLICK!' on Blast Nova. At 80 clickers are still recommended for small groups.",
        trivia = { "Magtheridon appears in Warcraft III: The Frozen Throne, where Illidan's forces storm his citadel and defeat him." },
      },
      pl = {
        name = "Magtheridon",
        keys = {
          "F1: zabijcie 5 Hellfire Channelerów (po tanku na każdego); przerywajcie Shadow Bolt Volley, zdejmujcie Dark Mending, zabijajcie Burning Abyssale.",
          "F2: Magtheridon wolny po 2 minutach. Tank odwraca go od raidu (Cleave). Osoby od kostek stoją przy nich.",
          "Blast Nova co ok. 60 s: wszystkie 5 osób klika kostki w tej samej chwili na komendę i trzyma do przerwania.",
          "F3 (30%): sufit się wali - kamienie ogłuszają i ranią, rozstawcie się i dalej klikajcie. Unikajcie ognia na ziemi (Conflagration).",
        },
        tank = "F1: jeden tank na channelera, rozciągnięci, by ich Dark Mending się nie sięgały. F2: main tank trzyma Magtheridona na środku przodem od raidu; Cleave mocno bije.",
        heal = "F1: Shadow Bolt Volley i Burning Abyssale ranią raid. F2: duże obrażenia na tanku, nieudana kostka i Blast Nova zabija raid - trzymajcie wszystkich wysoko. Gruz w F3.",
        dps = "F1: zabijajcie channelerów po kolei, przerywajcie Shadow Bolt Volley; zabijajcie Burning Abyssale. F2: palcie Magtheridona, unikajcie Conflagration i gruzu.",
        lead = "Przydziel 5 osób do kostek i 5 zmienników, plus jedną osobę odliczającą 'KLIK!' przy Blast Nova. Na 80 dla małych grup klikanie nadal jest zalecane.",
        trivia = { "Magtheridon pojawia się w Warcraft III: The Frozen Throne, gdzie siły Illidana szturmują jego cytadelę i go pokonują." },
      },
    },
  },
})
