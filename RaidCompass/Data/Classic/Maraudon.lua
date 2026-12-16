-- RaidCompass data: Maraudon
local RC = RaidCompass

RC:RegisterInstance({
  key = "MARA",
  order = 154,
  cat = "classic_d",
  level = "46-55",
  maps = {},
  zones = { "Maraudon" },
  en = {
    name = "Maraudon",
    info = "5-player cave complex in Desolace (Valley of Spears), sacred to the centaur. Two outer wings (Orange and Purple crystals) and the Inner Maraudon with Princess Theradras.",
    tips = {
      "Plan the run: Orange wing (Noxxion, Razorlash), Purple wing (Lord Vyletongue), then the waterfall into Inner Maraudon. A full clear is long - agree on a route.",
      "'Legends of Maraudon': get the Celebrian Rod (Vyletongue) and Celebrian Diamond (Noxxion), kill Celebras, and his spirit forges the Scepter of Celebras - it opens a shortcut to the inner part.",
      "Main quest 'Corruption of Earth and Seed' (Selendra, Desolace) asks for Theradras. Bring it.",
      "Inner Maraudon has big Primordial Behemoth patrols - wait for them to pass before pulling.",
    },
    trivia = {
      "According to centaur legend, their race descends from Zaetar, a son of Cenarius, and Princess Theradras, an earth elemental.",
      "Zaetar was killed by his own children, the first centaur; Theradras buried him in Maraudon. His spirit appears after she falls.",
      "The centaur clans Kolkar, Gelkis and Magram fight over Desolace, but all of them revere Maraudon.",
      "Maraudon's caves are slowly being corrupted by Theradras - the poison and twisted plants come from her.",
    },
  },
  pl = {
    name = "Maraudon",
    info = "Loch 5-osobowy - kompleks jaskiń w Desolace (Valley of Spears), święty dla centaurów. Dwa zewnętrzne skrzydła (pomarańczowe i fioletowe kryształy) i Inner Maraudon z Princess Theradras.",
    tips = {
      "Zaplanuj trasę: pomarańczowe skrzydło (Noxxion, Razorlash), fioletowe (Lord Vyletongue), potem wodospad do Inner Maraudon. Pełny clear jest długi - ustalcie plan.",
      "'Legends of Maraudon': zdobądźcie Celebrian Rod (Vyletongue) i Celebrian Diamond (Noxxion), zabijcie Celebrasa, a jego duch wykuje Scepter of Celebras - otwiera skrót do środka.",
      "Główny quest 'Corruption of Earth and Seed' (Selendra, Desolace) każe zabić Theradras. Weźcie go.",
      "W Inner Maraudon krążą wielkie Primordial Behemothy - poczekajcie, aż przejdą, zanim zaczniecie pull.",
    },
    trivia = {
      "Według legendy centaury pochodzą od Zaetara, syna Cenariusa, i Princess Theradras, żywiołaka ziemi.",
      "Zaetar został zabity przez własne dzieci - pierwsze centaury; Theradras pochowała go w Maraudon. Jego duch pojawia się po jej śmierci.",
      "Klany centaurów Kolkar, Gelkis i Magram walczą o Desolace, ale wszystkie czczą Maraudon.",
      "Jaskinie Maraudon powoli psuje Theradras - trucizna i powykręcane rośliny pochodzą od niej.",
    },
  },
  bosses = {
    {
      key = "noxxion",
      npc = { 13282 },
      en = {
        name = "Noxxion",
        keys = {
          "Orange wing. Toxic Volley poisons everyone - cure poisons.",
          "He periodically turns immune and splits into small Spawns of Noxxion - AoE them down, then return to him.",
        },
        lead = "Drops the Celebrian Diamond for 'Legends of Maraudon'. Make sure an AoE class is ready for the spawn phases.",
      },
      pl = {
        name = "Noxxion",
        keys = {
          "Pomarańczowe skrzydło. Toxic Volley truje wszystkich - leczcie trucizny.",
          "Co jakiś czas staje się odporny i dzieli na małe Spawns of Noxxion - zbijcie je AoE i wracajcie do niego.",
        },
        lead = "Wypada z niego Celebrian Diamond do 'Legends of Maraudon'. Przygotuj klasę z AoE na fazy z małymi.",
      },
    },
    {
      key = "razorlash",
      npc = { 12258 },
      en = {
        name = "Razorlash",
        keys = {
          "Orange wing. Big thorn lasher: Puncture lowers the tank's armor, Cleave hits in front.",
          "Simple tank-and-spank; stand behind or beside him.",
        },
        lead = "He patrols in the orange area - pull him when he comes to you rather than chasing into other packs.",
      },
      pl = {
        name = "Razorlash",
        keys = {
          "Pomarańczowe skrzydło. Duży thorn lasher: Puncture obniża pancerz tanka, Cleave bije przed nim.",
          "Prosta walka; stójcie za nim albo z boku.",
        },
        lead = "Patroluje w pomarańczowej części - pulluj go, gdy podejdzie, zamiast gonić go w inne paczki.",
      },
    },
    {
      key = "vyletongue",
      npc = { 12236 },
      en = {
        name = "Lord Vyletongue",
        keys = {
          "Purple wing. Satyr with guards: kill or CC the satyr adds first.",
          "He blinks around and shoots (Multi-Shot); ranged spread out, tank picks him up again after each blink.",
        },
        lead = "Drops the Celebrian Rod for 'Legends of Maraudon'. Satyrs can stealth nearby - pull carefully.",
      },
      pl = {
        name = "Lord Vyletongue",
        keys = {
          "Fioletowe skrzydło. Satyr ze strażą: najpierw zabijcie lub CC satyrów.",
          "Teleportuje się (Blink) i strzela (Multi-Shot); rangedzi rozstawieni, tank przejmuje go po każdym blinku.",
        },
        lead = "Wypada z niego Celebrian Rod do 'Legends of Maraudon'. W pobliżu mogą być satyry w stealth - pulluj ostrożnie.",
      },
    },
    {
      key = "meshlok",
      npc = { 12237 },
      en = {
        name = "Meshlok the Harvester",
        keys = {
          "Rare spawn in the purple wing - not always there.",
          "War Stomp stuns the group nearby; ranged keep distance, melee just play through it.",
        },
        lead = "Optional. If he is up, kill him for a chance at good blue loot.",
      },
      pl = {
        name = "Meshlok the Harvester",
        keys = {
          "Rzadki boss w fioletowym skrzydle - nie zawsze jest.",
          "War Stomp ogłusza osoby w pobliżu; rangedzi trzymają dystans, melee po prostu bije dalej.",
        },
        lead = "Opcjonalny. Jeśli jest, zabijcie go - może wypaść dobry niebieski przedmiot.",
      },
    },
    {
      key = "celebras",
      npc = { 12225 },
      en = {
        name = "Celebras the Cursed",
        keys = {
          "Druid-like caster: Wrath and Entangling Roots. Interrupt Wrath.",
          "After he dies, talk to Celebras the Redeemed to make the Scepter of Celebras.",
        },
        lead = "Clear the trash in his grove first. Anyone with 'Legends of Maraudon' should stay for the scepter event.",
      },
      pl = {
        name = "Celebras the Cursed",
        keys = {
          "Caster jak druid: Wrath i Entangling Roots. Przerywajcie Wrath.",
          "Po jego śmierci porozmawiajcie z Celebras the Redeemed, żeby zrobić Scepter of Celebras.",
        },
        lead = "Najpierw wyczyść trash w jego gaju. Kto ma 'Legends of Maraudon', zostaje na event z berłem.",
      },
    },
    {
      key = "landslide",
      npc = { 12203 },
      en = {
        name = "Landslide",
        keys = {
          "Earth elemental: Knock Away throws the tank far - tank with back to a wall.",
          "He summons rock elementals during the fight; pick them up and keep DPS on Landslide.",
        },
        lead = "Do not fight him near the edge or other packs - a knockback can pull extra trash.",
      },
      pl = {
        name = "Landslide",
        keys = {
          "Żywiołak ziemi: Knock Away odrzuca tanka daleko - tank plecami do ściany.",
          "W trakcie przywołuje kamienne żywiołaki; tank je zbiera, DPS zostaje na Landslide.",
        },
        lead = "Nie walczcie przy krawędzi ani przy innych paczkach - odrzut może ściągnąć dodatkowy trash.",
      },
    },
    {
      key = "gizlock",
      npc = { 13601 },
      en = {
        name = "Tinkerer Gizlock",
        keys = {
          "Goblin engineer: bombs and a gun from range. Melee rush him, ranged stay spread.",
          "Low health but annoying; interrupt or stun him to stop the bombs.",
        },
        lead = "Clear the goblins nearby first. A quick, easy kill on the way to Rotgrip and Theradras.",
      },
      pl = {
        name = "Tinkerer Gizlock",
        keys = {
          "Goblin-inżynier: bomby i strzelba z dystansu. Melee szybko do niego, rangedzi rozproszeni.",
          "Mało HP, ale irytujący; przerywaj lub ogłuszaj, żeby nie rzucał bomb.",
        },
        lead = "Najpierw wyczyść gobliny w pobliżu. Szybki, łatwy boss po drodze do Rotgripa i Theradras.",
      },
    },
    {
      key = "rotgrip",
      npc = { 13596 },
      en = {
        name = "Rotgrip",
        keys = {
          "Giant crocolisk in the water. Fatal Bite and Puncture hit the tank hard.",
          "Pull him onto land if you can; melee behind him.",
        },
        lead = "Healers focus the tank. Kill nearby crocolisks first so they do not join.",
      },
      pl = {
        name = "Rotgrip",
        keys = {
          "Wielki krokodyl w wodzie. Fatal Bite i Puncture mocno biją tanka.",
          "Jeśli się da, wyciągnijcie go na ląd; melee za nim.",
        },
        lead = "Healerzy skupiają się na tanku. Najpierw zabijcie pobliskie krokodyle, żeby nie dołączyły.",
      },
    },
    {
      key = "theradras",
      npc = { 12201 },
      en = {
        name = "Princess Theradras",
        keys = {
          "Tank faces her away from the group. Boulders knock players down, Repulsive Gaze knocks the tank back.",
          "Dust Field around her - ranged and healers stay at max range, spread out.",
          "After she dies, talk to Zaetar's Spirit for the quest turn-in.",
        },
        lead = "Clear the Behemoth patrols in her cave first. Tank her near the wall to limit knockbacks; after each knockback give the tank a few seconds of threat.",
        trivia = { "Theradras is the daughter of Therazane, the Stonemother, ruler of the earth elementals." },
      },
      pl = {
        name = "Princess Theradras",
        keys = {
          "Tank odwraca ją od grupy. Głazy przewracają graczy, Repulsive Gaze odrzuca tanka.",
          "Dust Field wokół niej - rangedzi i healerzy na maks. dystansie, rozproszeni.",
          "Po jej śmierci porozmawiajcie z Zaetar's Spirit, żeby oddać quest.",
        },
        lead = "Najpierw wyczyść patrole Behemothów w jej jaskini. Tank trzyma ją przy ścianie, żeby ograniczyć odrzuty; po każdym daj mu kilka sekund na aggro.",
        trivia = { "Theradras jest córką Therazane, Stonemother - władczyni żywiołaków ziemi." },
      },
    },
  },
})
