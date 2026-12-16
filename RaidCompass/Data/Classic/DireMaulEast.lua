-- RaidCompass data: Dire Maul East
local RC = RaidCompass

RC:RegisterInstance({
  key = "DME",
  order = 166,
  cat = "classic_d",
  level = "55-60",
  maps = {},
  zones = { "Dire Maul" },
  en = {
    name = "Dire Maul: East",
    info = "5-player eastern wing (Warpwood Quarter) of Dire Maul, the ruined Highborne city of Eldre'Thalas in Feralas. All three wings share the zone 'Dire Maul', so pick the wing manually. Satyrs, treants and Alzzin the Wildshaper.",
    tips = {
      "Usually the first wing to run. Pusillin drops the Crescent Key, which opens doors in the West and North wings - make sure someone loots it.",
      "Enter through the back door near Lariss Pavilion for a shorter path, or the main entrance via the courtyard.",
      "Alzzin drops Felvine Shards, needed by alchemists and for some quests.",
      "Watch out for the Warpwood treant packs - they are slow, but hit hard and entangle.",
    },
    trivia = {
      "Dire Maul was added in patch 1.3 and was the first dungeon with three separate wings in one complex.",
      "Eldre'Thalas was a Highborne city that survived the Sundering; its remaining elves, the Shen'dralar, still hide in the west wing.",
      "The satyrs of the east wing are the corrupted remnants of night elves who served the demons.",
    },
  },
  pl = {
    name = "Dire Maul: East",
    info = "Loch 5-osobowy - wschodnie skrzydło (Warpwood Quarter) Dire Maul, zrujnowanego miasta Highborne Eldre'Thalas w Feralas. Wszystkie trzy skrzydła mają strefę 'Dire Maul', więc wybierz skrzydło ręcznie. Satyry, drzewce i Alzzin the Wildshaper.",
    tips = {
      "Zwykle pierwsze skrzydło. Z Pusillina wypada Crescent Key, który otwiera drzwi w skrzydłach West i North - niech ktoś go zabierze.",
      "Krótsza droga to tylne wejście przy Lariss Pavilion, alternatywnie główne przez dziedziniec.",
      "Z Alzzina wypadają Felvine Shards, potrzebne alchemikom i do kilku questów.",
      "Uważajcie na paczki drzewców Warpwood - są wolne, ale mocno biją i unieruchamiają.",
    },
    trivia = {
      "Dire Maul dodano w patchu 1.3; był to pierwszy loch z trzema osobnymi skrzydłami w jednym kompleksie.",
      "Eldre'Thalas to miasto Highborne, które przetrwało Sundering; ostatnie elfy, Shen'dralar, wciąż ukrywają się w zachodnim skrzydle.",
      "Satyry ze wschodniego skrzydła to zepsute resztki nocnych elfów, które służyły demonom.",
    },
  },
  bosses = {
    {
      key = "pusillin",
      npc = { 14354 },
      en = {
        name = "Pusillin",
        keys = {
          "Talk to the imp and he runs away - chase him through the wing (he stops several times), fight him at the end.",
          "He casts Fireball and Blast Wave and has imp helpers; kill him to get the Crescent Key.",
        },
        lead = "Do not chase him into uncleared packs - clear as you go. Make sure someone loots the Crescent Key.",
        trivia = { "Pusillin is famously smug and mocks players while they chase him." },
      },
      pl = {
        name = "Pusillin",
        keys = {
          "Porozmawiaj z impem, a ucieknie - gońcie go przez skrzydło (kilka razy staje), walka na końcu.",
          "Rzuca Fireball i Blast Wave, ma pomocników-impów; zabijcie go, żeby dostać Crescent Key.",
        },
        lead = "Nie gońcie go w niewyczyszczone paczki - czyśćcie po drodze. Niech ktoś zabierze Crescent Key.",
        trivia = { "Pusillin słynie z bezczelności i drwi z graczy, gdy go gonią." },
      },
    },
    {
      key = "zevrim",
      npc = { 11490 },
      en = {
        name = "Zevrim Thornhoof",
        keys = {
          "Satyr lord: Sacrifice pins a player on the altar and drains them - heal them and kill Zevrim fast.",
          "Intense Pain hits the tank; healers keep a steady flow.",
        },
        lead = "Clear the satyrs around his pit first. After he dies, Old Ironbark the treant can open the gate toward Alzzin.",
      },
      pl = {
        name = "Zevrim Thornhoof",
        keys = {
          "Władca satyrów: Sacrifice przykuwa gracza na ołtarzu i go wysysa - leczcie go i szybko zabijcie Zevrima.",
          "Intense Pain bije tanka; healerzy leczą równo.",
        },
        lead = "Najpierw wyczyść satyry wokół jego dołu. Po jego śmierci drzewiec Old Ironbark może otworzyć bramę w stronę Alzzina.",
      },
    },
    {
      key = "hydrospawn",
      npc = { 13280 },
      en = {
        name = "Hydrospawn",
        keys = {
          "Water elemental in the pool area. Massive Geyser throws players up, Riptide slows.",
          "Stay spread; tank holds him in place, ranged keep distance.",
        },
        lead = "Easy optional boss. Watch for fall damage after geysers.",
      },
      pl = {
        name = "Hydrospawn",
        keys = {
          "Żywiołak wody przy basenie. Massive Geyser podrzuca graczy, Riptide spowalnia.",
          "Stójcie rozproszeni; tank trzyma go w miejscu, rangedzi na dystans.",
        },
        lead = "Łatwy opcjonalny boss. Uważajcie na obrażenia od upadku po gejzerach.",
      },
    },
    {
      key = "lethtendris",
      npc = { 14327, 14349 },
      kill = { 14327 },
      en = {
        name = "Lethtendris",
        keys = {
          "Elf warlock with her imp Pimgib. Void Bolt hits hard - interrupt it.",
          "Kill or ignore the imp; burn Lethtendris.",
        },
        lead = "Optional, in the side room. Quick kill with interrupts.",
      },
      pl = {
        name = "Lethtendris",
        keys = {
          "Elfka-warlock z impem Pimgibem. Void Bolt boli - przerywajcie.",
          "Imp do zabicia albo do zignorowania; palcie Lethtendris.",
        },
        lead = "Opcjonalna, w bocznej sali. Szybka walka z przerwaniami.",
      },
    },
    {
      key = "alzzin",
      npc = { 11492 },
      en = {
        name = "Alzzin the Wildshaper",
        keys = {
          "Shapeshifts between satyr and animal/tree forms during the fight; Wither and Enervate drain the group.",
          "Tank picks him up after each form change; cure what you can and burn him.",
        },
        lead = "Final boss of the east wing. Clear the rooms before him; after the kill, collect Felvine Shards if anyone needs them.",
      },
      pl = {
        name = "Alzzin the Wildshaper",
        keys = {
          "W trakcie walki zmienia formy (satyr, zwierzę/drzewo); Wither i Enervate wysysają grupę.",
          "Tank przejmuje go po każdej zmianie formy; zdejmujcie, co się da, i palcie go.",
        },
        lead = "Ostatni boss wschodniego skrzydła. Wyczyść sale przed nim; po zabiciu zbierzcie Felvine Shards, jeśli ktoś potrzebuje.",
      },
    },
  },
})
