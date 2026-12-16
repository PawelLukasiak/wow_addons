-- RaidCompass data: Trial of the Champion
local RC = RaidCompass

RC:RegisterInstance({
  key = "TOC5",
  order = 524,
  cat = "wotlk_d",
  level = "80",
  maps = { "TheArgentColiseum" },
  zones = { "Trial of the Champion" },
  en = {
    name = "Trial of the Champion",
    info = "5-player dungeon in the Crusaders' Coliseum at the Argent Tournament Grounds, Icecrown. Three encounters: the Grand Champions (joust + melee), an Argent Champion (Eadric the Pure or Argent Confessor Paletress) and The Black Knight.",
    tips = {
      "Grab an Argent mount at the start of the arena before talking to the herald - the first part is a mounted joust (Thrust, Shield-Breaker, Charge, keep 3 stacks of Defend).",
      "The champions and the Argent Champion are random each run; the Black Knight is always last.",
      "No trash between bosses - only short arena events, so the run is fast. Recover mana between encounters.",
    },
    trivia = {
      "The Argent Tournament was organised by Tirion Fordring to find champions for the assault on Icecrown Citadel.",
      "The Black Knight is a Scourge agent; players defeat him in the Argent Tournament quest chain, and the Lich King raises him again for this ambush.",
      "Argent Confessor Paletress summons memories of famous foes from the past, like Hogger, Edwin VanCleef or Illidan.",
      "The Grand Champions you face are from the opposite faction's side of the tournament.",
    },
  },
  pl = {
    name = "Trial of the Champion",
    info = "Loch na 5 osób w Crusaders' Coliseum na Argent Tournament Grounds w Icecrown. Trzy walki: Grand Champions (joust + walka pieszo), Argent Champion (Eadric the Pure albo Argent Confessor Paletress) i The Black Knight.",
    tips = {
      "Przed rozmową z heroldem weźcie wierzchowca Argent przy wejściu na arenę - pierwsza część to joust konno (Thrust, Shield-Breaker, Charge, trzymajcie 3 stacki Defend).",
      "Championowie i Argent Champion są losowi w każdym runie; Black Knight jest zawsze ostatni.",
      "Brak trashu między bossami - tylko krótkie eventy na arenie, więc run jest szybki. Odnawiajcie manę między walkami.",
    },
    trivia = {
      "Argent Tournament zorganizował Tirion Fordring, by znaleźć championów do ataku na Icecrown Citadel.",
      "Black Knight to agent Plagi; gracze pokonują go w questach Argent Tournament, a Lich King wskrzesza go na tę zasadzkę.",
      "Argent Confessor Paletress przywołuje wspomnienia słynnych dawnych wrogów, np. Hoggera, Edwina VanCleefa czy Illidana.",
      "Grand Champions, z którymi walczycie, pochodzą z drużyny przeciwnej frakcji w turnieju.",
    },
  },
  bosses = {
    {
      key = "champions",
      npc = { 34705, 34702, 34701, 34657, 34703, 35572, 35569, 35571, 35570, 35617 },
      kill = {},
      en = {
        name = "Grand Champions",
        keys = {
          "Phase 1 (mounted): beat the champions' escorts and the champions in a joust - Shield-Breaker, then Charge; keep Defend at 3 stacks.",
          "Phase 2 (on foot): three random champions - Warrior, Mage, Shaman, Hunter, Rogue. Kill the Shaman first (heals), interrupt Mage Polymorph/Fireball.",
          "Hunter: Multi-Shot and Lightning Arrows - spread. Rogue: Poison Bottle and Fan of Knives. Warrior: Bladestorm - melee step out.",
        },
        lead = "Pick a kill order at once (Shaman > Mage > others) and mark it. Champions surrender at 0 - mark this done manually.",
      },
      pl = {
        name = "Grand Champions",
        keys = {
          "Faza 1 (konno): pokonajcie eskortę i championów w joust - Shield-Breaker, potem Charge; trzymajcie Defend na 3 stackach.",
          "Faza 2 (pieszo): trzech losowych championów - Warrior, Mage, Shaman, Hunter, Rogue. Najpierw Shaman (leczy), przerywajcie Polymorph/Fireball maga.",
          "Hunter: Multi-Shot i Lightning Arrows - rozproszcie się. Rogue: Poison Bottle i Fan of Knives. Warrior: Bladestorm - melee wychodzą.",
        },
        lead = "Od razu ustal kolejność (Shaman > Mage > reszta) i oznacz cele. Championowie poddają się na 0 - zalicz ręcznie.",
      },
    },
    {
      key = "eadric",
      npc = { 35119 },
      kill = {},
      en = {
        name = "Eadric the Pure",
        keys = {
          "Random Argent Champion (or Paletress). First kill the three groups of Argent Lightwielders, Monks and Priestesses.",
          "Radiance: turn your back to him when he casts it or you are blinded.",
          "Hammer of the Righteous: when he stuns you with Hammer of Justice, pick up the hammer and throw it back at him.",
        },
        lead = "Call 'turn away!' on Radiance. He surrenders at low health - mark done manually.",
        hard = "Achievement 'The Faceroller': kill Eadric on heroic with his own hammer (the final blow by the thrown hammer).",
      },
      pl = {
        name = "Eadric the Pure",
        keys = {
          "Losowy Argent Champion (albo Paletress). Najpierw zabijcie trzy grupy Argent Lightwielders, Monks i Priestesses.",
          "Radiance: odwróćcie się plecami, gdy to castuje, inaczej oślepnięcie.",
          "Hammer of the Righteous: gdy ogłuszy cię Hammer of Justice, podnieś młot i rzuć nim w niego z powrotem.",
        },
        lead = "Wołaj 'odwrócić się!' przy Radiance. Poddaje się przy niskim HP - zalicz ręcznie.",
        hard = "Achievement 'The Faceroller': zabij Eadrica na heroicu jego własnym młotem (ostatni cios rzuconym młotem).",
      },
    },
    {
      key = "paletress",
      npc = { 34928 },
      kill = {},
      en = {
        name = "Argent Confessor Paletress",
        keys = {
          "Random Argent Champion (or Eadric). Holy Fire and Smite on players; she casts Renew on herself - interrupt or dispel.",
          "At 50% she shields herself (Reflective Shield) and summons a Memory of a past boss - kill the Memory to drop the shield.",
          "Memory abilities: Old Wounds, Shadows of the Past, Waking Nightmare - healers be ready.",
        },
        lead = "All DPS swap to the Memory at 50%; casters avoid hitting her through the Reflective Shield. Mark done manually when she yields.",
      },
      pl = {
        name = "Argent Confessor Paletress",
        keys = {
          "Losowy Argent Champion (albo Eadric). Holy Fire i Smite na graczy; rzuca na siebie Renew - przerywajcie albo dispelujcie.",
          "Na 50% osłania się (Reflective Shield) i przyzywa Memory dawnego bossa - zabijcie Memory, żeby zdjąć tarczę.",
          "Umiejętności Memory: Old Wounds, Shadows of the Past, Waking Nightmare - healerzy w gotowości.",
        },
        lead = "Na 50% wszyscy DPS na Memory; casterzy nie biją jej przez Reflective Shield. Gdy się podda, zalicz ręcznie.",
      },
    },
    {
      key = "blackknight",
      npc = { 35451 },
      en = {
        name = "The Black Knight",
        keys = {
          "Three phases: living (with a risen ghoul - kill it), skeletal, then ghost. He resurrects twice.",
          "Phase 2: Army of the Dead summons ghouls that explode - move away from them. Desecration on the floor - move.",
          "Phase 3 (ghost): Death's Bite AoE pulses on the whole group - healers save cooldowns for the last phase.",
        },
        lead = "Tell the group there are three phases; save Heroism/Bloodlust for phase 3.",
        hard = "Achievement 'I've Had Worse': kill the Black Knight on heroic without anyone being hit by an exploding ghoul.",
        trivia = { "In his intro he kills the tournament herald and raises him as the ghoul you fight in phase 1." },
      },
      pl = {
        name = "The Black Knight",
        keys = {
          "Trzy fazy: żywy (z wskrzeszonym ghulem - zabijcie go), szkielet, a potem duch. Wskrzesza się dwa razy.",
          "Faza 2: Army of the Dead przyzywa ghule, które wybuchają - odsuńcie się. Desecration na podłodze - ruszajcie się.",
          "Faza 3 (duch): Death's Bite pulsuje AoE na całą grupę - healerzy zostawiają cooldowny na ostatnią fazę.",
        },
        lead = "Powiedz grupie, że są trzy fazy; Heroism/Bloodlust na fazę 3.",
        hard = "Achievement 'I've Had Worse': zabij Black Knighta na heroicu tak, by nikt nie oberwał od wybuchającego ghula.",
        trivia = { "W intro zabija herolda turnieju i wskrzesza go jako ghula, z którym walczycie w fazie 1." },
      },
    },
  },
})
