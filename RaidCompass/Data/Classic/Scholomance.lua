-- RaidCompass data: Scholomance
local RC = RaidCompass

RC:RegisterInstance({
  key = "SCHOLO",
  order = 176,
  cat = "classic_d",
  level = "58-60",
  maps = {},
  zones = { "Scholomance" },
  en = {
    name = "Scholomance",
    info = "5-player school of necromancy in the crypts of Caer Darrow (Western Plaguelands). Many mini-bosses in the lower rooms must die before Darkmaster Gandling appears.",
    tips = {
      "In vanilla the door needed the Skeleton Key (quest 'The Key to Scholomance' from Chillwind Camp or the Bulwark); in Wrath it is no longer required.",
      "To summon Kirtonos the Herald, bring the Blood of Innocents (from the Barov quest chain) and place it in the brazier on the porch.",
      "Gandling appears only after all six room bosses on the lower floor die: Malicia, Krastinov, Polkelt, Ravenian, Alexei Barov and Illucia Barov.",
      "Popular quests: 'Barov Family Fortune', 'Plagued Hatchlings' (Viewing Room), 'Doctor Theolen Krastinov, the Butcher' (Eva Sarkhoff in Caer Darrow).",
    },
    trivia = {
      "Caer Darrow was the estate of the noble Barov family, who sold it to the Cult of the Damned in exchange for undeath and power.",
      "Kel'Thuzad recruited and trained necromancers in Scholomance before founding the Scourge's Cult of the Damned.",
      "Darkmaster Gandling is the headmaster of the school and the first necromancer Kel'Thuzad trusted with it.",
      "The surviving Barov heirs, Weldon and Alexi, each hire players to kill the other in 'Barov Family Fortune'.",
    },
  },
  pl = {
    name = "Scholomance",
    info = "Loch 5-osobowy - szkoła nekromancji w kryptach Caer Darrow (Western Plaguelands). Wielu mini-bossów w dolnych salach musi zginąć, zanim pojawi się Darkmaster Gandling.",
    tips = {
      "W klasyku do drzwi potrzebny był Skeleton Key (quest 'The Key to Scholomance' z Chillwind Camp lub Bulwark); w Wrath nie jest już wymagany.",
      "Żeby przywołać Kirtonosa the Herald, przynieście Blood of Innocents (z łańcucha Barovów) i połóżcie w palenisku na ganku.",
      "Gandling pojawia się dopiero po śmierci sześciu bossów z sal na dolnym piętrze: Malicia, Krastinov, Polkelt, Ravenian, Alexei Barov i Illucia Barov.",
      "Popularne questy: 'Barov Family Fortune', 'Plagued Hatchlings' (Viewing Room), 'Doctor Theolen Krastinov, the Butcher' (Eva Sarkhoff w Caer Darrow).",
    },
    trivia = {
      "Caer Darrow było posiadłością szlacheckiego rodu Barov, który sprzedał je Cult of the Damned w zamian za nieśmiertelność i władzę.",
      "Kel'Thuzad werbował i szkolił nekromantów w Scholomance, zanim założył Cult of the Damned dla Plagi.",
      "Darkmaster Gandling to dyrektor szkoły - pierwszy nekromanta, któremu Kel'Thuzad ją powierzył.",
      "Ocaleli dziedzice Barovów, Weldon i Alexi, w 'Barov Family Fortune' wynajmują graczy do zabicia tego drugiego.",
    },
  },
  bosses = {
    {
      key = "kirtonos",
      npc = { 10506 },
      en = {
        name = "Kirtonos the Herald",
        keys = {
          "Summoned with the Blood of Innocents at the porch brazier. He switches between bat and humanoid form.",
          "Disarm and Swoop on the tank, Dominate Mind on a player - CC the controlled one, kill his adds.",
        },
        lead = "Optional, needs the Blood of Innocents. Clear the porch area first.",
      },
      pl = {
        name = "Kirtonos the Herald",
        keys = {
          "Przywoływany Blood of Innocents w palenisku na ganku. Zmienia formy: nietoperz i humanoid.",
          "Disarm i Swoop na tanka, Dominate Mind na gracza - CC kontrolowanego, zabijajcie jego addy.",
        },
        lead = "Opcjonalny, wymaga Blood of Innocents. Najpierw wyczyść okolicę ganku.",
      },
    },
    {
      key = "jandice",
      npc = { 10503 },
      en = {
        name = "Jandice Barov",
        keys = {
          "She splits into many Illusions of Jandice - AoE them down or find the real one (she has the debuff/does damage).",
          "Curse of Blood - decurse the tank.",
        },
        lead = "AoE classes make this easy. Keep healers away from the illusions.",
      },
      pl = {
        name = "Jandice Barov",
        keys = {
          "Dzieli się na wiele Illusions of Jandice - zbijcie je AoE albo znajdźcie prawdziwą.",
          "Curse of Blood - zdejmujcie klątwę z tanka.",
        },
        lead = "Klasy z AoE bardzo to ułatwiają. Healerzy z dala od iluzji.",
      },
    },
    {
      key = "rattlegore",
      npc = { 11622 },
      en = {
        name = "Rattlegore",
        keys = {
          "Bone golem in the lower room. Knock Away and War Stomp - tank with back to a wall.",
          "Clear the skeleton trash in the room first; he is a simple tank-and-spank.",
        },
        lead = "There are many skeletons in his room - clear slowly, then pull the boss.",
      },
      pl = {
        name = "Rattlegore",
        keys = {
          "Kościany golem w dolnej sali. Knock Away i War Stomp - tank plecami do ściany.",
          "Najpierw wyczyśćcie szkielety w sali; sam boss to prosta walka.",
        },
        lead = "Szkieletów jest dużo - czyść powoli, a potem bierz bossa.",
      },
    },
    {
      key = "vectus",
      npc = { 10432, 10433 },
      kill = { 10432, 10433 },
      killAll = true,
      en = {
        name = "Vectus and Marduk Blackpool",
        keys = {
          "Viewing Room: Vectus (fire caster, Blast Wave) and Marduk Blackpool (death knight, Defiling Aura) with students.",
          "Clear the students and whelps first, then pull the two. Kill Vectus first.",
        },
        lead = "Players on 'Plagued Hatchlings' kill the whelps in the same room. Pull from the doorway.",
      },
      pl = {
        name = "Vectus and Marduk Blackpool",
        keys = {
          "Viewing Room: Vectus (caster ognia, Blast Wave) i Marduk Blackpool (rycerz śmierci, Defiling Aura) z uczniami.",
          "Najpierw uczniowie i smoczęta, potem tych dwóch. Najpierw Vectus.",
        },
        lead = "Gracze z 'Plagued Hatchlings' zabijają smoczęta w tej samej sali. Pullujcie od drzwi.",
      },
    },
    {
      key = "ras",
      npc = { 10508 },
      en = {
        name = "Ras Frostwhisper",
        keys = {
          "Lich: Frostbolt, Chill Nova, Freeze and Knock Away. Frost damage on the group.",
          "Tank faces him away, ranged spread; interrupt Frostbolt.",
        },
        lead = "Needed for the quest that turns Ras back into a human for a moment ('The Human, Ras Frostwhisper'). Frost resist helps.",
      },
      pl = {
        name = "Ras Frostwhisper",
        keys = {
          "Lisz: Frostbolt, Chill Nova, Freeze i Knock Away. Obrażenia od mrozu na grupę.",
          "Tank odwraca go od grupy, rangedzi rozproszeni; przerywajcie Frostbolt.",
        },
        lead = "Potrzebny do questa, który na chwilę przywraca mu ludzką postać ('The Human, Ras Frostwhisper'). Odporność na mróz pomaga.",
      },
    },
    {
      key = "malicia",
      npc = { 10505 },
      en = {
        name = "Instructor Malicia",
        keys = {
          "Room boss with many students around. Interrupt her heals, dispel Corruption.",
          "Clear the room fully before pulling her.",
        },
        lead = "One of the six room bosses needed for Gandling.",
      },
      pl = {
        name = "Instructor Malicia",
        keys = {
          "Boss sali z wieloma uczniami. Przerywajcie jej leczenie, zdejmujcie Corruption.",
          "Przed pullem wyczyśćcie całą salę.",
        },
        lead = "Jeden z sześciu bossów sal potrzebnych do Gandlinga.",
      },
    },
    {
      key = "krastinov",
      npc = { 11261 },
      en = {
        name = "Doctor Theolen Krastinov",
        keys = {
          "'The Butcher': Rend and Backhand, Frenzy at low health - hunters Tranquilizing Shot.",
          "Heavy melee damage on the tank; healers stay focused.",
        },
        lead = "Room boss needed for Gandling; also a quest target for Eva Sarkhoff.",
      },
      pl = {
        name = "Doctor Theolen Krastinov",
        keys = {
          "'The Butcher': Rend i Backhand, przy niskim HP Frenzy - łowcy Tranquilizing Shot.",
          "Mocne obrażenia melee na tanka; healerzy skupieni.",
        },
        lead = "Boss sali potrzebny do Gandlinga; także cel questa od Evy Sarkhoff.",
      },
    },
    {
      key = "polkelt",
      npc = { 10901 },
      en = {
        name = "Lorekeeper Polkelt",
        keys = {
          "Abomination-like: Volatile Infection and Noxious Catalyst - cure diseases.",
          "Simple tank-and-spank after the room is clear.",
        },
        lead = "Room boss needed for Gandling. A priest or paladin to cure diseases helps a lot.",
      },
      pl = {
        name = "Lorekeeper Polkelt",
        keys = {
          "Coś jak abominacja: Volatile Infection i Noxious Catalyst - leczcie choroby.",
          "Prosta walka po wyczyszczeniu sali.",
        },
        lead = "Boss sali potrzebny do Gandlinga. Kapłan albo paladyn do leczenia chorób bardzo pomaga.",
      },
    },
    {
      key = "ravenian",
      npc = { 10507 },
      en = {
        name = "The Ravenian",
        keys = {
          "Big melee beast: Trample, Cleave and Knock Away - only the tank in front.",
          "Sunder Armor stacks on the tank; healers watch closely.",
        },
        lead = "Room boss needed for Gandling. Clear the room first.",
      },
      pl = {
        name = "The Ravenian",
        keys = {
          "Wielka bestia melee: Trample, Cleave i Knock Away - z przodu tylko tank.",
          "Sunder Armor kumuluje się na tanku; healerzy uważnie.",
        },
        lead = "Boss sali potrzebny do Gandlinga. Najpierw wyczyść salę.",
      },
    },
    {
      key = "alexei",
      npc = { 10504 },
      en = {
        name = "Lord Alexei Barov",
        keys = {
          "Undead noble: Unholy Aura damages everyone nearby, Immolate and Veil of Shadow (dispel).",
          "Ranged stay back, melee get heals.",
        },
        lead = "Room boss needed for Gandling. Quest target in 'Barov Family Fortune'.",
      },
      pl = {
        name = "Lord Alexei Barov",
        keys = {
          "Nieumarły szlachcic: Unholy Aura rani wszystkich w pobliżu, Immolate i Veil of Shadow (do zdjęcia).",
          "Rangedzi z tyłu, melee dostaje leczenie.",
        },
        lead = "Boss sali potrzebny do Gandlinga. Cel questa w 'Barov Family Fortune'.",
      },
    },
    {
      key = "illucia",
      npc = { 10502 },
      en = {
        name = "Lady Illucia Barov",
        keys = {
          "Caster: Curse of Agony, Shadow Shock, Silence and Fear. Decurse and interrupt.",
          "Fear Ward or Tremor Totem helps.",
        },
        lead = "Room boss needed for Gandling. Last of the Barovs in the school.",
      },
      pl = {
        name = "Lady Illucia Barov",
        keys = {
          "Casterka: Curse of Agony, Shadow Shock, Silence i Fear. Zdejmujcie klątwy, przerywajcie.",
          "Pomaga Fear Ward lub Tremor Totem.",
        },
        lead = "Boss sali potrzebny do Gandlinga. Ostatnia z Barovów w szkole.",
      },
    },
    {
      key = "gandling",
      npc = { 1853 },
      en = {
        name = "Darkmaster Gandling",
        keys = {
          "Appears in the Great Ossuary after all six room bosses die.",
          "Shadow Portal teleports a random player into one of the side rooms, which locks and fills with Risen Guardians - that player must fight out or be rescued.",
          "Arcane Missiles and Shadow Shield; Curse of the Darkmaster - decurse.",
        },
        lead = "Fight him in the middle of the ossuary. When someone is ported, the group decides: kill Gandling fast or go help. Healers ported away are the main risk.",
        trivia = { "Gandling drops the class tier 0 helms, so he was one of the most farmed bosses in vanilla." },
      },
      pl = {
        name = "Darkmaster Gandling",
        keys = {
          "Pojawia się w Great Ossuary po śmierci sześciu bossów z sal.",
          "Shadow Portal teleportuje losowego gracza do jednej z bocznych sal, która się zamyka i wypełnia Risen Guardians - musi się wybić albo trzeba mu pomóc.",
          "Arcane Missiles i Shadow Shield; Curse of the Darkmaster - zdejmujcie klątwy.",
        },
        lead = "Walczcie na środku ossuarium. Gdy kogoś przeniesie, zdecyduj: szybko zabić Gandlinga czy iść na pomoc. Największe ryzyko to przeniesiony healer.",
        trivia = { "Z Gandlinga wypadają hełmy z tier 0, więc był jednym z najczęściej farmionych bossów w klasyku." },
      },
    },
  },
})
