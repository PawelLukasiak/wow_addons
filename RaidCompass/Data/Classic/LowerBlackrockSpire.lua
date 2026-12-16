-- RaidCompass data: Lower Blackrock Spire
local RC = RaidCompass

RC:RegisterInstance({
  key = "LBRS",
  order = 164,
  cat = "classic_d",
  level = "55-60",
  maps = {},
  zones = { "Blackrock Spire" },
  en = {
    name = "Lower Blackrock Spire",
    info = "5-player lower half of the orc fortress on top of Blackrock Mountain. Shares the zone 'Blackrock Spire' with Upper Blackrock Spire, so the addon cannot tell the two apart by zone - pick the right one manually. Ogres, trolls, orcs and spiders; ends with Overlord Wyrmthalak.",
    tips = {
      "Long dungeon with many big packs. Bring a CC class and plenty of food and water.",
      "Popular quests: 'Mother's Milk' (Ragged John, Burning Steppes), 'Kibler's Exotic Pets' (spider eggs and the worg pup from Halycon) and the Warosh / Bijou quests.",
      "Spirestone ogres and Smolderthorn trolls hit hard; use marks and kill casters and mystics first.",
      "Several rare bosses (Bannok Grimaxe, Spirestone Butcher, Crystal Fang, Ghok Bashguud) can spawn - kill them if you see them.",
    },
    trivia = {
      "Blackrock Spire is the upper part of Blackrock Mountain, held by the Dark Horde orcs, while the Dark Iron dwarves rule the depths below.",
      "The mountain was the stronghold of the Horde's Blackrock clan during the Second War.",
      "LBRS and UBRS share one instance entrance; for a long time UBRS needed the Seal of Ascension key made in LBRS.",
    },
  },
  pl = {
    name = "Lower Blackrock Spire",
    info = "Loch 5-osobowy - dolna część orczej twierdzy na szczycie Blackrock Mountain. Dzieli strefę 'Blackrock Spire' z Upper Blackrock Spire, więc addon nie rozróżni ich po strefie - wybierz właściwy ręcznie. Ogry, trolle, orki i pająki; na końcu Overlord Wyrmthalak.",
    tips = {
      "Długi loch z wieloma dużymi paczkami. Weźcie klasę z CC i dużo jedzenia i wody.",
      "Popularne questy: 'Mother's Milk' (Ragged John, Burning Steppes), 'Kibler's Exotic Pets' (jaja pająków i szczeniak worga z Halycon) oraz questy od Warosha i Bijou.",
      "Ogry Spirestone i trolle Smolderthorn biją mocno; używajcie znaczników i najpierw zabijajcie casterów i mistyków.",
      "Może pojawić się kilku rzadkich bossów (Bannok Grimaxe, Spirestone Butcher, Crystal Fang, Ghok Bashguud) - zabijcie ich, jeśli ich zobaczycie.",
    },
    trivia = {
      "Blackrock Spire to górna część Blackrock Mountain zajęta przez orków Dark Horde, a krasnoludy Dark Iron rządzą głębinami pod nią.",
      "Góra była twierdzą klanu Blackrock z Hordy podczas Drugiej Wojny.",
      "LBRS i UBRS mają jedno wejście; przez długi czas do UBRS potrzebny był klucz Seal of Ascension robiony w LBRS.",
    },
  },
  bosses = {
    {
      key = "omokk",
      npc = { 9196 },
      en = {
        name = "Highlord Omokk",
        keys = {
          "Ogre lord with guards. Knock Away throws people back - tank with back to a wall.",
          "Clear or pull away his ogre guards first, then burn Omokk.",
        },
        lead = "Do not fight near ledges or other ogre packs. CC one guard if you cannot clear them all.",
      },
      pl = {
        name = "Highlord Omokk",
        keys = {
          "Władca ogrów ze strażą. Knock Away odrzuca - tank plecami do ściany.",
          "Najpierw wyczyśćcie lub odciągnijcie jego ogrzą straż, potem palcie Omokka.",
        },
        lead = "Nie walczcie przy krawędziach ani przy innych paczkach ogrów. Jeśli nie da się wyczyścić straży, dajcie CC na jednego.",
      },
    },
    {
      key = "voshgajin",
      npc = { 9236 },
      en = {
        name = "Shadow Hunter Vosh'gajin",
        keys = {
          "Troll shadow hunter: Hex turns a player into a frog-like critter, Curse of Blood weakens the tank.",
          "Dispel Hex and decurse; kill her troll adds first.",
        },
        lead = "A mage or druid for decurse makes this much easier. Pull her back from the troll camp.",
      },
      pl = {
        name = "Shadow Hunter Vosh'gajin",
        keys = {
          "Trollica shadow hunter: Hex zmienia gracza w małe zwierzątko, Curse of Blood osłabia tanka.",
          "Zdejmujcie Hex i klątwy; najpierw zabijcie trolle z jej otoczenia.",
        },
        lead = "Mag albo druid do zdejmowania klątw bardzo ułatwia walkę. Odciągnij ją od obozu trolli.",
      },
    },
    {
      key = "voone",
      npc = { 9237 },
      en = {
        name = "War Master Voone",
        keys = {
          "Troll warrior: Cleave, Throw Axe and Snap Kick. Only the tank in front.",
          "Straight tank-and-spank once his room is cleared.",
        },
        lead = "Clear the troll packs around his room slowly - Smolderthorn mystics heal, kill them first.",
      },
      pl = {
        name = "War Master Voone",
        keys = {
          "Troll-wojownik: Cleave, Throw Axe i Snap Kick. Z przodu tylko tank.",
          "Prosta walka, gdy jego sala jest czysta.",
        },
        lead = "Paczki trolli wokół jego sali czyść powoli - mistycy Smolderthorn leczą, zabijaj ich najpierw.",
      },
    },
    {
      key = "smolderweb",
      npc = { 10596 },
      en = {
        name = "Mother Smolderweb",
        keys = {
          "Giant spider: Crystallize stuns, Mother's Milk is a poison - cure it (unless you need it for the quest).",
          "Clear the spider eggs and small spiders around the lair before pulling.",
        },
        lead = "Players on 'Mother's Milk' must get the poison on them and then go back to Ragged John - remind them not to cleanse it.",
      },
      pl = {
        name = "Mother Smolderweb",
        keys = {
          "Wielki pająk: Crystallize ogłusza, Mother's Milk to trucizna - leczcie ją (chyba że potrzebna do questa).",
          "Przed pullem wyczyśćcie jaja i małe pająki wokół gniazda.",
        },
        lead = "Gracze z questem 'Mother's Milk' muszą dostać truciznę i wrócić do Ragged Johna - przypomnij, żeby jej nie zdejmowali.",
      },
    },
    {
      key = "urok",
      npc = { 10584 },
      en = {
        name = "Urok Doomhowl",
        keys = {
          "Optional event boss, summoned at Urok's tribute pile with a quest item. Waves of ogres come first.",
          "Urok and his Urok Enforcers/Ogre Magi: kill the magi first, tank Urok away from them.",
        },
        lead = "Only start the event with a full group at full mana. It is mainly for the quest and the loot.",
      },
      pl = {
        name = "Urok Doomhowl",
        keys = {
          "Opcjonalny boss eventowy, przywoływany przy kupie trybutu Uroka przedmiotem z questa. Najpierw przychodzą fale ogrów.",
          "Urok i jego Enforcerzy/Ogre Magi: najpierw zabijcie magów, Uroka tank trzyma z dala od nich.",
        },
        lead = "Startujcie event tylko pełną grupą z pełną maną. Głównie dla questa i łupów.",
      },
    },
    {
      key = "zigris",
      npc = { 9736 },
      en = {
        name = "Quartermaster Zigris",
        keys = {
          "Orc who shoots from range, throws Stun Bombs and Hooked Nets and drinks healing potions.",
          "Use line of sight to pull him to the group; stun/interrupt when he drinks.",
        },
        lead = "Clear the storeroom first. Tank breaks LoS around a corner so he comes into melee range.",
      },
      pl = {
        name = "Quartermaster Zigris",
        keys = {
          "Ork strzelający z dystansu, rzuca Stun Bomby i Hooked Nety, pije mikstury leczenia.",
          "Użyjcie zasłony (LoS), żeby ściągnąć go do grupy; ogłuszajcie/przerywajcie, gdy pije.",
        },
        lead = "Najpierw wyczyść magazyn. Tank chowa się za rogiem, żeby boss podszedł do zwarcia.",
      },
    },
    {
      key = "gizrul",
      npc = { 10220, 10268 },
      kill = { 10268 },
      en = {
        name = "Halycon and Gizrul the Slavener",
        keys = {
          "Halycon (worg) first; after she dies Gizrul the Slavener runs in from behind.",
          "Gizrul Frenzies - hunters use Tranquilizing Shot. Fatal Bite hurts the tank.",
        },
        lead = "Rest after Halycon - Gizrul arrives soon. Loot Halycon for the worg pup quest.",
      },
      pl = {
        name = "Halycon and Gizrul the Slavener",
        keys = {
          "Najpierw Halycon (worg); po jej śmierci od tyłu wbiega Gizrul the Slavener.",
          "Gizrul wpada w Frenzy - łowcy używają Tranquilizing Shot. Fatal Bite boli tanka.",
        },
        lead = "Po Halycon szybko się zregenerujcie - Gizrul zaraz przyjdzie. Zlootujcie Halycon do questa ze szczeniakiem worga.",
      },
    },
    {
      key = "wyrmthalak",
      npc = { 9568 },
      en = {
        name = "Overlord Wyrmthalak",
        keys = {
          "Final boss. Blast Wave and Knock Away; at about half health two orc reinforcements join.",
          "Off-tank or CC the reinforcements, keep DPS on Wyrmthalak.",
        },
        lead = "Clear the room including patrols before pulling. Save cooldowns for the add phase.",
      },
      pl = {
        name = "Overlord Wyrmthalak",
        keys = {
          "Ostatni boss. Blast Wave i Knock Away; przy około połowie HP dołącza dwóch orków.",
          "Offtank lub CC na posiłki, DPS zostaje na Wyrmthalaku.",
        },
        lead = "Przed pullem wyczyść salę razem z patrolami. Cooldowny zostaw na fazę z addami.",
      },
    },
  },
})
