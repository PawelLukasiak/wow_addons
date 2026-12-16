-- RaidCompass data: Scarlet Monastery - Library
local RC = RaidCompass

RC:RegisterInstance({
  key = "SMLIB",
  order = 116,
  cat = "classic_d",
  level = "29-39",
  maps = {},
  zones = { "Scarlet Monastery" },
  en = {
    name = "Scarlet Monastery: Library",
    info = "Second wing of the Scarlet Monastery (Tirisfal Glades). All four wings report the zone 'Scarlet Monastery', so pick the wing manually if detection shows the wrong one. Bosses: Houndmaster Loksey and Arcanist Doan.",
    tips = {
      "Quests: Compendium of the Fallen (Horde, Sage Truthseeker, Thunder Bluff), Mythology of the Titans (Alliance, Librarian Mae Paledust, Ironforge), In the Name of the Light (Alliance, Southshore - Loksey and Doan are on the list).",
      "The Scarlet Key from the chest after Arcanist Doan opens the Armory and Cathedral doors (rogues can pick them instead).",
      "Long halls with Scarlet monks, sorcerers and Adepts that heal - interrupt the healers and pull back around corners.",
    },
    trivia = {
      "The Library holds the Crusade's records and forbidden texts - the books players collect here describe the Titans and the history of the Scarlet order.",
      "Arcanist Doan studies arcane magic in secret, something the zealous Crusade officially despises.",
      "The Library was the classic leveling spot for the Compendium of the Fallen book, a quest that rewards strong items for low-level characters.",
    },
  },
  pl = {
    name = "Scarlet Monastery: Library",
    info = "Drugie skrzydło Scarlet Monastery (Tirisfal Glades). Wszystkie cztery skrzydła mają strefę 'Scarlet Monastery', więc jeśli wykrywanie pokaże złe skrzydło, wybierz je ręcznie. Bossowie: Houndmaster Loksey i Arcanist Doan.",
    tips = {
      "Questy: Compendium of the Fallen (Horda, Sage Truthseeker, Thunder Bluff), Mythology of the Titans (Przymierze, Librarian Mae Paledust, Ironforge), In the Name of the Light (Przymierze, Southshore - Loksey i Doan są na liście).",
      "Scarlet Key ze skrzyni za Arcanistem Doanem otwiera drzwi do Armory i Cathedral (rogue może je też otworzyć wytrychem).",
      "Długie korytarze z mnichami, czarodziejami i Adeptami, którzy leczą - przerywajcie healerów i ściągajcie moby za rogi.",
    },
    trivia = {
      "W Bibliotece są archiwa Krucjaty i zakazane teksty - księgi, które zbierają gracze, opisują Tytanów i historię zakonu.",
      "Arcanist Doan w tajemnicy zgłębia magię arkanów, którą fanatyczna Krucjata oficjalnie potępia.",
      "Biblioteka była klasycznym miejscem levelowania dla księgi Compendium of the Fallen, questa z mocnymi nagrodami na niskim poziomie.",
    },
  },
  bosses = {
    {
      key = "loksey",
      npc = { 3974 },
      en = {
        name = "Houndmaster Loksey",
        keys = {
          "Comes with three Scarlet Tracking Hounds - tank all of them, AoE or kill the dogs first.",
          "Bloodlust on himself - purge it if you can.",
        },
        lead = "Pull him back into the cleared hallway so no monks join. Easy with a solid tank.",
      },
      pl = {
        name = "Houndmaster Loksey",
        keys = {
          "Przychodzi z trzema psami (Scarlet Tracking Hound) - tank bierze wszystkie, AoE albo najpierw psy.",
          "Rzuca na siebie Bloodlust - zdejmijcie, jeśli możecie.",
        },
        lead = "Ściągnij go do wyczyszczonego korytarza, żeby nie dołączyli mnisi. Łatwy przy pewnym tanku.",
      },
    },
    {
      key = "doan",
      npc = { 6487 },
      en = {
        name = "Arcanist Doan",
        keys = {
          "At about 50% he casts Arcane Bubble and then Detonation - EVERYONE run away from him before it goes off.",
          "Silence and Polymorph on players - dispel Polymorph from the healer.",
        },
        lead = "Warn the group before the pull: when the bubble appears, run out of range, then come back. Loot the Scarlet Key from the chest behind him.",
      },
      pl = {
        name = "Arcanist Doan",
        keys = {
          "Przy ok. 50% rzuca Arcane Bubble, a potem Detonation - WSZYSCY uciekają od niego przed wybuchem.",
          "Silence i Polymorph na graczy - zdejmujcie Polymorph z healera.",
        },
        lead = "Ostrzeż grupę przed pullem: gdy pojawi się bańka, uciekajcie poza zasięg, potem wracajcie. Weźcie Scarlet Key ze skrzyni za nim.",
      },
    },
  },
})
