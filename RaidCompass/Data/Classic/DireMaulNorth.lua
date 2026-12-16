-- RaidCompass data: Dire Maul North
local RC = RaidCompass

RC:RegisterInstance({
  key = "DMN",
  order = 170,
  cat = "classic_d",
  level = "57-60",
  maps = {},
  zones = { "Dire Maul" },
  en = {
    name = "Dire Maul: North",
    info = "5-player northern wing (Gordok Commons) of Dire Maul in Feralas, taken over by the Gordok ogres. Famous for the 'tribute run'. All wings share the zone 'Dire Maul', so pick the wing manually.",
    tips = {
      "Tribute run: kill King Gordok while leaving his guards (Mol'dar, Kreeg, Fengus, Slip'kik, Kromcrush) alive. You become king and get a tribute chest - the more guards alive, the better the loot.",
      "Free Knot Thimblejack (Gordok shackle key from ogres) - he gives the Gordok Ogre Suit quest, which helps sneak past guards.",
      "After the crowning, Stomper Kreeg sells drinks and surviving guards give buffs (Mol'dar's Moxie, Fengus' Ferocity, Slip'kik's Savvy) - great before raids.",
      "Needs the Crescent Key from DM East (or a rogue) for the inner door.",
    },
    trivia = {
      "The Gordok ogres moved into the ruins of Eldre'Thalas and made the northern wing their capital.",
      "Ogre custom says whoever kills the king becomes the new king - which is how players get crowned.",
      "Cho'Rush the Observer advises the king and acknowledges the new ruler after Gordok falls.",
    },
  },
  pl = {
    name = "Dire Maul: North",
    info = "Loch 5-osobowy - północne skrzydło (Gordok Commons) Dire Maul w Feralas, zajęte przez ogry Gordok. Słynie z 'tribute runu'. Wszystkie skrzydła mają strefę 'Dire Maul', więc wybierz skrzydło ręcznie.",
    tips = {
      "Tribute run: zabijcie Króla Gordoka, zostawiając przy życiu jego strażników (Mol'dar, Kreeg, Fengus, Slip'kik, Kromcrush). Zostajecie królem i dostajecie skrzynię z trybutem - im więcej żywych strażników, tym lepszy łup.",
      "Uwolnijcie Knota Thimblejacka (klucz z ogrów) - daje quest na Gordok Ogre Suit, który pomaga przemknąć obok strażników.",
      "Po koronacji Stomper Kreeg sprzedaje trunki, a żywi strażnicy dają buffy (Mol'dar's Moxie, Fengus' Ferocity, Slip'kik's Savvy) - świetne przed raidem.",
      "Do wewnętrznych drzwi potrzebny jest Crescent Key z DM East (albo łotr).",
    },
    trivia = {
      "Ogry Gordok wprowadziły się do ruin Eldre'Thalas i zrobiły z północnego skrzydła swoją stolicę.",
      "Według ogrzego zwyczaju kto zabije króla, sam zostaje królem - stąd koronacja graczy.",
      "Cho'Rush the Observer doradza królowi i uznaje nowego władcę po śmierci Gordoka.",
    },
  },
  bosses = {
    {
      key = "moldar",
      npc = { 14326 },
      en = {
        name = "Guard Mol'dar",
        keys = {
          "Tribute run: leave him alive! Normal run: ogre warrior with Shield Charge and Knock Away.",
          "If you fight him, tank with back to a wall.",
        },
        lead = "Decide before entering: tribute run (skip the guards) or full clear (kill everything for more loot drops, worse chest).",
      },
      pl = {
        name = "Guard Mol'dar",
        keys = {
          "Tribute run: zostawcie go przy życiu! Zwykły run: ogr-wojownik z Shield Charge i Knock Away.",
          "Jeśli walczycie, tank plecami do ściany.",
        },
        lead = "Zdecyduj przed wejściem: tribute run (omijamy strażników) albo pełny clear (więcej dropów, gorsza skrzynia).",
      },
    },
    {
      key = "kreeg",
      npc = { 14322 },
      en = {
        name = "Stomper Kreeg",
        keys = {
          "Tribute run: leave him alive - he becomes a drink vendor. Fight: drunk ogre with Whirlwind and War Stomp.",
          "Melee step out on Whirlwind.",
        },
        lead = "Usually skipped. If killed, he is a fast but simple fight.",
      },
      pl = {
        name = "Stomper Kreeg",
        keys = {
          "Tribute run: zostawcie go - zostaje sprzedawcą trunków. Walka: pijany ogr z Whirlwind i War Stomp.",
          "Melee wychodzi przy Whirlwind.",
        },
        lead = "Zwykle pomijany. Jeśli go zabijacie, walka szybka i prosta.",
      },
    },
    {
      key = "fengus",
      npc = { 14321 },
      en = {
        name = "Guard Fengus",
        keys = {
          "Tribute run: leave him alive. Fight: heavy-hitting ogre guard with Strike and Knock Away.",
          "Tank and spank; healers watch the tank.",
        },
        lead = "Guards appear in different spots each run - scout before pulling trash near them.",
      },
      pl = {
        name = "Guard Fengus",
        keys = {
          "Tribute run: zostawcie go. Walka: mocno bijący ogr-strażnik ze Strike i Knock Away.",
          "Prosta walka; healerzy pilnują tanka.",
        },
        lead = "Strażnicy stoją w różnych miejscach co run - sprawdź, zanim pullujesz trash obok nich.",
      },
    },
    {
      key = "slipkik",
      npc = { 14323 },
      en = {
        name = "Guard Slip'kik",
        keys = {
          "Tribute run: leave him alive. He stands behind an Ice Trap in the corridor - the Ogre Suit or careful walking gets you past.",
          "Fight: ogre guard, simple tank and spank.",
        },
        lead = "Hunters can disarm/avoid the trap; plan the path past him.",
      },
      pl = {
        name = "Guard Slip'kik",
        keys = {
          "Tribute run: zostawcie go. Stoi za pułapką Ice Trap w korytarzu - Ogre Suit albo ostrożne przejście pozwala go minąć.",
          "Walka: ogr-strażnik, prosta.",
        },
        lead = "Zaplanuj przejście obok niego i jego pułapki.",
      },
    },
    {
      key = "kromcrush",
      npc = { 14325 },
      en = {
        name = "Captain Kromcrush",
        keys = {
          "Tribute run: leave him alive. Fight: Retaliation and Intimidating Shout; he calls ogre reinforcements.",
          "Melee stop attacking during Retaliation; kill adds quickly.",
        },
        lead = "With the Ogre Suit you can talk to him and get past without a fight.",
      },
      pl = {
        name = "Captain Kromcrush",
        keys = {
          "Tribute run: zostawcie go. Walka: Retaliation i Intimidating Shout; wzywa posiłki ogrów.",
          "Melee przestaje bić przy Retaliation; szybko zabijajcie addy.",
        },
        lead = "Z Ogre Suit można z nim porozmawiać i przejść bez walki.",
      },
    },
    {
      key = "gordok",
      npc = { 11501, 14324 },
      kill = { 11501 },
      en = {
        name = "King Gordok",
        keys = {
          "King Gordok (Mortal Strike, War Stomp, Sunder Armor) with Cho'Rush the Observer (caster). Tank Gordok, CC or off-tank Cho'Rush.",
          "When Gordok dies, Cho'Rush stops fighting and crowns you - talk to him and the guards for the tribute.",
        },
        lead = "Clear the throne room adds, then pull. After the kill, open the tribute chest and collect buffs from the surviving guards.",
      },
      pl = {
        name = "King Gordok",
        keys = {
          "King Gordok (Mortal Strike, War Stomp, Sunder Armor) z Cho'Rush the Observer (caster). Tank bierze Gordoka, Cho'Rush: CC lub offtank.",
          "Gdy Gordok ginie, Cho'Rush przestaje walczyć i was koronuje - porozmawiajcie z nim i strażnikami o trybut.",
        },
        lead = "Wyczyść addy w sali tronowej, potem pull. Po zabiciu otwórzcie skrzynię z trybutem i zbierzcie buffy od żywych strażników.",
      },
    },
  },
})
