-- RaidCompass data: Uldaman
local RC = RaidCompass

RC:RegisterInstance({
  key = "ULDA",
  order = 150,
  cat = "classic_d",
  level = "41-51",
  maps = {},
  zones = { "Uldaman" },
  en = {
    name = "Uldaman",
    info = "5-player titan vault in the northern Badlands, entered through the Uldaman excavation dig. Troggs, Dark Iron dwarves and stone constructs; final boss Archaedas.",
    tips = {
      "Collect quests first: Ironforge and Loch Modan (Alliance), Kargath and Undercity (Horde), plus several in the Badlands. Many objectives drop inside, so bring them all.",
      "The Discs of Norgannon (deep inside) start 'The Platinum Discs', an easy quest with good rewards - remember to talk to them.",
      "Lots of trogg casters and Stonevault packs; mark a kill order and interrupt Earth/Shadow casters. Watch for stone keepers that wake up when you walk past.",
      "Archaedas is woken by clicking his altar; make sure everyone is ready and at full mana before anyone touches it.",
    },
    trivia = {
      "Uldaman is one of the titan facilities, like Ulduar and Uldum; the names share the 'Uld' prefix.",
      "The Discs of Norgannon reveal that dwarves descend from the earthen, stone servants of the titans changed by the Curse of Flesh.",
      "Archaedas is a titan-forged stone watcher left to guard the vault and its secrets.",
      "The Lost Dwarves (Baelog, Eric and Olaf) are a nod to Blizzard's 1993 game The Lost Vikings.",
    },
  },
  pl = {
    name = "Uldaman",
    info = "Loch 5-osobowy - krypta tytanów w północnych Badlands, wejście przez wykopaliska Uldaman. Troggi, krasnoludy Dark Iron i kamienne konstrukty; ostatni boss to Archaedas.",
    tips = {
      "Najpierw zbierzcie questy: Ironforge i Loch Modan (Przymierze), Kargath i Undercity (Horda) oraz kilka w Badlands. Wiele celów jest w środku, więc weźcie wszystkie.",
      "Discs of Norgannon (głęboko w lochu) dają quest 'The Platinum Discs' - łatwy i z dobrymi nagrodami, nie zapomnijcie z nimi pogadać.",
      "Dużo troggów-casterów i paczek Stonevault; ustal kolejność zabijania i przerywaj casterów. Uważaj na kamiennych strażników, którzy budzą się, gdy przechodzicie obok.",
      "Archaedasa budzi kliknięcie jego ołtarza; upewnij się, że wszyscy są gotowi i mają pełną manę, zanim ktoś go dotknie.",
    },
    trivia = {
      "Uldaman to jedna z placówek tytanów, tak jak Ulduar i Uldum - nazwy łączy przedrostek 'Uld'.",
      "Discs of Norgannon ujawniają, że krasnoludy pochodzą od earthenów - kamiennych sług tytanów, zmienionych przez Curse of Flesh.",
      "Archaedas to kamienny strażnik stworzony przez tytanów do pilnowania krypty i jej tajemnic.",
      "The Lost Dwarves (Baelog, Eric i Olaf) to ukłon w stronę gry Blizzarda z 1993 roku - The Lost Vikings.",
    },
  },
  bosses = {
    {
      key = "lostdwarves",
      npc = { 6906, 6907, 6908 },
      kill = { 6906, 6907, 6908 },
      killAll = true,
      en = {
        name = "The Lost Dwarves",
        keys = {
          "Three dwarves at once: Baelog (ranged), Eric 'The Swift' (fast melee) and Olaf (shield).",
          "Tank grabs Olaf and Eric, kill Eric or Baelog first. Do not chase Baelog into extra trogg packs.",
        },
        lead = "Clear the room around the dwarves first. One CC (sheep/sap/trap) on a dwarf makes this much safer for a leveling group.",
        trivia = { "Their names and roles (the swift one, the archer, the shield-bearer) mirror Erik, Baleog and Olaf from The Lost Vikings." },
      },
      pl = {
        name = "The Lost Dwarves",
        keys = {
          "Trzy krasnoludy naraz: Baelog (dystans), Eric 'The Swift' (szybki melee) i Olaf (tarcza).",
          "Tank bierze Olafa i Erica, najpierw zabijamy Erica albo Baeloga. Nie gońcie Baeloga w kolejne paczki troggów.",
        },
        lead = "Najpierw wyczyść salę wokół krasnoludów. Jeden CC (sheep/sap/pułapka) na krasnoluda bardzo ułatwia walkę grupie na levelowaniu.",
        trivia = { "Ich imiona i role (szybki, łucznik, tarczownik) to odbicie Erika, Baleoga i Olafa z The Lost Vikings." },
      },
    },
    {
      key = "ironaya",
      npc = { 7228 },
      en = {
        name = "Ironaya",
        keys = {
          "Titanic stone watcher: Arcing Smash cleaves in front - only the tank stands at her face.",
          "Knock Away throws the tank back; tank fights with back to a wall, healers keep range.",
        },
        lead = "Clean tank-and-spank, but she hits hard for the level. Start at full mana and let the tank build threat after each knockback.",
      },
      pl = {
        name = "Ironaya",
        keys = {
          "Tytaniczny kamienny strażnik: Arcing Smash bije przed nią - tylko tank stoi z przodu.",
          "Knock Away odrzuca tanka; tank stoi plecami do ściany, healerzy trzymają dystans.",
        },
        lead = "Prosta walka, ale bije mocno jak na ten poziom. Startujcie z pełną maną i dajcie tankowi odbudować aggro po każdym odrzuceniu.",
      },
    },
    {
      key = "obsidiansentinel",
      npc = { 7023 },
      en = {
        name = "Obsidian Sentinel",
        keys = {
          "As it takes damage it splits off Obsidian Shard adds - AoE or kill them quickly.",
          "Tank keeps the Sentinel and shards together so AoE hits everything.",
        },
        lead = "Horde groups need its Obsidian Power Source for 'Power in Uldaman'. Mages and warlocks with AoE make this fight short.",
      },
      pl = {
        name = "Obsidian Sentinel",
        keys = {
          "Gdy dostaje obrażenia, odpryskują od niego Obsidian Shardy - AoE albo szybko je zabijajcie.",
          "Tank trzyma Sentinela i odłamki razem, żeby AoE trafiało wszystko.",
        },
        lead = "Horda potrzebuje z niego Obsidian Power Source do questa 'Power in Uldaman'. Magowie i warlocki z AoE bardzo skracają walkę.",
      },
    },
    {
      key = "stonekeeper",
      npc = { 7206 },
      en = {
        name = "Ancient Stone Keeper",
        keys = {
          "Summons Sand Storms (moving tornadoes) - step away from them, they hurt and slow.",
          "Straightforward fight: tank holds it in place, everyone else dodges the storms.",
        },
        lead = "Keep the group spread a little so one storm does not hit everybody. Healers watch players who get caught.",
      },
      pl = {
        name = "Ancient Stone Keeper",
        keys = {
          "Przywołuje Sand Storms (wędrujące trąby) - odsuwajcie się od nich, ranią i spowalniają.",
          "Prosta walka: tank trzyma go w miejscu, reszta unika burz.",
        },
        lead = "Niech grupa trochę się rozstawi, żeby jedna burza nie trafiła wszystkich. Healerzy pilnują osób, które w nią wpadną.",
      },
    },
    {
      key = "galgann",
      npc = { 7291 },
      en = {
        name = "Galgann Firehammer",
        keys = {
          "Dark Iron dwarf with fire spells (Fire Nova, Amplify Flames). Stay at range where you can.",
          "Interrupt his fire casts; melee step out when the Fire Nova goes off.",
        },
        lead = "Clear the Dark Iron dwarves around him first. Fire damage spikes the whole melee group, so healers should top them up between novas.",
      },
      pl = {
        name = "Galgann Firehammer",
        keys = {
          "Krasnolud Dark Iron z czarami ognia (Fire Nova, Amplify Flames). Kto może, stoi na dystans.",
          "Przerywajcie jego ogniste czary; melee wychodzi przy Fire Nova.",
        },
        lead = "Najpierw wyczyść krasnoludy Dark Iron wokół niego. Ogień rani całe melee, więc healerzy dolewają je między novami.",
      },
    },
    {
      key = "grimlok",
      npc = { 4854 },
      en = {
        name = "Grimlok",
        keys = {
          "Trogg chieftain who casts Lightning Bolt and Shrink and fights with trogg guards.",
          "Kill or CC his adds first, interrupt his Lightning Bolts.",
        },
        lead = "Pull his guards back if you can. Shrink lowers the target's damage, so do not panic if the tank hits weaker for a while.",
      },
      pl = {
        name = "Grimlok",
        keys = {
          "Wódz troggów - rzuca Lightning Bolt i Shrink, walczy razem z trogowymi strażnikami.",
          "Najpierw zabijcie lub CC jego pomocników, przerywajcie Lightning Bolty.",
        },
        lead = "Jeśli się da, odciągnij jego strażników. Shrink zmniejsza obrażenia celu - spokojnie, jeśli tank przez chwilę bije słabiej.",
      },
    },
    {
      key = "archaedas",
      npc = { 2748 },
      en = {
        name = "Archaedas",
        keys = {
          "Click the altar to wake him. He awakens Earthen Guardians and later Vault Warders from the statues around the room.",
          "DPS stays on Archaedas, the tank collects the adds. Ground Tremor stuns everyone nearby.",
          "Fight close to the entrance so new adds have to walk to you; kill him fast before too many wake up.",
        },
        lead = "Assign who clicks the altar (usually a healer or ranged at the entrance). Save cooldowns and potions for the Vault Warders phase. A fresh group with full mana is a must.",
        trivia = { "Behind Archaedas lies the vault with the Discs of Norgannon, the titans' record of the origin of the dwarves." },
      },
      pl = {
        name = "Archaedas",
        keys = {
          "Kliknij ołtarz, żeby go obudzić. Budzi Earthen Guardians, a później Vault Warders z posągów w sali.",
          "DPS bije Archaedasa, tank zbiera addy. Ground Tremor ogłusza wszystkich w pobliżu.",
          "Walczcie blisko wejścia, żeby nowe addy musiały do was dojść; zabijcie go szybko, zanim obudzi ich zbyt wielu.",
        },
        lead = "Wyznacz, kto klika ołtarz (zwykle healer albo ranged przy wejściu). Cooldowny i potiony zostaw na fazę Vault Warders. Wszyscy z pełną maną.",
        trivia = { "Za Archaedasem jest krypta z Discs of Norgannon - zapisem tytanów o pochodzeniu krasnoludów." },
      },
    },
  },
})
