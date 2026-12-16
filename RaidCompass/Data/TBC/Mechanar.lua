-- RaidCompass data: The Mechanar
local RC = RaidCompass

RC:RegisterInstance({
  key = "MECH",
  order = 318,
  cat = "tbc_d",
  level = "69-70",
  maps = {},
  zones = { "The Mechanar" },
  en = {
    name = "The Mechanar",
    info = "5-player dungeon of Tempest Keep in Netherstorm. Five bosses: two Gatewatchers, Capacitus, Sepethrea and Pathaleon. Short and popular for heroics.",
    tips = {
      "Two Gatewatchers guard the way - each has a cache/loot and is a mini-boss before the elevator.",
      "The bridge before Pathaleon spawns several waves of mobs - stay on the bridge and AoE them together.",
      "Pathaleon drops the Top Shard of the Arcatraz Key - needed (with the Botanica shard) for the Key to the Arcatraz quest.",
      "Heroic needs the Warpforged Key (Revered with The Sha'tar).",
    },
    trivia = {
      "Tempest Keep is a naaru vessel that Kael'thas Sunstrider seized; its satellites are The Eye, The Mechanar, The Botanica and The Arcatraz.",
      "The Mechanar is the engineering wing where the blood elves try to understand and control the naaru technology.",
      "Pathaleon the Calculator returns later as a hologram in the Isle of Quel'Danas story, still plotting for Kael'thas.",
    },
  },
  pl = {
    name = "The Mechanar",
    info = "Loch 5-osobowy w Tempest Keep w Netherstorm. Pięciu bossów: dwóch Gatewatcherów, Capacitus, Sepethrea i Pathaleon. Krótki i popularny na heroicach.",
    tips = {
      "Drogi strzegą dwaj Gatewatcherzy - każdy to mini-boss z lootem przed windą.",
      "Na moście przed Pathaleonem pojawia się kilka fal mobów - zostańcie na moście i bijcie je razem AoE.",
      "Pathaleon dropi Top Shard of the Arcatraz Key - potrzebny (razem z częścią z Botanica) do questu na Key to the Arcatraz.",
      "Heroic wymaga Warpforged Key (Revered u The Sha'tar).",
    },
    trivia = {
      "Tempest Keep to statek naaru przejęty przez Kael'thasa Sunstridera; jego satelity to The Eye, The Mechanar, The Botanica i The Arcatraz.",
      "Mechanar to skrzydło inżynieryjne, gdzie krwawe elfy próbują zrozumieć i kontrolować technologię naaru.",
      "Pathaleon the Calculator wraca później jako hologram w historii Isle of Quel'Danas, wciąż knując dla Kael'thasa.",
    },
  },
  bosses = {
    {
      key = "gyrokill",
      npc = { 19218 },
      en = {
        name = "Gatewatcher Gyro-Kill",
        keys = {
          "Saw Blade hits the tank and a random player. Shadow Power boosts his damage - tank may need a cooldown.",
          "Stream of Machine Fluid lowers armor - healers watch the tank.",
        },
        lead = "Tank-and-spank. Clear the packs around first.",
      },
      pl = {
        name = "Gatewatcher Gyro-Kill",
        keys = {
          "Saw Blade bije tanka i losowego gracza. Shadow Power zwiększa jego obrażenia - tank może potrzebować cooldownu.",
          "Stream of Machine Fluid obniża pancerz - healerzy pilnują tanka.",
        },
        lead = "Tank-and-spank. Najpierw wyczyśćcie grupy wokół.",
      },
    },
    {
      key = "ironhand",
      npc = { 19710 },
      en = {
        name = "Gatewatcher Iron-Hand",
        keys = {
          "Jackhammer: he spins and hits everyone in melee - melee and tank step out when he starts casting.",
          "Hammer Punch knocks the tank, Stream of Machine Fluid lowers armor.",
        },
        lead = "Call 'out' on Jackhammer. Ranged can keep attacking.",
      },
      pl = {
        name = "Gatewatcher Iron-Hand",
        keys = {
          "Jackhammer: kręci się i bije wszystkich w melee - melee i tank wychodzą, gdy zaczyna castować.",
          "Hammer Punch uderza tanka, Stream of Machine Fluid obniża pancerz.",
        },
        lead = "Wołaj 'wyjść' przy Jackhammer. Rangedzi mogą dalej bić.",
      },
    },
    {
      key = "capacitus",
      npc = { 19219 },
      en = {
        name = "Mechano-Lord Capacitus",
        keys = {
          "Reflective Magic Shield / Reflective Damage Shield: stop the matching damage type while it is up (casters / melee).",
          "Nether Charge bombs walk around and explode - move away from them.",
        },
        lead = "Call the shield type. Spread out so bombs only hit one player.",
        hard = "Heroic: Polarity Shift gives everyone a + or - charge - stand with your own sign, never next to the opposite one.",
      },
      pl = {
        name = "Mechano-Lord Capacitus",
        keys = {
          "Reflective Magic Shield / Reflective Damage Shield: przestańcie zadawać dany typ obrażeń, dopóki trwa (casterzy / melee).",
          "Nether Charge to bomby, które chodzą i wybuchają - odsuwajcie się od nich.",
        },
        lead = "Wołaj typ tarczy. Rozstawcie się, żeby bomby trafiały tylko jedną osobę.",
        hard = "Heroic: Polarity Shift daje każdemu ładunek + lub - - stańcie przy swoim znaku, nigdy obok przeciwnego.",
      },
    },
    {
      key = "sepethrea",
      npc = { 19221 },
      en = {
        name = "Nethermancer Sepethrea",
        keys = {
          "She summons Raging Flames that chase random players and leave fire trails - kite them, do not try to tank them.",
          "Dragon's Breath disorients players in front, Frost Attack slows the tank.",
        },
        lead = "Burn Sepethrea - the flames vanish when she dies. Everyone kites flames away from the group.",
      },
      pl = {
        name = "Nethermancer Sepethrea",
        keys = {
          "Przywołuje Raging Flames, które gonią losowych graczy i zostawiają ogień - uciekajcie, nie próbujcie ich tankować.",
          "Dragon's Breath dezorientuje osoby przed nią, Frost Attack spowalnia tanka.",
        },
        lead = "Bijcie Sepethreę - płomienie znikają po jej śmierci. Każdy odciąga płomienie od grupy.",
      },
    },
    {
      key = "pathaleon",
      npc = { 19220 },
      en = {
        name = "Pathaleon the Calculator",
        keys = {
          "He summons Nether Wraiths that explode on death - kill them away from the group.",
          "Domination mind-controls a player, Arcane Torrent silences, Mana Tap drains casters.",
          "At 20% he enrages and the wraiths vanish - burn him.",
        },
        lead = "Burn the boss; AoE wraiths when they stack up. Crowd-control mind-controlled players.",
      },
      pl = {
        name = "Pathaleon the Calculator",
        keys = {
          "Przywołuje Nether Wraithy, które wybuchają po śmierci - zabijajcie je z dala od grupy.",
          "Domination przejmuje kontrolę nad graczem, Arcane Torrent wycisza, Mana Tap drenuje casterów.",
          "Na 20% wpada w szał, a wraithy znikają - dobijcie go.",
        },
        lead = "Bijcie bossa; AoE na wraithy, gdy się zbiorą. Dajcie CC opanowanym graczom.",
      },
    },
  },
})
