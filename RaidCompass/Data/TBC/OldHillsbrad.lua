-- RaidCompass data: Old Hillsbrad Foothills (Escape from Durnholde)
local RC = RaidCompass

RC:RegisterInstance({
  key = "OHB",
  order = 312,
  cat = "tbc_d",
  level = "66-68",
  maps = {},
  zones = { "Old Hillsbrad Foothills" },
  en = {
    name = "Old Hillsbrad Foothills",
    info = "5-player Caverns of Time dungeon in Tanaris: help young Thrall escape from Durnholde Keep. Three bosses along an escort event.",
    tips = {
      "First visit: do the Caverns of Time attunement quest from Andormu, then take the Incendiary Bombs from Erozion at the start.",
      "Burn the five internment lodges with the bombs - this summons Lieutenant Drake. Then free Thrall in the keep and escort him.",
      "If Thrall dies, the escort resets to the last checkpoint - keep him healed and do not pull extra packs.",
      "Heroic needs the Key of Time (Revered with the Keepers of Time). Completing OHB unlocks The Black Morass quest.",
    },
    trivia = {
      "The instance replays Thrall's escape from Durnholde, where he was raised as a gladiator by Aedelas Blackmoore.",
      "Taretha Foxton, Thrall's childhood friend, helps him escape - in the original timeline Blackmoore had her killed.",
      "You can visit Southshore and Tarren Mill years before the Third War - a nod to the famous world PvP battles between the two towns.",
      "The Infinite Dragonflight tries to kill Thrall to change history; the Keepers of Time (bronze dragons) send you to stop them.",
    },
  },
  pl = {
    name = "Old Hillsbrad Foothills",
    info = "Loch 5-osobowy w Caverns of Time w Tanaris: pomóż młodemu Thrallowi uciec z Durnholde Keep. Trzech bossów w trakcie eskorty.",
    tips = {
      "Za pierwszym razem zrób quest attunementu Caverns of Time od Andormu, potem weź Incendiary Bombs od Erozion na starcie.",
      "Podpalcie bombami pięć baraków - to przywołuje Lieutenant Drake'a. Potem uwolnijcie Thralla w twierdzy i eskortujcie go.",
      "Jeśli Thrall zginie, eskorta wraca do ostatniego punktu - leczcie go i nie pullujcie dodatkowych grup.",
      "Heroic wymaga Key of Time (Revered u Keepers of Time). Ukończenie OHB odblokowuje quest do The Black Morass.",
    },
    trivia = {
      "Loch odtwarza ucieczkę Thralla z Durnholde, gdzie Aedelas Blackmoore wychowywał go na gladiatora.",
      "Taretha Foxton, przyjaciółka Thralla z dzieciństwa, pomaga mu uciec - w oryginalnej linii czasu Blackmoore kazał ją zabić.",
      "Możecie odwiedzić Southshore i Tarren Mill lata przed Trzecią Wojną - ukłon w stronę słynnych bitew world PvP między tymi miastami.",
      "Infinite Dragonflight próbuje zabić Thralla, by zmienić historię; Keepers of Time (brązowe smoki) wysyłają was, by ich powstrzymać.",
    },
  },
  bosses = {
    {
      key = "drake",
      npc = { 17848 },
      en = {
        name = "Lieutenant Drake",
        keys = {
          "Appears after all five lodges are burned. Whirlwind hits everyone near him - melee step out.",
          "Mortal Strike on the tank reduces healing; Fear can send players into nearby packs.",
        },
        lead = "Clear the area around the keep entrance before burning the last lodge.",
      },
      pl = {
        name = "Lieutenant Drake",
        keys = {
          "Pojawia się po spaleniu wszystkich pięciu baraków. Whirlwind bije wszystkich wokół - melee wychodzi.",
          "Mortal Strike na tanku obniża leczenie; Fear może wrzucić graczy w pobliskie grupy.",
        },
        lead = "Wyczyśćcie teren przy wejściu do twierdzy przed spaleniem ostatniego baraku.",
      },
    },
    {
      key = "skarloc",
      npc = { 17862 },
      en = {
        name = "Captain Skarloc",
        keys = {
          "He rides in with two adds on the road after Thrall gets his armour - kill or crowd-control the adds first.",
          "Interrupt his Holy Light. Consecration on the ground - move out; Hammer of Justice stuns.",
        },
        lead = "Thrall tanks too - let him help, but keep him alive. Interrupt rotation on Holy Light.",
      },
      pl = {
        name = "Captain Skarloc",
        keys = {
          "Przyjeżdża z dwoma pomocnikami na drodze, gdy Thrall założy zbroję - najpierw zabijcie albo dajcie CC pomocnikom.",
          "Przerywajcie jego Holy Light. Consecration na ziemi - wychodźcie; Hammer of Justice ogłusza.",
        },
        lead = "Thrall też walczy - niech pomaga, ale pilnujcie jego HP. Ustalcie kolejkę przerwań na Holy Light.",
      },
    },
    {
      key = "epoch",
      npc = { 18096 },
      en = {
        name = "Epoch Hunter",
        keys = {
          "In Tarren Mill three waves of Infinite dragonkin attack first, then the Epoch Hunter lands.",
          "Sand Breath hits in front - tank faces him away. Wing Buffet knocks back.",
          "Magic Disruption Aura removes buffs - rebuff after the fight, not during.",
        },
        lead = "Protect Thrall and Taretha during the waves. Burn the dragon once he lands.",
        trivia = { "After the fight the Epoch Hunter's line hints that the Infinite Dragonflight will try again - at the Dark Portal in The Black Morass." },
      },
      pl = {
        name = "Epoch Hunter",
        keys = {
          "W Tarren Mill najpierw atakują trzy fale smoczych sług Infinite, potem ląduje Epoch Hunter.",
          "Sand Breath bije do przodu - tank odwraca go od grupy. Wing Buffet odrzuca.",
          "Magic Disruption Aura zdejmuje buffy - odnawiajcie je po walce, nie w trakcie.",
        },
        lead = "Chrońcie Thralla i Tarethę podczas fal. Gdy smok wyląduje, bijcie go ile się da.",
        trivia = { "Po walce Epoch Hunter sugeruje, że Infinite Dragonflight spróbuje znowu - przy Dark Portal w The Black Morass." },
      },
    },
  },
})
