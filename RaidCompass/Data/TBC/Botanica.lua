-- RaidCompass data: The Botanica
local RC = RaidCompass

RC:RegisterInstance({
  key = "BOT",
  order = 320,
  cat = "tbc_d",
  level = "70",
  maps = {},
  zones = { "The Botanica" },
  en = {
    name = "The Botanica",
    info = "5-player dungeon of Tempest Keep in Netherstorm - a giant greenhouse full of blood elves and mutated plants. Five bosses, long linear run.",
    tips = {
      "Blood elf packs include healers and Bloodwarder Protectors - crowd-control and interrupt. Plant packs are easier.",
      "Herbalists can gather a lot of herbs inside; there is plenty of tree trash to AoE.",
      "Warp Splinter drops the Bottom Shard of the Arcatraz Key - needed (with the Mechanar shard) for the Key to the Arcatraz quest.",
      "Heroic needs the Warpforged Key (Revered with The Sha'tar).",
    },
    trivia = {
      "The Botanica was a naaru biodome holding plants from many worlds; the blood elves use it for arcane and fel experiments.",
      "Warp Splinter is a mutated ancient protector warped by the elves' experiments.",
      "Laj's colour shows which school of magic he is currently immune to - one of the first 'read the boss colour' mechanics in a dungeon.",
    },
  },
  pl = {
    name = "The Botanica",
    info = "Loch 5-osobowy w Tempest Keep w Netherstorm - gigantyczna szklarnia pełna krwawych elfów i zmutowanych roślin. Pięciu bossów, długi liniowy przebieg.",
    tips = {
      "W grupach krwawych elfów są healerzy i Bloodwarder Protectory - CC i przerwania. Grupy roślin są łatwiejsze.",
      "Zielarze zbiorą w środku sporo ziół; jest też dużo drzewiastego trashu do AoE.",
      "Warp Splinter dropi Bottom Shard of the Arcatraz Key - potrzebny (razem z częścią z Mechanar) do questu na Key to the Arcatraz.",
      "Heroic wymaga Warpforged Key (Revered u The Sha'tar).",
    },
    trivia = {
      "Botanica była biokopułą naaru z roślinami z wielu światów; krwawe elfy prowadzą tu eksperymenty z magią arcane i fel.",
      "Warp Splinter to zmutowany pradawny obrońca, wypaczony przez eksperymenty elfów.",
      "Kolor Laja pokazuje, na którą szkołę magii jest akurat odporny - jedna z pierwszych mechanik 'patrz na kolor bossa' w lochu.",
    },
  },
  bosses = {
    {
      key = "sarannis",
      npc = { 17976 },
      en = {
        name = "Commander Sarannis",
        keys = {
          "Arcane Resonance stacks on the tank, Arcane Devastation consumes the stacks for big damage - heal the tank up.",
          "At about 50% she calls Bloodwarder reinforcements - tank picks them up, kill the healer first.",
        },
        lead = "Save AoE and crowd-control for the reinforcements.",
      },
      pl = {
        name = "Commander Sarannis",
        keys = {
          "Arcane Resonance kumuluje się na tanku, Arcane Devastation zużywa stacki i mocno bije - leczcie tanka.",
          "Około 50% wzywa posiłki Bloodwarder - tank je zbiera, najpierw zabijcie healera.",
        },
        lead = "AoE i CC zostawcie na posiłki.",
      },
    },
    {
      key = "freywinn",
      npc = { 17975 },
      en = {
        name = "High Botanist Freywinn",
        keys = {
          "He plants seedlings (white, green, red, blue) - AoE them down.",
          "Tree Form: he channels Tranquility, protected by three Frayers - kill the Frayers to end it.",
        },
        lead = "During Tree Form switch everyone to the Frayers. Otherwise burn the boss and AoE seedlings.",
      },
      pl = {
        name = "High Botanist Freywinn",
        keys = {
          "Sadzi sadzonki (białe, zielone, czerwone, niebieskie) - wybijcie je AoE.",
          "Tree Form: channeluje Tranquility, chroniony przez trzy Frayery - zabijcie Frayery, żeby to przerwać.",
        },
        lead = "Podczas Tree Form wszyscy przechodzą na Frayery. Poza tym bijcie bossa i AoE na sadzonki.",
      },
    },
    {
      key = "thorngrin",
      npc = { 17978 },
      en = {
        name = "Thorngrin the Tender",
        keys = {
          "Sacrifice roots a random player and drains their life to heal him - heal that player hard.",
          "Hellfire hits everyone around him. He enrages at 50% and 20%.",
        },
        lead = "Healers focus the sacrificed player. Cooldowns at the enrages.",
      },
      pl = {
        name = "Thorngrin the Tender",
        keys = {
          "Sacrifice unieruchamia losowego gracza i wysysa mu życie, lecząc bossa - mocno leczcie tę osobę.",
          "Hellfire bije wszystkich wokół. Wpada w szał na 50% i 20%.",
        },
        lead = "Healerzy skupiają się na poświęcanym graczu. Cooldowny przy szałach.",
      },
    },
    {
      key = "laj",
      npc = { 17980 },
      en = {
        name = "Laj",
        keys = {
          "He changes colour and becomes immune to one school of magic - casters switch spells or wait.",
          "He summons Thorn Lashers and Thorn Flayers - tank or AoE them. Allergic Reaction lowers the tank's stats.",
        },
        lead = "Tank him away from the adds' spawn points. Melee is reliable since he never becomes immune to physical damage.",
      },
      pl = {
        name = "Laj",
        keys = {
          "Zmienia kolor i staje się odporny na jedną szkołę magii - casterzy zmieniają czary albo czekają.",
          "Przywołuje Thorn Lashery i Thorn Flayery - tank albo AoE. Allergic Reaction osłabia tanka.",
        },
        lead = "Tank trzyma go z dala od miejsc pojawiania się addów. Melee jest pewne, bo nie bywa odporny na obrażenia fizyczne.",
      },
    },
    {
      key = "warpsplinter",
      npc = { 17977 },
      en = {
        name = "Warp Splinter",
        keys = {
          "He summons Saplings that walk to him and heal him - kill, root or slow them before they arrive.",
          "War Stomp stuns everyone near him, Arcane Volley hits the group.",
        },
        lead = "Assign AoE or crowd-control on the Saplings, the rest burns the boss.",
      },
      pl = {
        name = "Warp Splinter",
        keys = {
          "Przywołuje Saplingi, które idą do niego i go leczą - zabijcie, unieruchomcie albo spowolnijcie je po drodze.",
          "War Stomp ogłusza wszystkich obok, Arcane Volley bije grupę.",
        },
        lead = "Przydziel AoE albo CC na Saplingi, reszta bije bossa.",
      },
    },
  },
})
