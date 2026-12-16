-- RaidCompass data: The Deadmines
local RC = RaidCompass

RC:RegisterInstance({
  key = "DM",
  order = 104,
  cat = "classic_d",
  level = "17-26",
  maps = {},
  zones = { "The Deadmines" },
  en = {
    name = "The Deadmines",
    info = "5-player dungeon under Moonbrook in Westfall. Mines and a hidden cove with the Defias juggernaut ship. Final boss: Edwin VanCleef, leader of the Defias Brotherhood.",
    tips = {
      "Alliance: take the Defias Brotherhood chain (Gryan Stoutmantle, Sentinel Hill) - VanCleef's head finishes it. Also Red Silk Bandanas, Oh Brother... and Underground Assault.",
      "Bring a rogue or keep Defias Cannon in mind: the big iron door before the cove is blown open with the cannon by Gilnid's area.",
      "Goblin engineers and Defias casters come in groups - mark a kill order and use CC (Sap, Polymorph).",
      "In the cove, pirates on the ship are dense - pull slowly, one group at a time; Mr. Smite and Greenskin are on board.",
    },
    trivia = {
      "The Defias were the Stonemasons' Guild that rebuilt Stormwind after the Second War; when the House of Nobles refused to pay them, Edwin VanCleef led them into revolt.",
      "The unsent letter found on VanCleef starts the Alliance chain that eventually reveals Lady Katrana Prestor as the black dragon Onyxia.",
      "The Defias were building a juggernaut warship in the Deadmines' hidden cove to attack Stormwind.",
      "Cookie, the murloc cook on the ship, became a fan favourite and returned in later expansions.",
    },
  },
  pl = {
    name = "The Deadmines",
    info = "Loch dla 5 osób pod Moonbrook w Westfall. Kopalnie i ukryta zatoka ze statkiem Defias. Ostatni boss: Edwin VanCleef, przywódca Bractwa Defias.",
    tips = {
      "Przymierze: weź łańcuch The Defias Brotherhood (Gryan Stoutmantle, Sentinel Hill) - głowa VanCleefa go kończy. Do tego Red Silk Bandanas, Oh Brother... i Underground Assault.",
      "Wielkie żelazne drzwi przed zatoką otwiera się wystrzałem z Defias Cannon za salą Gilnida.",
      "Goblińscy inżynierowie i casterzy Defias chodzą grupami - oznacz kolejność zabijania i używaj CC (Sap, Polymorph).",
      "W zatoce piraci na statku stoją gęsto - pullujcie powoli, jedną grupę naraz; na pokładzie są Mr. Smite i Greenskin.",
    },
    trivia = {
      "Defias to Gildia Kamieniarzy, która odbudowała Stormwind po Drugiej Wojnie; gdy Izba Szlachty odmówiła zapłaty, Edwin VanCleef poprowadził ich do buntu.",
      "Niewysłany list znaleziony przy VanCleefie zaczyna łańcuch Przymierza, który w końcu demaskuje Lady Katranę Prestor jako czarną smoczycę Onyksję.",
      "Defias budowali w ukrytej zatoce okręt wojenny, by zaatakować Stormwind.",
      "Cookie, murlok kucharz ze statku, stał się ulubieńcem graczy i wracał w kolejnych dodatkach.",
    },
  },
  bosses = {
    {
      key = "rhahkzor",
      npc = { 644 },
      en = {
        name = "Rhahk'Zor",
        keys = {
          "Ogre foreman behind the first door - hits hard but has no tricks.",
          "Tank faces him away, healer watches the tank's health.",
        },
        lead = "Clear the Defias miners in the room first; don't pull him with the trash.",
      },
      pl = {
        name = "Rhahk'Zor",
        keys = {
          "Ogr brygadzista za pierwszymi drzwiami - mocno bije, ale nie ma sztuczek.",
          "Tank odwraca go od grupy, healer pilnuje HP tanka.",
        },
        lead = "Najpierw wyczyść górników Defias w sali; nie pulluj go razem z trashem.",
      },
    },
    {
      key = "johnson",
      npc = { 3586 },
      en = {
        name = "Miner Johnson",
        keys = {
          "Rare spawn in the mine tunnels - Rend bleeds the tank.",
          "Easy kill if he is up.",
        },
        lead = "Rare elite, not always present. Kill him if you see him.",
      },
      pl = {
        name = "Miner Johnson",
        keys = {
          "Rzadki spawn w tunelach kopalni - Rend wywołuje krwawienie u tanka.",
          "Łatwy, jeśli jest.",
        },
        lead = "Rzadki elitarny mob, nie zawsze się pojawia. Jeśli jest, zabijcie.",
      },
    },
    {
      key = "sneed",
      npc = { 642, 643 },
      kill = { 643 },
      en = {
        name = "Sneed's Shredder",
        keys = {
          "Kill the Shredder first - then Sneed jumps out of it and fights on foot.",
          "Sneed's Disarm takes the tank's weapon - keep the healer on the tank.",
        },
        lead = "Clear the lumber mill area before engaging. The fight ends when Sneed himself dies.",
      },
      pl = {
        name = "Sneed's Shredder",
        keys = {
          "Najpierw zabijcie Shreddera - wtedy Sneed z niego wyskakuje i walczy pieszo.",
          "Disarm Sneeda zabiera broń tankowi - healer na tanku.",
        },
        lead = "Wyczyść tartak przed walką. Walka kończy się dopiero ze śmiercią samego Sneeda.",
      },
    },
    {
      key = "gilnid",
      npc = { 1763 },
      en = {
        name = "Gilnid",
        keys = {
          "Goblin smelter in the foundry, surrounded by goblin engineers - clear them first.",
          "Molten Metal hits the tank; after him use the Defias Cannon to blow open the door.",
        },
        lead = "Pull carefully on the walkways - patrols join easily. The cannon is outside his room, on the way to the cove.",
      },
      pl = {
        name = "Gilnid",
        keys = {
          "Gobliński hutnik w odlewni, otoczony inżynierami - najpierw ich.",
          "Molten Metal trafia tanka; po nim użyjcie Defias Cannon, by wysadzić drzwi.",
        },
        lead = "Na pomostach pullujcie ostrożnie - patrole łatwo dołączają. Działo jest za jego salą, w drodze do zatoki.",
      },
    },
    {
      key = "smite",
      npc = { 646 },
      en = {
        name = "Mr. Smite",
        keys = {
          "At 66% and 33% he stuns everyone (Smite Stomp) and runs to his chest to swap weapons.",
          "With two axes he attacks faster, with the hammer he hits harder - healer, be ready.",
          "Fight him on the ship deck away from the pirate packs.",
        },
        lead = "Clear pirates on the deck first. When he runs to the chest, let the tank pick him up again before DPS resumes.",
      },
      pl = {
        name = "Mr. Smite",
        keys = {
          "Przy 66% i 33% ogłusza wszystkich (Smite Stomp) i biegnie do skrzyni zmienić broń.",
          "Z dwoma toporami bije szybciej, z młotem mocniej - healer, bądź gotowy.",
          "Walczcie na pokładzie z dala od grup piratów.",
        },
        lead = "Najpierw wyczyśćcie piratów na pokładzie. Gdy biegnie do skrzyni, niech tank znów go przejmie, zanim DPS wróci.",
      },
    },
    {
      key = "greenskin",
      npc = { 647 },
      en = {
        name = "Captain Greenskin",
        keys = {
          "Goblin captain with two Defias guards - Cleave and Poisoned Harpoon.",
          "Kill or CC the guards, cure poison on the tank.",
        },
        lead = "He stands on the upper deck with adds. Sap/polymorph one guard if the group is weak.",
      },
      pl = {
        name = "Captain Greenskin",
        keys = {
          "Gobliński kapitan z dwoma strażnikami Defias - Cleave i Poisoned Harpoon.",
          "Zabijcie lub kontrolujcie strażników, zdejmujcie truciznę z tanka.",
        },
        lead = "Stoi na górnym pokładzie z dodatkami. Przy słabej grupie Sap/Polymorph na jednego strażnika.",
      },
    },
    {
      key = "vancleef",
      npc = { 639 },
      en = {
        name = "Edwin VanCleef",
        keys = {
          "On the top deck of the ship with guards. He summons Defias Blackguards as his health drops - pick them up fast.",
          "Thrash gives him extra attacks - the tank needs steady healing.",
          "Loot his head for the Defias quest and the unsent letter (Alliance chain).",
        },
        lead = "Clear the deck and stairs first. Assign who takes the Blackguards (off-tank or CC). This is the end of the dungeon apart from Cookie.",
        trivia = { "VanCleef's young daughter Vanessa witnessed his death; she later returns to avenge him in the Cataclysm version of the Deadmines." },
      },
      pl = {
        name = "Edwin VanCleef",
        keys = {
          "Na górnym pokładzie ze strażnikami. Gdy traci HP, przyzywa Defias Blackguardy - szybko je zbierajcie.",
          "Thrash daje mu dodatkowe ataki - tank potrzebuje stałego leczenia.",
          "Zabierzcie jego głowę do questa Defias i niewysłany list (łańcuch Przymierza).",
        },
        lead = "Najpierw wyczyść pokład i schody. Przydziel, kto bierze Blackguardy (offtank lub CC). To koniec lochu, nie licząc Cookie.",
        trivia = { "Śmierć VanCleefa widziała jego mała córka Vanessa; w wersji Deadmines z Cataclysm wraca, by go pomścić." },
      },
    },
    {
      key = "cookie",
      npc = { 645 },
      en = {
        name = "Cookie",
        keys = {
          "Murloc cook in the ship's galley - Cookie's Cooking heals him, interrupt if possible.",
          "Easy optional kill.",
        },
        lead = "Optional boss below deck. Quick kill for a bit of extra loot.",
      },
      pl = {
        name = "Cookie",
        keys = {
          "Murlok kucharz w kambuzie statku - Cookie's Cooking go leczy, przerywajcie, jeśli się da.",
          "Łatwy opcjonalny boss.",
        },
        lead = "Opcjonalny boss pod pokładem. Szybkie zabicie dla dodatkowego łupu.",
      },
    },
  },
})
