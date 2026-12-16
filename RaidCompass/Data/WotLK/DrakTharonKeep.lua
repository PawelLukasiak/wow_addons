-- RaidCompass data: Drak'Tharon Keep
local RC = RaidCompass

RC:RegisterInstance({
  key = "DTK",
  order = 508,
  cat = "wotlk_d",
  level = "74-76",
  maps = { "DrakTharonKeep" },
  zones = { "Drak'Tharon Keep" },
  en = {
    name = "Drak'Tharon Keep",
    info = "5-player dungeon on the border of Grizzly Hills and Zul'Drak (entrance in northern Grizzly Hills). Bosses: Trollgore, Novos the Summoner, King Dred and The Prophet Tharon'ja.",
    tips = {
      "Lots of undead trolls and ghouls - bring AoE and keep the healer out of corpse explosions.",
      "Novos needs four crystals broken: DPS kill the Crystal Handlers that come down the stairs.",
      "The raptor area before King Dred has many packs - pull slowly, they have bleeds and fears.",
    },
    trivia = {
      "Drak'Tharon Keep was a Drakkari troll fortress guarding the way into Zul'Drak; the Scourge took it over.",
      "The Prophet Tharon'ja betrayed his own people and sold the keep to the Scourge in exchange for power.",
      "Novos the Summoner is a troll who serves the Scourge as a necromancer; he cannot be hurt until his crystals are broken.",
    },
  },
  pl = {
    name = "Drak'Tharon Keep",
    info = "Loch na 5 osób na granicy Grizzly Hills i Zul'Drak (wejście w północnym Grizzly Hills). Bossowie: Trollgore, Novos the Summoner, King Dred i The Prophet Tharon'ja.",
    tips = {
      "Dużo nieumarłych trolli i ghuli - weźcie AoE i trzymajcie healera z dala od wybuchających zwłok.",
      "Novos wymaga rozbicia czterech kryształów: DPS zabijają Crystal Handlerów schodzących po schodach.",
      "Rejon raptorów przed King Dredem ma wiele paczek - pullujcie powoli, mają krwawienia i feary.",
    },
    trivia = {
      "Drak'Tharon Keep było fortecą trolli Drakkari strzegącą drogi do Zul'Drak; Plaga ją przejęła.",
      "The Prophet Tharon'ja zdradził swój lud i oddał twierdzę Pladze w zamian za moc.",
      "Novos the Summoner to troll służący Pladze jako nekromanta; nie można go zranić, dopóki jego kryształy nie zostaną rozbite.",
    },
  },
  bosses = {
    {
      key = "trollgore",
      npc = { 26630 },
      en = {
        name = "Trollgore",
        keys = {
          "Consume: he gains a stacking damage buff from the trolls dying around him - kill him quickly.",
          "Corpse Explode: troll corpses explode - move away from corpses.",
          "Infected Wound and Crush on the tank - healers watch the tank.",
        },
        lead = "A DPS race - the longer it lasts, the harder he hits. Use cooldowns early.",
        hard = "Achievement 'Consumption Junction': kill Trollgore on heroic before Consume reaches 10 stacks.",
      },
      pl = {
        name = "Trollgore",
        keys = {
          "Consume: dostaje kumulujący się buff do obrażeń od umierających wokół trolli - zabijcie go szybko.",
          "Corpse Explode: trupy trolli wybuchają - odejdźcie od trupów.",
          "Infected Wound i Crush na tanku - healerzy pilnują tanka.",
        },
        lead = "Wyścig DPS - im dłużej, tym mocniej bije. Używajcie cooldownów wcześnie.",
        hard = "Achievement 'Consumption Junction': zabij Trollgore'a na heroicu, zanim Consume osiągnie 10 stacków.",
      },
    },
    {
      key = "novos",
      npc = { 26631 },
      en = {
        name = "Novos the Summoner",
        keys = {
          "Phase 1: he is shielded by four crystals. Adds come down the stairs; kill the Crystal Handlers to break a crystal each.",
          "Tank picks up the adds at the bottom of the stairs; DPS focus Handlers.",
          "Phase 2: he casts Arcane Blast, Frostbolt, Blizzard, Wrath of Misery - interrupt and move out of Blizzard.",
        },
        lead = "Assign the tank to hold the adds and DPS to swap to each Crystal Handler as it appears.",
        hard = "Achievement 'Oh Novos!': kill Novos on heroic without letting any undead minion reach the floor - kill adds on the stairs.",
      },
      pl = {
        name = "Novos the Summoner",
        keys = {
          "Faza 1: osłaniają go cztery kryształy. Addy schodzą po schodach; każdy zabity Crystal Handler rozbija jeden kryształ.",
          "Tank zbiera addy na dole schodów; DPS skupiają się na Handlerach.",
          "Faza 2: castuje Arcane Blast, Frostbolt, Blizzard, Wrath of Misery - przerywajcie i wychodźcie z Blizzarda.",
        },
        lead = "Tank trzyma addy, DPS przełączają się na każdego Crystal Handlera, gdy się pojawi.",
        hard = "Achievement 'Oh Novos!': zabij Novosa na heroicu tak, żeby żaden nieumarły add nie dotarł na dół - zabijajcie je na schodach.",
      },
    },
    {
      key = "dred",
      npc = { 27483 },
      en = {
        name = "King Dred",
        keys = {
          "Bellowing Roar fears the group - Fear Ward / Tremor Totem.",
          "Grievous Bite: big bleed on the tank, heal it through. Mangling Slash and Piercing Slash hit hard.",
          "Raptor Call brings extra raptors - AoE or tank them.",
        },
        lead = "Pull him in a cleared area. Healers watch the bleed on the tank.",
        hard = "Achievement 'Better Off Dred': engage King Dred and kill 6 Drakkari raptors before killing him on heroic.",
      },
      pl = {
        name = "King Dred",
        keys = {
          "Bellowing Roar straszy grupę - Fear Ward / Tremor Totem.",
          "Grievous Bite: mocne krwawienie na tanku, trzeba je przeleczyć. Mangling Slash i Piercing Slash mocno biją.",
          "Raptor Call przywołuje dodatkowe raptory - AoE albo tank je bierze.",
        },
        lead = "Pulluj go w wyczyszczonym miejscu. Healerzy pilnują krwawienia na tanku.",
        hard = "Achievement 'Better Off Dred': rozpocznij walkę z King Dredem i zabij 6 raptorów Drakkari, zanim zabijesz jego (heroic).",
      },
    },
    {
      key = "tharonja",
      npc = { 26632 },
      en = {
        name = "The Prophet Tharon'ja",
        keys = {
          "Decay Flesh turns the whole party into skeletons with a new action bar - use it!",
          "Skeleton bar: Taunt (tank), Bone Armor (shield), Touch of Life (heal), Slaying Strike (damage).",
          "Return Flesh brings you back; Curse of Life, Shadow Volley and Rain of Fire in the normal phase - move out of fire.",
        },
        lead = "Explain the skeleton phase: tank presses Taunt, everyone uses Bone Armor and Touch of Life, then spams Slaying Strike.",
      },
      pl = {
        name = "The Prophet Tharon'ja",
        keys = {
          "Decay Flesh zamienia całą drużynę w szkielety z nowym paskiem akcji - używajcie go!",
          "Pasek szkieletu: Taunt (tank), Bone Armor (tarcza), Touch of Life (leczenie), Slaying Strike (obrażenia).",
          "Return Flesh przywraca ciało; Curse of Life, Shadow Volley i Rain of Fire w normalnej fazie - wychodźcie z ognia.",
        },
        lead = "Wyjaśnij fazę szkieletów: tank wciska Taunt, wszyscy używają Bone Armor i Touch of Life, potem spam Slaying Strike.",
      },
    },
  },
})
