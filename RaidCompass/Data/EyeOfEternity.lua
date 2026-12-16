-- RaidCompass data: The Eye of Eternity (Coldarra, Borean Tundra)
local RC = RaidCompass

RC:RegisterInstance({
  key = "EOE",
  order = 603,
  cat = "wotlk_r",
  level = "80",
  maps = { "TheEyeOfEternity" },
  zones = { "The Eye of Eternity", "Oko Wieczności" },
  en = {
    name = "The Eye of Eternity",
    info = "10/25-player raid at the top of the Nexus in Coldarra (Borean Tundra). One boss: Malygos, the Aspect of Magic. No trash. Entry requires the Key to the Focusing Iris (10) or the Heroic Key to the Focusing Iris (25), dropped by Sapphiron in Naxxramas.",
    tips = {
      "No trash - check buffs, flasks and food before talking to the portal, the fight starts quickly.",
      "Phase 3 is fought on drakes: make sure everyone knows the 5 drake abilities before the pull.",
      "Assign Power Spark handling in phase 1 - the spark buff is a big DPS boost and makes or breaks the 6-minute achievement.",
      "Bring a few melee who can use discs in phase 2 (they take Nexus Lords' discs) and plenty of ranged.",
      "Practice: most wipes happen on the phase 2 Deep Breath (stand in the bubble) and on the phase 3 drake rotation.",
    },
    trivia = {
      "Malygos the Spell-Weaver is the Aspect of Magic and leader of the blue dragonflight. In WotLK he wages the Nexus War against mortal arcane users.",
      "Alexstrasza intervenes during the fight and gives the raid red drakes for the final phase.",
      "The keys to enter drop from Sapphiron in Naxxramas - the blue dragon that Arthas once slew and raised as a frost wyrm.",
      "Malygos was driven mad long ago when Deathwing betrayed the Aspects and nearly wiped out the blue dragonflight.",
    },
  },
  pl = {
    name = "Oko Wieczności",
    info = "Raid 10/25 osób na szczycie Nexusa w Coldarra (Borean Tundra). Jeden boss: Malygos, Aspekt Magii. Brak trashu. Wejście wymaga Key to the Focusing Iris (10) lub Heroic Key to the Focusing Iris (25), które wypadają z Sapphirona w Naxxramas.",
    tips = {
      "Brak trashu - sprawdź buffy, flaski i jedzenie przed rozmową z portalem, walka zaczyna się szybko.",
      "Faza 3 to walka na smokach: upewnij się przed pullem, że każdy zna 5 umiejętności smoka.",
      "Przydziel obsługę Power Sparków w fazie 1 - buff ze sparka to duży boost dps i decyduje o achievemencie na 6 minut.",
      "Weź kilku melee, którzy w fazie 2 przejmą dyski po Nexus Lordach, i sporo rangedów.",
      "Najwięcej wipe'ów jest na Deep Breath w fazie 2 (stójcie w bańce) i na rotacji na smokach w fazie 3.",
    },
    trivia = {
      "Malygos the Spell-Weaver to Aspekt Magii i przywódca niebieskiego stada smoków. W WotLK prowadzi Nexus War przeciw śmiertelnym użytkownikom magii.",
      "W trakcie walki interweniuje Alexstrasza i daje raidowi czerwone smoki na ostatnią fazę.",
      "Klucze wejściowe wypadają z Sapphirona w Naxxramas - niebieskiego smoka, którego Arthas zabił i wskrzesił jako frost wyrma.",
      "Malygos oszalał dawno temu, gdy Deathwing zdradził Aspekty i niemal wybił niebieskie stado.",
    },
  },
  bosses = {
    {
      key = "malygos",
      npc = { 28859 },
      en = {
        name = "Malygos",
        keys = {
          "P1: tank faces Malygos away (Arcane Breath). Power Sparks fly to him - kill them UNDER Malygos so the raid gets the +damage buff, never let them reach him.",
          "P1 Vortex: the raid is spun in the air - only instants and HoTs work. Heal up right after landing.",
          "P2 (50%): kill Nexus Lords (melee then take their discs) and Scions of Eternity (ranged). On Deep Breath stand INSIDE the Arcane Overload bubble.",
          "P3: on drakes. 1 Flame Spike builds combo points, 2 Engulf in Flames spends them. Healers 3 Revivify / 4 Life Burst. 5 Flame Shield when Surge of Power hits you.",
          "P3: fly away from Static Field (purple zone) and keep the drake facing Malygos.",
        },
        tank = "P1: tank Malygos facing away from the raid (Arcane Breath) and move him so Power Sparks die under him - sparks spawn from the portals at the edge. After Vortex, regain aggro fast.\nP2: no boss tanking; help kill Nexus Lords (they hit hard, Haste buff), then grab a disc.\nP3: no tank role - use the DPS rotation on your drake and Flame Shield for Surge of Power.",
        heal = "P1: Arcane Breath and Arcane Storm hurt; during Vortex only instant heals and HoTs. Pre-HoT before Vortex.\nP2: stack in the Arcane Overload bubbles during Deep Breath, heal Scion Arcane Barrage damage.\nP3: on your drake use 3 Revivify (stacking HoT) and 4 Life Burst (AoE heal) on the drakes; drakes have energy, don't waste it. Surge of Power targets need Flame Shield.",
        dps = "P1: cleave Malygos, kill Power Sparks when they are next to him (stand in the spark pool for +damage). Stop DPS during Vortex except instants.\nP2: ranged on Scions of Eternity, melee on Nexus Lords, then use their dropped Hover Disks to reach Scions.\nP3: 1 Flame Spike to 5 combo points, then 2 Engulf in Flames to keep the DoT up; 5 Flame Shield when targeted by Surge of Power.",
        lead = "Assign 1-2 players (often a ranged + the tank moving the boss) to manage Power Sparks. Explain the drake bar before the pull: 1 Flame Spike, 2 Engulf in Flames, 3 Revivify, 4 Life Burst, 5 Flame Shield. In 25 decide who heals on drakes (4-5 players). Call 'BUBBLE' on every P2 Deep Breath and 'SHIELD' for Surge of Power in P3.",
        hard = "Achievements: You Don't Have An Eternity (kill Malygos in under 6 minutes), A Poke in the Eye (fewer than 9/21 players), Denyin' the Scion (killing blow on a Scion of Eternity while on a Hover Disk).\nFor the 6-minute kill: perfect Power Spark use in P1 and fast adds in P2.",
        trivia = {
          "After Malygos dies the loot does not drop from his body - it appears in a chest called Alexstrasza's Gift.",
        },
      },
      pl = {
        name = "Malygos",
        keys = {
          "F1: tank odwraca Malygosa od raidu (Arcane Breath). Power Sparki lecą do niego - zabijajcie je POD Malygosem, żeby raid dostał buff, nie dajcie im dolecieć.",
          "F1 Vortex: raid wiruje w powietrzu - działają tylko instanty i HoTy. Leczcie zaraz po lądowaniu.",
          "F2 (50%): zabijcie Nexus Lordów (melee potem bierze ich dyski) i Scions of Eternity (rangedzi). Przy Deep Breath stójcie W bańce Arcane Overload.",
          "F3: na smokach. 1 Flame Spike buduje combo pointy, 2 Engulf in Flames je zużywa. Heale 3 Revivify / 4 Life Burst. 5 Flame Shield przy Surge of Power.",
          "F3: odlatujcie ze Static Field (fioletowa strefa) i trzymajcie smoka przodem do Malygosa.",
        },
        tank = "F1: tankuj Malygosa tyłem do raidu (Arcane Breath) i przesuwaj go tak, żeby Power Sparki ginęły pod nim - sparki pojawiają się z portali na krawędzi. Po Vortex szybko odzyskaj aggro.\nF2: nie ma bossa do tankowania; pomóż zabić Nexus Lordów (mocno biją, buff Haste), potem weź dysk.\nF3: brak roli tanka - rób rotację dps na smoku i używaj Flame Shield na Surge of Power.",
        heal = "F1: Arcane Breath i Arcane Storm bolą; w czasie Vortex tylko instanty i HoTy. Wrzuć HoTy przed Vortex.\nF2: stackujcie się w bańkach Arcane Overload przy Deep Breath, leczcie obrażenia od Arcane Barrage Scionów.\nF3: na smoku używaj 3 Revivify (stackujący się HoT) i 4 Life Burst (AoE heal) na smokach; smoki mają energię, nie marnuj jej. Cele Surge of Power potrzebują Flame Shield.",
        dps = "F1: bijcie Malygosa, zabijajcie Power Sparki, gdy są obok niego (stójcie w kałuży po sparku dla buffa). W czasie Vortex tylko instanty.\nF2: rangedzi na Scions of Eternity, melee na Nexus Lordów, potem na ich dyskach (Hover Disk) lecą do Scionów.\nF3: 1 Flame Spike do 5 combo pointów, potem 2 Engulf in Flames, żeby utrzymać DoT; 5 Flame Shield, gdy celuje w ciebie Surge of Power.",
        lead = "Przydziel 1-2 osoby (często ranged + tank przesuwający bossa) do Power Sparków. Przed pullem wytłumacz pasek smoka: 1 Flame Spike, 2 Engulf in Flames, 3 Revivify, 4 Life Burst, 5 Flame Shield. W 25 ustal, kto leczy na smokach (4-5 osób). Krzycz 'BAŃKA' przy każdym Deep Breath w F2 i 'SHIELD' przy Surge of Power w F3.",
        hard = "Achievementy: You Don't Have An Eternity (Malygos w mniej niż 6 minut), A Poke in the Eye (mniej niż 9/21 graczy), Denyin' the Scion (dobicie Scion of Eternity na Hover Disku).\nNa kill w 6 minut: idealne Power Sparki w F1 i szybkie addy w F2.",
        trivia = {
          "Po śmierci Malygosa loot nie wypada z ciała - pojawia się w skrzyni Alexstrasza's Gift.",
        },
      },
    },
  },
})
