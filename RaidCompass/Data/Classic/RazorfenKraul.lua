-- RaidCompass data: Razorfen Kraul
local RC = RaidCompass

RC:RegisterInstance({
  key = "RFK",
  order = 118,
  cat = "classic_d",
  level = "30-40",
  maps = {},
  zones = { "Razorfen Kraul" },
  en = {
    name = "Razorfen Kraul",
    info = "5-player dungeon in the southern Barrens, a quillboar warren of giant thorny vines. Final boss Charlga Razorflank, the Crone of the Kraul.",
    tips = {
      "Quests: Willix the Importer (escort from the entrance), Blueleaf Tubers (Mebok Mizzyrix, Ratchet), The Crone of the Kraul / Mortality Wanes (Charlga and Treshala's pendant), Going, Going, Guano! (Horde).",
      "Quillboar geomancers and mystics heal and cast fire - interrupt and kill them first; boars and dogs come with the packs.",
      "Paths cross over each other on the vines - pull carefully to avoid aggroing the layer below.",
    },
    trivia = {
      "The giant thorns of the Razorfen grew from the blood of Agamaggan, the boar demigod killed fighting the Burning Legion in the War of the Ancients.",
      "The quillboar worship Agamaggan and treat the brambles as sacred ground.",
      "The Kraul is the ancestral home of the quillboar; its sister warren, Razorfen Downs, lies just to the south and was later taken over by the Scourge.",
    },
  },
  pl = {
    name = "Razorfen Kraul",
    info = "Loch dla 5 osób w południowym Barrens, nora quillboarów wśród olbrzymich cierniowych pnączy. Ostatni boss Charlga Razorflank, Crone of the Kraul.",
    tips = {
      "Questy: Willix the Importer (eskorta od wejścia), Blueleaf Tubers (Mebok Mizzyrix, Ratchet), The Crone of the Kraul / Mortality Wanes (Charlga i wisiorek Treshali), Going, Going, Guano! (Horda).",
      "Geomanci i mistycy quillboarów leczą i rzucają ogień - przerywajcie i zabijajcie ich pierwszych; z grupami chodzą dziki i psy.",
      "Ścieżki krzyżują się na pnączach - pullujcie ostrożnie, by nie ściągnąć poziomu poniżej.",
    },
    trivia = {
      "Olbrzymie ciernie Razorfen wyrosły z krwi Agamaggana, półboga-dzika poległego w walce z Płonącym Legionem podczas Wojny Starożytnych.",
      "Quillboary czczą Agamaggana i traktują ciernie jak święte miejsce.",
      "Kraul to pradawny dom quillboarów; siostrzana nora, Razorfen Downs, leży tuż na południe i została później zajęta przez Scourge.",
    },
  },
  bosses = {
    {
      key = "roogug",
      npc = { 6168 },
      en = {
        name = "Roogug",
        keys = {
          "Quillboar geomancer - casts Lightning Bolt and drops an Earthgrab Totem; kill the totem.",
          "Easy first boss.",
        },
        lead = "Clear the trash around him first so his pull is clean.",
      },
      pl = {
        name = "Roogug",
        keys = {
          "Geomanta quillboarów - Lightning Bolt i Earthgrab Totem; zniszczcie totem.",
          "Łatwy pierwszy boss.",
        },
        lead = "Najpierw wyczyść trash wokół niego, by pull był czysty.",
      },
    },
    {
      key = "aggem",
      npc = { 4424 },
      en = {
        name = "Aggem Thorncurse",
        keys = {
          "Summons a boar spirit and heals himself - interrupt heals, off-tank or burn the boar.",
          "Kill his guards first.",
        },
        lead = "Assign an interrupter. A quick fight if heals are stopped.",
      },
      pl = {
        name = "Aggem Thorncurse",
        keys = {
          "Przyzywa ducha dzika i się leczy - przerywajcie leczenie, offtank lub spalcie dzika.",
          "Najpierw strażnicy.",
        },
        lead = "Przydziel osobę do przerwań. Szybka walka, jeśli leczenie jest przerywane.",
      },
    },
    {
      key = "jargba",
      npc = { 4428 },
      en = {
        name = "Death Speaker Jargba",
        keys = {
          "Shadow caster - Shadow Bolt and Dominate Mind on a player; be ready to CC or stun the controlled player.",
          "Interrupt his casts.",
        },
        lead = "Keep the group close but not on top of each other; never let a mind-controlled healer run off.",
      },
      pl = {
        name = "Death Speaker Jargba",
        keys = {
          "Caster cienia - Shadow Bolt i Dominate Mind na gracza; bądźcie gotowi kontrolować przejętą osobę.",
          "Przerywajcie jego czary.",
        },
        lead = "Grupa blisko, ale nie jeden na drugim; nie pozwólcie, by przejęty healer odbiegł.",
      },
    },
    {
      key = "ramtusk",
      npc = { 4420 },
      en = {
        name = "Overlord Ramtusk",
        keys = {
          "Big quillboar warlord with guards - Battle Shout buffs his allies, Thunderclap slows melee.",
          "Kill or CC the guards first.",
        },
        lead = "Pull the guards away or CC them; then tank Ramtusk facing away from the group.",
      },
      pl = {
        name = "Overlord Ramtusk",
        keys = {
          "Duży wódz quillboarów ze strażą - Battle Shout wzmacnia sojuszników, Thunderclap spowalnia melee.",
          "Najpierw zabijcie lub kontrolujcie strażników.",
        },
        lead = "Odciągnij strażników lub daj im CC; potem tank odwraca Ramtuska od grupy.",
      },
    },
    {
      key = "agathelos",
      npc = { 4422 },
      en = {
        name = "Agathelos the Raging",
        keys = {
          "Huge boar - Left for Dead / Rampage and a frontal knockback; only the tank in front.",
          "Enrages at low health - save cooldowns.",
        },
        lead = "Clear the boar pens around him; fight with the tank's back to a wall.",
      },
      pl = {
        name = "Agathelos the Raging",
        keys = {
          "Ogromny dzik - Rampage i odrzut przed sobą; przed nim tylko tank.",
          "Wpada w szał przy niskim HP - zostawcie cooldowny.",
        },
        lead = "Wyczyść zagrody dzików wokół niego; tank walczy plecami do ściany.",
      },
    },
    {
      key = "blindhunter",
      npc = { 4425 },
      en = {
        name = "Blind Hunter",
        keys = {
          "Rare bat in a side cave - Shadow Bolt and fast attacks.",
          "Not always present.",
        },
        lead = "Optional rare with a good leather drop.",
      },
      pl = {
        name = "Blind Hunter",
        keys = {
          "Rzadki nietoperz w bocznej jaskini - Shadow Bolt i szybkie ataki.",
          "Nie zawsze jest.",
        },
        lead = "Opcjonalny rzadki boss z dobrym łupem.",
      },
    },
    {
      key = "charlga",
      npc = { 4421 },
      en = {
        name = "Charlga Razorflank",
        keys = {
          "Caster with Chain Bolt and Purity - interrupt, and kill her healers/guards first.",
          "Loot her medallion for The Crone of the Kraul / Mortality Wanes.",
        },
        lead = "Final boss. Clear her chamber, CC one guard, then burn her with interrupts ready.",
      },
      pl = {
        name = "Charlga Razorflank",
        keys = {
          "Casterka z Chain Bolt i Purity - przerywajcie, najpierw zabijcie jej healerów/strażników.",
          "Zabierzcie jej medalion do The Crone of the Kraul / Mortality Wanes.",
        },
        lead = "Ostatni boss. Wyczyść jej komnatę, CC na jednego strażnika, potem spalcie ją z gotowymi przerwaniami.",
      },
    },
    {
      key = "halmgar",
      npc = { 4842 },
      en = {
        name = "Earthcaller Halmgar",
        keys = {
          "Rare quillboar shaman - drops earth totems; destroy them.",
          "Not always present.",
        },
        lead = "Optional rare near the end. Kill him if he is up.",
      },
      pl = {
        name = "Earthcaller Halmgar",
        keys = {
          "Rzadki szaman quillboarów - stawia totemy ziemi; niszczcie je.",
          "Nie zawsze jest.",
        },
        lead = "Opcjonalny rzadki boss pod koniec. Jeśli jest, zabijcie.",
      },
    },
  },
})
