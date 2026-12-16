-- RaidCompass data: Gnomeregan
local RC = RaidCompass

RC:RegisterInstance({
  key = "GNOMER",
  order = 114,
  cat = "classic_d",
  level = "29-38",
  maps = {},
  zones = { "Gnomeregan" },
  en = {
    name = "Gnomeregan",
    info = "5-player dungeon: the irradiated former gnome capital in western Dun Morogh. Big, multi-level and confusing; troggs, leper gnomes and robots. Final boss Mekgineer Thermaplugg.",
    tips = {
      "Quests: Gnogaine (Ozzie Togglevolt, Kharanos), Save Techbot, The Grand Betrayal (High Tinker Mekkatorque, kill Thermaplugg), Data Rescue (prismatic punch card), Essential Artificials, Rig Wars (Horde, Orgrimmar).",
      "Electrocutioner 6000 drops the Workshop Key - with it you can use the back entrance through the Clean Zone next time.",
      "Irradiated mobs and slimes cast Radiation; Mechano-tanks and Arcane Nullifiers hit hard - pull slowly and avoid the bombs of Dark Iron agents.",
      "Plan 2+ hours for a full clear and set a meeting point - it is easy to fall off the ramps and get lost.",
    },
    trivia = {
      "When troggs rose from below during the Third War, High Tinker Mekkatorque followed Sicco Thermaplugg's advice to flood the city with toxic radiation - killing most of the gnome population.",
      "Thermaplugg had secretly betrayed his people and stayed behind to rule the ruins; the survivors fled to Ironforge's Tinker Town.",
      "Gnomeregan was one of the largest dungeons at WoW's launch and its many ramps and levels made it infamous for wipes from falling and getting lost.",
    },
  },
  pl = {
    name = "Gnomeregan",
    info = "Loch dla 5 osób: napromieniowana dawna stolica gnomów w zachodnim Dun Morogh. Duży, wielopoziomowy i zagmatwany; troggi, gnomy-trędowaci i roboty. Ostatni boss Mekgineer Thermaplugg.",
    tips = {
      "Questy: Gnogaine (Ozzie Togglevolt, Kharanos), Save Techbot, The Grand Betrayal (High Tinker Mekkatorque, zabij Thermaplugga), Data Rescue (prismatic punch card), Essential Artificials, Rig Wars (Horda, Orgrimmar).",
      "Electrocutioner 6000 daje Workshop Key - z nim następnym razem można wejść tylnym wejściem przez Clean Zone.",
      "Napromieniowane moby i szlamy rzucają Radiation; Mechano-tanki i Arcane Nullifiery mocno biją - pullujcie powoli i unikajcie bomb agentów Dark Iron.",
      "Pełne przejście to 2+ godziny; ustalcie punkt zbiórki - łatwo spaść z rampy i się zgubić.",
    },
    trivia = {
      "Gdy podczas Trzeciej Wojny spod ziemi wyszły troggi, High Tinker Mekkatorque posłuchał rady Sicco Thermaplugga i zalał miasto toksycznym promieniowaniem - zginęła większość gnomów.",
      "Thermaplugg potajemnie zdradził swój lud i został, by rządzić ruinami; ocaleni uciekli do Tinker Town w Ironforge.",
      "Gnomeregan był jednym z największych lochów na premierę WoW, a jego rampy i poziomy słynęły z wipe'ów przez upadki i gubienie się.",
    },
  },
  bosses = {
    {
      key = "grubbis",
      npc = { 7361, 6215 },
      kill = { 7361 },
      en = {
        name = "Grubbis",
        keys = {
          "Optional event: talk to Emi Shortfuse - she blows up the tunnels while you defend her from trogg waves.",
          "After the waves Grubbis arrives with his basilisk Chomper - tank both, kill Grubbis.",
        },
        lead = "Optional. Only start the event with full mana; assign one player to protect Emi from troggs.",
      },
      pl = {
        name = "Grubbis",
        keys = {
          "Opcjonalny event: porozmawiaj z Emi Shortfuse - wysadza tunele, a wy bronicie jej przed falami troggów.",
          "Po falach przychodzi Grubbis z bazyliszkiem Chomperem - tank bierze oba, zabijcie Grubbisa.",
        },
        lead = "Opcjonalny. Zacznijcie event tylko z pełną maną; przydziel jedną osobę do obrony Emi przed troggami.",
      },
    },
    {
      key = "fallout",
      npc = { 7079 },
      en = {
        name = "Viscous Fallout",
        keys = {
          "Irradiated slime - Disarm and Corrosive Ooze; nature damage on the tank.",
          "Easy kill on the way down.",
        },
        lead = "Simple boss in the lower caverns. Don't fall from the ramp while fighting.",
      },
      pl = {
        name = "Viscous Fallout",
        keys = {
          "Napromieniowany szlam - Disarm i Corrosive Ooze; obrażenia nature na tanka.",
          "Łatwy, po drodze w dół.",
        },
        lead = "Prosty boss w dolnych jaskiniach. Nie spadnijcie z rampy podczas walki.",
      },
    },
    {
      key = "electrocutioner",
      npc = { 6235 },
      en = {
        name = "Electrocutioner 6000",
        keys = {
          "Robot with Chain Bolt (jumps between close players) and Shock - spread out.",
          "Drops the Workshop Key for the Clean Zone back door.",
        },
        lead = "Ranged and healer spread so Chain Bolt doesn't bounce through everyone.",
      },
      pl = {
        name = "Electrocutioner 6000",
        keys = {
          "Robot z Chain Bolt (skacze między bliskimi graczami) i Shock - rozstawcie się.",
          "Daje Workshop Key do tylnego wejścia przez Clean Zone.",
        },
        lead = "Rangedzi i healer rozstawieni, żeby Chain Bolt nie skakał po wszystkich.",
      },
    },
    {
      key = "pummeler",
      npc = { 6229 },
      en = {
        name = "Crowd Pummeler 9-60",
        keys = {
          "Robot in the arena - Crowd Pummel knocks back everyone in melee range.",
          "Ranged and healer stay far; melee step back in fast.",
        },
        lead = "Clear the arena edges first. Drops the Pummeler mace, popular with leveling warriors and paladins.",
      },
      pl = {
        name = "Crowd Pummeler 9-60",
        keys = {
          "Robot na arenie - Crowd Pummel odrzuca wszystkich w zasięgu melee.",
          "Rangedzi i healer daleko; melee szybko wracają.",
        },
        lead = "Najpierw wyczyść brzegi areny. Daje młot Pummeler, popularny u levelujących wojowników i paladynów.",
      },
    },
    {
      key = "ambassador",
      npc = { 6228 },
      en = {
        name = "Dark Iron Ambassador",
        keys = {
          "Rare spawn - fire caster who summons a fire elemental; interrupt and kill the elemental.",
          "Not always present.",
        },
        lead = "Optional rare. Worth killing if seen.",
      },
      pl = {
        name = "Dark Iron Ambassador",
        keys = {
          "Rzadki spawn - caster ognia przyzywający żywiołaka ognia; przerywajcie i zabijcie żywiołaka.",
          "Nie zawsze jest.",
        },
        lead = "Opcjonalny rzadki boss. Warto zabić, jeśli się pojawi.",
      },
    },
    {
      key = "thermaplugg",
      npc = { 7800 },
      en = {
        name = "Mekgineer Thermaplugg",
        keys = {
          "Faces on the walls open and release Walking Bombs - press the button under each active face to stop them.",
          "Assign one or two players to the buttons; bombs explode on contact for big damage.",
          "Knock Away on the tank - tank, fight with your back to a wall.",
        },
        lead = "Assign button pressers before the pull (rogue/hunter are great). Kill him for The Grand Betrayal.",
        trivia = { "Thermaplugg was the advisor whose plan irradiated Gnomeregan; he now pilots a giant mech in its ruins." },
      },
      pl = {
        name = "Mekgineer Thermaplugg",
        keys = {
          "Twarze na ścianach otwierają się i wypuszczają Walking Bomby - naciśnijcie przycisk pod aktywną twarzą, by je zatrzymać.",
          "Przydziel 1-2 osoby do przycisków; bomby wybuchają przy kontakcie i mocno bolą.",
          "Knock Away na tanka - tank, walcz plecami do ściany.",
        },
        lead = "Przed pullem przydziel osoby do przycisków (rogue/hunter świetnie się nadają). Zabijcie go do The Grand Betrayal.",
        trivia = { "Thermaplugg był doradcą, którego plan napromieniował Gnomeregan; teraz steruje wielkim mechem w jego ruinach." },
      },
    },
  },
})
