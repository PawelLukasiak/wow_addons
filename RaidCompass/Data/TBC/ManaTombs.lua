-- RaidCompass data: Mana-Tombs
local RC = RaidCompass

RC:RegisterInstance({
  key = "MT",
  order = 308,
  cat = "tbc_d",
  level = "64-66",
  maps = {},
  zones = { "Mana-Tombs" },
  en = {
    name = "Mana-Tombs",
    info = "5-player dungeon of Auchindoun in the Bone Wastes of Terokkar Forest. Three bosses, plus Yor in heroic mode.",
    tips = {
      "Ethereal packs include casters and shields - interrupt, crowd-control, kill healers and mana-burners first.",
      "Get the Consortium quests at the entrance - Mana-Tombs is the main Consortium dungeon.",
      "Shaffar's room has many ethereal packs - clear them before pulling him.",
      "Heroic needs the Auchenai Key (Revered with Lower City). Yor is heroic-only.",
    },
    trivia = {
      "Auchindoun was the sacred burial ground of the draenei. The Shadow Council's ritual to summon Murmur blew it apart and created the Bone Wastes.",
      "Nexus-Prince Shaffar leads a rival band of ethereals looting the tombs, in open competition with the Consortium.",
      "The ethereals are beings of energy wrapped in bandages - their homeworld K'aresh was ravaged by Dimensius.",
    },
  },
  pl = {
    name = "Mana-Tombs",
    info = "Loch 5-osobowy w Auchindoun, w Bone Wastes w Terokkar Forest. Trzech bossów, w trybie heroic także Yor.",
    tips = {
      "W grupach etherealów są casterzy i tarcze - przerywajcie, dawajcie CC, najpierw healerzy i mana-burnerzy.",
      "Weźcie questy Consortium przy wejściu - Mana-Tombs to główny loch Consortium.",
      "W sali Shaffara jest wiele grup etherealów - wyczyśćcie je przed pullem bossa.",
      "Heroic wymaga Auchenai Key (Revered u Lower City). Yor jest tylko w heroicu.",
    },
    trivia = {
      "Auchindoun było świętym cmentarzem draenei. Rytuał Shadow Council przywołujący Murmura rozsadził je i utworzył Bone Wastes.",
      "Nexus-Prince Shaffar prowadzi konkurencyjny kartel etherealów, który plądruje grobowce wbrew Consortium.",
      "Ethereale to istoty z energii owinięte bandażami - ich ojczysty świat K'aresh zniszczył Dimensius.",
    },
  },
  bosses = {
    {
      key = "pandemonius",
      npc = { 18341 },
      en = {
        name = "Pandemonius",
        keys = {
          "Void Blast: a series of shadow bolts on random players - healers watch the targets.",
          "Dark Shell reflects spells - casters STOP casting while the shell is up.",
        },
        lead = "Call 'stop casting' on Dark Shell. Melee can keep attacking.",
      },
      pl = {
        name = "Pandemonius",
        keys = {
          "Void Blast: seria shadow boltów w losowych graczy - healerzy pilnują celów.",
          "Dark Shell odbija czary - casterzy PRZESTAJĄ castować, dopóki tarcza jest aktywna.",
        },
        lead = "Wołaj 'stop cast' przy Dark Shell. Melee może dalej bić.",
      },
    },
    {
      key = "tavarok",
      npc = { 18343 },
      en = {
        name = "Tavarok",
        keys = {
          "Earthquake stuns the group, Crystal Prison encases a random player for a few seconds.",
          "Arcing Smash hits in front - only the tank stands in front of him.",
        },
        lead = "Simple fight - keep the tank healed through stuns.",
      },
      pl = {
        name = "Tavarok",
        keys = {
          "Earthquake ogłusza grupę, Crystal Prison zamyka losowego gracza w krysztale na kilka sekund.",
          "Arcing Smash bije do przodu - przed nim stoi tylko tank.",
        },
        lead = "Prosta walka - utrzymajcie tanka przy życiu podczas ogłuszeń.",
      },
    },
    {
      key = "shaffar",
      npc = { 18344 },
      en = {
        name = "Nexus-Prince Shaffar",
        keys = {
          "He summons Ethereal Beacons that turn into Ethereal Apprentices - kill beacons immediately.",
          "Frost Nova then Blink - the tank must run back to him; casters watch Fireball and Frostbolt damage.",
        },
        lead = "Assign AoE or one DPS to beacons. Clear the ethereal packs in his room before pulling.",
        hard = "Heroic: beacons spawn faster - AoE classes are very valuable here.",
      },
      pl = {
        name = "Nexus-Prince Shaffar",
        keys = {
          "Przywołuje Ethereal Beacony, które zmieniają się w Ethereal Apprentice - zabijajcie beacony od razu.",
          "Frost Nova, potem Blink - tank musi do niego dobiec; casterzy uważają na Fireball i Frostbolt.",
        },
        lead = "Przydziel AoE albo jednego DPS do beaconów. Wyczyśćcie grupy etherealów w sali przed pullem.",
        hard = "Heroic: beacony pojawiają się szybciej - klasy z AoE są tu bardzo cenne.",
      },
    },
    {
      key = "yor",
      npc = { 22930 },
      en = {
        name = "Yor",
        keys = {
          "Heroic only: released from a stasis chamber - needs a key from the Consortium quest line.",
          "Double Breath hits in front, Stomp knocks the group back - tank faces him away, others on the sides.",
        },
        lead = "Optional heroic boss - ask the group if somebody has the key before the run.",
      },
      pl = {
        name = "Yor",
        keys = {
          "Tylko heroic: uwalniany z komory stazy - potrzebny klucz z łańcucha questów Consortium.",
          "Double Breath bije do przodu, Stomp odrzuca grupę - tank odwraca go, reszta z boków.",
        },
        lead = "Opcjonalny boss heroic - przed wejściem zapytaj, czy ktoś ma klucz.",
      },
    },
  },
})
