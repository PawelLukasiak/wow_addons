-- RaidCompass data: Scarlet Monastery - Cathedral
local RC = RaidCompass

RC:RegisterInstance({
  key = "SMCATH",
  order = 122,
  cat = "classic_d",
  level = "35-45",
  maps = {},
  zones = { "Scarlet Monastery" },
  en = {
    name = "Scarlet Monastery: Cathedral",
    info = "Last and hardest wing of the Scarlet Monastery (Tirisfal Glades). All four wings report the zone 'Scarlet Monastery', so pick the wing manually if detection shows the wrong one. Bosses: Scarlet Commander Mograine, High Inquisitor Whitemane and High Inquisitor Fairbanks.",
    tips = {
      "The door needs the Scarlet Key from the Library (or a rogue to pick it).",
      "Quests: In the Name of the Light (Alliance, Raleigh the Devout, Southshore - Mograine and Whitemane), Into the Scarlet Monastery (Horde, Varimathras, Undercity).",
      "The courtyard and Cathedral hall are full of Scarlet Champions, Abbots and Chaplains that heal - interrupt healers and clear every pack in the hall before Mograine.",
      "Pulling Mograine from his platform also aggroes the remaining monks in the hall - clear it fully.",
    },
    trivia = {
      "Scarlet Commander Renault Mograine betrayed and helped murder his own father, Alexandros Mograine, the legendary Ashbringer.",
      "High Inquisitor Sally Whitemane is one of the Crusade's highest leaders; her resurrection of Mograine in the fight is a famous early 'raise the dead' moment.",
      "Players carrying the Corrupted Ashbringer (from Naxxramas) into the Cathedral trigger a special scene in which the ghost of Alexandros confronts his son.",
    },
  },
  pl = {
    name = "Scarlet Monastery: Cathedral",
    info = "Ostatnie i najtrudniejsze skrzydło Scarlet Monastery (Tirisfal Glades). Wszystkie cztery skrzydła mają strefę 'Scarlet Monastery', więc jeśli wykrywanie pokaże złe skrzydło, wybierz je ręcznie. Bossowie: Scarlet Commander Mograine, High Inquisitor Whitemane i High Inquisitor Fairbanks.",
    tips = {
      "Drzwi wymagają Scarlet Key z Library (albo rogue z wytrychem).",
      "Questy: In the Name of the Light (Przymierze, Raleigh the Devout, Southshore - Mograine i Whitemane), Into the Scarlet Monastery (Horda, Varimathras, Undercity).",
      "Dziedziniec i sala katedry są pełne Championów, Abbotów i Chaplainów, którzy leczą - przerywajcie healerów i wyczyśćcie wszystkie grupy w sali przed Mograine'em.",
      "Pull Mograine'a z jego podestu ściąga też pozostałych mnichów w sali - wyczyśćcie ją całą.",
    },
    trivia = {
      "Scarlet Commander Renault Mograine zdradził i pomógł zamordować własnego ojca, Alexandrosa Mograine'a, legendarnego Ashbringera.",
      "High Inquisitor Sally Whitemane to jedna z najwyższych przywódczyń Krucjaty; wskrzeszenie Mograine'a w trakcie walki to słynny moment klasyka.",
      "Gracz niosący Corrupted Ashbringer (z Naxxramas) do katedry wywołuje specjalną scenę, w której duch Alexandrosa staje przed synem.",
    },
  },
  bosses = {
    {
      key = "mograine",
      npc = { 3976 },
      en = {
        name = "Scarlet Commander Mograine",
        keys = {
          "Paladin: Divine Shield, Hammer of Justice (stun) and Crusader Strike on the tank.",
          "When he dies Whitemane runs in from the back door - be ready for the second fight right away.",
        },
        lead = "Pull with full mana: Mograine and Whitemane are effectively one long fight. The healer should not be the first target Whitemane sees.",
      },
      pl = {
        name = "Scarlet Commander Mograine",
        keys = {
          "Paladyn: Divine Shield, Hammer of Justice (ogłuszenie) i Crusader Strike na tanka.",
          "Po jego śmierci zza tylnych drzwi wbiega Whitemane - od razu bądźcie gotowi na drugą walkę.",
        },
        lead = "Pullujcie z pełną maną: Mograine i Whitemane to w praktyce jedna długa walka. Healer nie powinien być pierwszym celem Whitemane.",
      },
    },
    {
      key = "whitemane",
      npc = { 3977 },
      en = {
        name = "High Inquisitor Whitemane",
        keys = {
          "At 50% she puts the whole group to sleep (Deep Sleep) and resurrects Mograine.",
          "Then fight both: kill Whitemane first (she heals), tank Mograine away; interrupt her Heal.",
          "Holy Smite and Power Word: Shield - dispel the shield if you can.",
        },
        lead = "Assign interrupts on Whitemane's heals. After the resurrection the off-tank or best CC holds Mograine while the group burns Whitemane.",
        trivia = { "Her line 'Arise, my champion!' when raising Mograine is one of the best known boss quotes of classic WoW." },
      },
      pl = {
        name = "High Inquisitor Whitemane",
        keys = {
          "Przy 50% usypia całą grupę (Deep Sleep) i wskrzesza Mograine'a.",
          "Potem walka z obojgiem: najpierw Whitemane (leczy), Mograine odciągnięty; przerywajcie jej Heal.",
          "Holy Smite i Power Word: Shield - zdejmujcie tarczę, jeśli możecie.",
        },
        lead = "Przydziel przerwania na leczenie Whitemane. Po wskrzeszeniu offtank lub najlepsze CC trzyma Mograine'a, a grupa pali Whitemane.",
        trivia = { "Jej okrzyk 'Arise, my champion!' przy wskrzeszaniu Mograine'a to jeden z najbardziej znanych cytatów bossów klasyka." },
      },
    },
    {
      key = "fairbanks",
      npc = { 4542 },
      en = {
        name = "High Inquisitor Fairbanks",
        keys = {
          "Optional boss in a side room at the back of the Cathedral - heals, shields and casts Fear and Sleep.",
          "Low health pool: interrupt heals and burn him fast.",
        },
        lead = "Easy if interrupted. Players carrying the Corrupted Ashbringer can talk to him for Ashbringer lore.",
      },
      pl = {
        name = "High Inquisitor Fairbanks",
        keys = {
          "Opcjonalny boss w bocznej komnacie na tyłach katedry - leczy, rzuca tarcze, Fear i Sleep.",
          "Mało HP: przerywajcie leczenie i szybko go spalcie.",
        },
        lead = "Łatwy przy przerwaniach. Gracz z Corrupted Ashbringer może z nim porozmawiać i poznać historię Ashbringera.",
      },
    },
  },
})
