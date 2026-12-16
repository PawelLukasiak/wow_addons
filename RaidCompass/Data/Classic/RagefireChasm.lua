-- RaidCompass data: Ragefire Chasm
local RC = RaidCompass

RC:RegisterInstance({
  key = "RFC",
  order = 100,
  cat = "classic_d",
  level = "13-18",
  maps = {},
  zones = { "Ragefire Chasm" },
  en = {
    name = "Ragefire Chasm",
    info = "5-player dungeon in the volcanic caves beneath Orgrimmar (entrance in the Cleft of Shadow). Four bosses: troggs and Searing Blade cultists. Practically Horde-only.",
    tips = {
      "Pick up the quests before entering: Hidden Enemies (Thrall), Slaying the Beast (Neeru Fireblade), Testing an Enemy's Strength and Searching for the Lost Satchel (Thunder Bluff), The Power to Destroy (Undercity).",
      "The cave is short and linear - one run takes 20-30 minutes, good first dungeon for a new tank.",
      "Fire elementals and lava pools hurt at this level: don't fight next to the lava and pull mobs back to the group.",
      "Searing Blade warlocks and cultists summon imps and voidwalkers - kill the casters first.",
    },
    trivia = {
      "Ragefire Chasm is the first dungeon most Horde players see; it lies directly under Orgrimmar, the capital founded by Thrall.",
      "The Searing Blade cult is an offshoot of the Burning Blade, the demon-worshipping orc clan that survived after the orcs were freed from the internment camps.",
      "Troggs, the cave dwellers of Ragefire, are failed creations of the titans - the same race that overran Gnomeregan and Uldaman.",
    },
  },
  pl = {
    name = "Ragefire Chasm",
    info = "Loch dla 5 osób w wulkanicznych jaskiniach pod Orgrimmarem (wejście w Cleft of Shadow). Czterech bossów: troggi i kultyści Searing Blade. W praktyce tylko dla Hordy.",
    tips = {
      "Przed wejściem weź questy: Hidden Enemies (Thrall), Slaying the Beast (Neeru Fireblade), Testing an Enemy's Strength i Searching for the Lost Satchel (Thunder Bluff), The Power to Destroy (Undercity).",
      "Jaskinia jest krótka i liniowa - przejście zajmuje 20-30 minut, dobry pierwszy loch dla nowego tanka.",
      "Żywiołaki ognia i lawa mocno bolą na tym poziomie: nie walczcie przy lawie, ściągajcie moby do grupy.",
      "Warlocki i kultyści Searing Blade przyzywają impy i voidwalkery - najpierw zabijajcie casterów.",
    },
    trivia = {
      "Ragefire Chasm to pierwszy loch większości graczy Hordy; leży tuż pod Orgrimmarem, stolicą założoną przez Thralla.",
      "Kult Searing Blade to odłam Burning Blade, czczącego demony klanu orków, który przetrwał po uwolnieniu orków z obozów internowania.",
      "Troggi z Ragefire to nieudane twory tytanów - ta sama rasa, która zalała Gnomeregan i Uldaman.",
    },
  },
  bosses = {
    {
      key = "oggleflint",
      npc = { 11517 },
      en = {
        name = "Oggleflint",
        keys = {
          "Trogg chieftain with a Cleave - only the tank stands in front of him.",
          "Clear the troggs around him first, then pull him alone.",
        },
        lead = "Easy first boss. Use him to check that the tank holds aggro and the healer keeps up before the deeper caves.",
      },
      pl = {
        name = "Oggleflint",
        keys = {
          "Wódz troggów z Cleave - przed nim stoi tylko tank.",
          "Najpierw wyczyśćcie troggi wokół niego, potem pullujcie go samego.",
        },
        lead = "Łatwy pierwszy boss. Sprawdź na nim, czy tank trzyma aggro, a healer nadąża, zanim zejdziecie głębiej.",
      },
    },
    {
      key = "taragaman",
      npc = { 11520 },
      en = {
        name = "Taragaman the Hungerer",
        keys = {
          "Fire Nova hits everyone close to him - casters and healer stay at range.",
          "Uppercut knocks the tank back - tank, step back into position and keep him away from the group.",
          "Drops his heart for the quest Slaying the Beast (Neeru Fireblade, Cleft of Shadow).",
        },
        lead = "Hardest boss of the instance for a fresh group. Start with full mana and pull him to the tank, not into the healer.",
      },
      pl = {
        name = "Taragaman the Hungerer",
        keys = {
          "Fire Nova trafia wszystkich blisko niego - casterzy i healer stoją na dystans.",
          "Uppercut odrzuca tanka - tank wraca na pozycję i trzyma bossa z dala od grupy.",
          "Wypada z niego serce do questa Slaying the Beast (Neeru Fireblade, Cleft of Shadow).",
        },
        lead = "Najtrudniejszy boss lochu dla świeżej grupy. Zaczynajcie z pełną maną i ściągnijcie go na tanka, nie na healera.",
      },
    },
    {
      key = "jergosh",
      npc = { 11518 },
      en = {
        name = "Jergosh the Invoker",
        keys = {
          "Caster: Shadow Bolt, Curse of Weakness and Immolate - interrupt and dispel if you can.",
          "Kill him for the quest Hidden Enemies.",
        },
        lead = "Clear the cultists in his room before engaging so he doesn't come with adds.",
      },
      pl = {
        name = "Jergosh the Invoker",
        keys = {
          "Caster: Shadow Bolt, Curse of Weakness i Immolate - przerywajcie i zdejmujcie debuffy.",
          "Zabijcie go do questa Hidden Enemies.",
        },
        lead = "Wyczyść kultystów w jego sali przed walką, żeby nie przyszedł z dodatkami.",
      },
    },
    {
      key = "bazzalan",
      npc = { 11519 },
      en = {
        name = "Bazzalan",
        keys = {
          "Satyr leader with poison and Sinister Strike - cure poison on the tank.",
          "Last boss, killed for Hidden Enemies.",
        },
        lead = "Straightforward fight. Hand in Hidden Enemies to Thrall in Orgrimmar afterwards.",
      },
      pl = {
        name = "Bazzalan",
        keys = {
          "Przywódca satyrów z trucizną i Sinister Strike - zdejmujcie truciznę z tanka.",
          "Ostatni boss, do questa Hidden Enemies.",
        },
        lead = "Prosta walka. Questa Hidden Enemies oddajecie u Thralla w Orgrimmarze.",
      },
    },
  },
})
