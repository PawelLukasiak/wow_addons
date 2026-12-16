-- RaidCompass data: The Obsidian Sanctum (Wyrmrest Temple, Dragonblight)
local RC = RaidCompass

RC:RegisterInstance({
  key = "OS",
  order = 602,
  cat = "wotlk_r",
  level = "80",
  maps = { "TheObsidianSanctum" },
  zones = { "The Obsidian Sanctum", "Obsydianowe Sanktuarium" },
  en = {
    name = "The Obsidian Sanctum",
    info = "10/25-player raid beneath Wyrmrest Temple in Dragonblight. One boss: Sartharion the Onyx Guardian, with three optional twilight drakes (Tenebron, Shadron, Vesperon) that turn the fight into a hard mode.",
    tips = {
      "Only a few trash packs (Onyx Brood General, Blaze Mistress, Flight Captain, Sanctum Guardian) stand between you and the drakes. Pull them one by one.",
      "Decide BEFORE entering: kill the drakes first (0D, easy) or leave 1-3 alive for the hard mode (1D/2D/3D).",
      "Each drake you kill separately is a short tank-and-spank, but every drake has a Twilight portal mechanic - explain it before the pull.",
      "Flame Tsunami (lava wall) is the number one killer on Sartharion - everyone must know where the safe gap is.",
      "The 3-drake kill is a gear and coordination check: overgear it first with 1D and 2D attempts.",
    },
    trivia = {
      "Sartharion guards the eggs of the twilight dragonflight - offspring bred by the black dragonflight beneath the Chamber of the Aspects.",
      "The 3-drake kill drops the Reins of the Black Drake in 10-player and the Reins of the Twilight Drake in 25-player mode.",
      "The Ruby Sanctum (patch 3.3.5) was added in the same Chamber of the Aspects under Wyrmrest Temple.",
      "Many guilds used OS as a weekly 'farm' raid: with good gear the 0D kill takes only a few minutes.",
    },
  },
  pl = {
    name = "Obsydianowe Sanktuarium",
    info = "Raid 10/25 osób pod Wyrmrest Temple w Dragonblight. Jeden boss: Sartharion the Onyx Guardian, oraz trzy opcjonalne smoki zmierzchu (Tenebron, Shadron, Vesperon), które zamieniają walkę w hard mode.",
    tips = {
      "Tylko kilka paczek trashu (Onyx Brood General, Blaze Mistress, Flight Captain, Sanctum Guardian) dzieli was od smoków. Pullujcie je pojedynczo.",
      "Zdecyduj PRZED wejściem: zabijacie smoki najpierw (0D, łatwo) czy zostawiacie 1-3 żywe na hard mode (1D/2D/3D).",
      "Każdy smok zabijany osobno to krótki tank-and-spank, ale każdy ma mechanikę z portalem Twilight - wytłumacz ją przed pullem.",
      "Flame Tsunami (ściana lawy) to zabójca numer jeden na Sartharionie - każdy musi wiedzieć, gdzie jest bezpieczna przerwa.",
      "Kill na 3 smoki to test ekwipunku i zgrania: najpierw przećwiczcie 1D i 2D.",
    },
    trivia = {
      "Sartharion strzeże jaj smoczego stada zmierzchu (twilight dragonflight) - potomstwa hodowanego przez czarne smoki pod Chamber of the Aspects.",
      "Kill na 3 smoki daje Reins of the Black Drake w wersji 10-osobowej i Reins of the Twilight Drake w 25-osobowej.",
      "Ruby Sanctum (patch 3.3.5) dodano w tym samym Chamber of the Aspects pod Wyrmrest Temple.",
      "Wiele gildii robiło OS co tydzień jako szybki farm: z dobrym eq kill 0D trwa kilka minut.",
    },
  },
  bosses = {
    {
      key = "sartharion",
      npc = { 28860, 30452, 30451, 30449 },
      kill = { 28860 },
      en = {
        name = "Sartharion",
        keys = {
          "Tank Sartharion facing the wall, everyone else at his side or behind (Flame Breath, Tail Lash). Fire Elementals (Lava Blaze) get off-tanked and AoE'd.",
          "FLAME TSUNAMI: when the lava wave is announced, run to the safe gap in the wave. Getting hit = huge fire damage and a knockback.",
          "Never stand in Shadow Fissure (black void zone) - it explodes for massive damage a few seconds later.",
          "Drakes: Tenebron hatches whelps from eggs in the Twilight realm, Shadron's Acolyte shields the boss, Vesperon's Acolyte gives the raid Twilight Torment.",
          "When a Twilight portal opens, the assigned group enters, kills the Acolyte/eggs fast and leaves through the portal.",
        },
        tank = "Main tank: pick Sartharion up and turn him towards the wall so Flame Breath and Tail Lash hit nobody. Off-tank: grab the Lava Blaze elementals and the drakes when they land (hard mode), and keep drakes away from Sartharion's breath. Drakes cast Shadow Breath frontally - face them away. Watch for Shadow Fissure under your feet.",
        heal = "Raid damage spikes during Flame Tsunami and from Shadow Fissure mistakes. Keep the raid topped before every wave. In hard mode Vesperon's Twilight Torment punishes damage taken - keep HoTs up and avoid overpulling. Healers sent into the Twilight realm must leave quickly, the main raid needs them.",
        dps = "0D: kill drakes one by one, then Sartharion. With drakes alive: kill drakes as they land (or by your plan), AoE the Lava Blazes and Twilight Whelps. Portal team kills the Acolyte of Shadron/Vesperon or the eggs fast, then jumps back. Stop casting and move for every Flame Tsunami.",
        lead = "Pick the mode (0D/1D/2D/3D) before the pull. Assign a portal team (usually 2-3 DPS + 1 healer in 10, a bit more in 25) and an off-tank for drakes and Lava Blazes. Mark Sartharion Skull, the active drake Cross. Call 'WAVE' on every Flame Tsunami and tell the raid which side is safe. In hard mode drakes join in order: Tenebron, Shadron, Vesperon.",
        hard = "Hard modes: leave 1, 2 or 3 drakes alive before pulling Sartharion. Living drakes join the fight in turn (Tenebron, Shadron, Vesperon) and every living drake makes Sartharion stronger.\nAchievements: Twilight Assist (1 drake), Twilight Duo (2 drakes), The Twilight Zone (3 drakes). Also Less Is More (kill with fewer players) and Gonna Go When the Volcano Blows (nobody hit by a lava wave).\n3D needs: 2 strong tanks, a disciplined portal team and very good healing; the 25-player 3D kill drops the Twilight Drake mount.",
        trivia = {
          "Sartharion's title 'the Onyx Guardian' refers to his role guarding the twilight dragon eggs of the black dragonflight.",
          "The drakes Tenebron, Shadron and Vesperon are twilight drakes, a hybrid of black and nether dragon blood.",
        },
      },
      pl = {
        name = "Sartharion",
        keys = {
          "Tank obraca Sarthariona do ściany, reszta z boku lub z tyłu (Flame Breath, Tail Lash). Ogniste żywiołaki (Lava Blaze) bierze offtank i bijemy je AoE.",
          "FLAME TSUNAMI: gdy nadchodzi fala lawy, biegnijcie do bezpiecznej przerwy w fali. Trafienie = ogromne obrażenia od ognia i odrzut.",
          "Nigdy nie stójcie w Shadow Fissure (czarna plama) - po kilku sekundach wybucha z ogromną siłą.",
          "Smoki: Tenebron wykluwa whelpy z jaj w Twilight, Acolyte Shadrona chroni bossa, Acolyte Vesperona daje raidowi Twilight Torment.",
          "Gdy otworzy się portal Twilight, przydzielona grupa wchodzi, szybko zabija Acolyte'a lub jaja i wraca przez portal.",
        },
        tank = "Main tank: weź Sarthariona i obróć go do ściany, żeby Flame Breath i Tail Lash nikogo nie trafiały. Offtank: zbiera żywiołaki Lava Blaze i smoki, gdy wylądują (hard mode), i trzyma smoki z dala od oddechu Sarthariona. Smoki używają Shadow Breath do przodu - odwracaj je od raidu. Pilnuj Shadow Fissure pod nogami.",
        heal = "Skoki obrażeń na raid przy Flame Tsunami i przy błędach z Shadow Fissure. Przed każdą falą raid ma być pełny. W hard mode Twilight Torment od Vesperona karze za otrzymywane obrażenia - trzymaj HoTy i unikaj niepotrzebnych obrażeń. Healer wysłany do Twilight musi szybko wracać, raid go potrzebuje.",
        dps = "0D: zabijajcie smoki po kolei, potem Sarthariona. Ze smokami w walce: bijcie smoki, gdy wylądują (lub według planu), AoE na Lava Blaze i Twilight Whelpy. Drużyna portalowa szybko zabija Acolyte of Shadron/Vesperon albo jaja i wraca. Przy każdej Flame Tsunami przerwij cast i się ruszaj.",
        lead = "Wybierz tryb (0D/1D/2D/3D) przed pullem. Przydziel drużynę portalową (zwykle 2-3 dps + 1 heal w 10, trochę więcej w 25) i offtanka na smoki i Lava Blaze. Oznacz Sarthariona Czaszką, aktywnego smoka Krzyżykiem. Krzycz 'FALA' przy każdej Flame Tsunami i mów, która strona jest bezpieczna. W hard mode smoki dołączają w kolejności: Tenebron, Shadron, Vesperon.",
        hard = "Hard mode: zostaw 1, 2 lub 3 smoki żywe przed pullem Sarthariona. Żywe smoki dołączają po kolei (Tenebron, Shadron, Vesperon), a każdy żywy smok wzmacnia Sarthariona.\nAchievementy: Twilight Assist (1 smok), Twilight Duo (2 smoki), The Twilight Zone (3 smoki). Do tego Less Is More (kill mniejszym składem) i Gonna Go When the Volcano Blows (nikt nie dostał falą lawy).\n3D wymaga: 2 mocnych tanków, zdyscyplinowanej drużyny portalowej i bardzo dobrego healu; kill 3D na 25 daje wierzchowca Twilight Drake.",
        trivia = {
          "Tytuł Sarthariona 'the Onyx Guardian' odnosi się do jego roli strażnika jaj smoków zmierzchu należących do czarnego stada.",
          "Tenebron, Shadron i Vesperon to smoki zmierzchu (twilight drakes) - mieszanka krwi czarnych smoków i smoków z Netheru.",
        },
      },
    },
  },
})
