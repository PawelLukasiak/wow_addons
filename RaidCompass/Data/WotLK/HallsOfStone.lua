-- RaidCompass data: Halls of Stone
local RC = RaidCompass

RC:RegisterInstance({
  key = "HOS",
  order = 514,
  cat = "wotlk_d",
  level = "77-79",
  maps = { "Ulduar77" },
  zones = { "Halls of Stone" },
  en = {
    name = "Halls of Stone",
    info = "5-player dungeon in Ulduar, The Storm Peaks. Bosses: Krystallus, Maiden of Grief, the Tribunal of Ages escort event with Brann Bronzebeard, and Sjonnir the Ironshaper.",
    tips = {
      "Talk to Brann Bronzebeard after Maiden of Grief; he walks to the Tribunal and starts the event - protect him there.",
      "Krystallus and Maiden of Grief can be done in either order.",
      "Dark Rune trash packs hit hard - use crowd control on the casters and Protectors.",
    },
    trivia = {
      "Halls of Stone and Halls of Lightning are the two 5-player wings of the titan city Ulduar.",
      "At the Tribunal of Ages Brann learns about the titans and the Curse of Flesh, proof that dwarves descend from the stone earthen.",
      "Sjonnir the Ironshaper is an iron dwarf, a servant of Loken and Yogg-Saron.",
      "Brann Bronzebeard is the brother of King Magni and Muradin; he continues his research in the Ulduar raid.",
    },
  },
  pl = {
    name = "Halls of Stone",
    info = "Loch na 5 osób w Ulduar, The Storm Peaks. Bossowie: Krystallus, Maiden of Grief, eskorta Tribunal of Ages z Brannem Bronzebeardem i Sjonnir the Ironshaper.",
    tips = {
      "Po Maiden of Grief porozmawiaj z Brannem Bronzebeardem; idzie do Tribunalu i zaczyna event - chrońcie go tam.",
      "Krystallusa i Maiden of Grief można zrobić w dowolnej kolejności.",
      "Paczki Dark Rune mocno biją - kontrolujcie casterów i Protectorów.",
    },
    trivia = {
      "Halls of Stone i Halls of Lightning to dwa 5-osobowe skrzydła tytańskiego miasta Ulduar.",
      "Przy Tribunal of Ages Brann poznaje historię tytanów i Curse of Flesh - dowód, że krasnoludy pochodzą od kamiennych earthenów.",
      "Sjonnir the Ironshaper to iron dwarf, sługa Lokena i Yogg-Sarona.",
      "Brann Bronzebeard to brat króla Magniego i Muradina; kontynuuje badania w raidzie Ulduar.",
    },
  },
  bosses = {
    {
      key = "krystallus",
      npc = { 27977 },
      en = {
        name = "Krystallus",
        keys = {
          "Ground Slam pulls everyone in, then Shatter hits players near each other - SPREAD OUT right after the slam.",
          "Boulder Toss on random players; Ground Spike under a player - move.",
          "Stomp hits nearby - healers keep the group up.",
        },
        lead = "Spread the group before the pull and call 'spread!' after every Ground Slam.",
      },
      pl = {
        name = "Krystallus",
        keys = {
          "Ground Slam ściąga wszystkich do środka, potem Shatter bije graczy stojących blisko siebie - ROZBIEGNIJCIE SIĘ zaraz po slamie.",
          "Boulder Toss na losowych graczy; Ground Spike pod graczem - ruszajcie się.",
          "Stomp bije w pobliżu - healerzy trzymają grupę.",
        },
        lead = "Rozstaw grupę przed pullem i wołaj 'rozbiec się!' po każdym Ground Slam.",
      },
    },
    {
      key = "maiden",
      npc = { 27975 },
      en = {
        name = "Maiden of Grief",
        keys = {
          "Storm of Grief: a dark cloud on the floor - move out.",
          "Shock of Sorrow stuns everyone and hits hard - healers pre-heal, PvP trinkets help.",
          "Partning Sorrow drains mana; Pillar of Woe hits the tank and those behind.",
        },
        lead = "Short fight - burst her down. Use Heroism/Bloodlust here on heroic.",
        hard = "Achievement 'Good Grief': kill Maiden of Grief on heroic in 1 minute or less.",
      },
      pl = {
        name = "Maiden of Grief",
        keys = {
          "Storm of Grief: ciemna chmura na podłodze - wychodźcie.",
          "Shock of Sorrow ogłusza wszystkich i mocno bije - healerzy leczą z wyprzedzeniem, trinkety PvP pomagają.",
          "Partning Sorrow wysysa manę; Pillar of Woe bije tanka i stojących za nim.",
        },
        lead = "Krótka walka - zbijcie ją burstem. Na heroicu użyjcie tu Heroism/Bloodlust.",
        hard = "Achievement 'Good Grief': zabij Maiden of Grief na heroicu w minutę lub mniej.",
      },
    },
    {
      key = "tribunal",
      npc = { 28070 },
      kill = {},
      en = {
        name = "Tribunal of Ages",
        keys = {
          "Escort event: Brann works on the console while waves of Dark Rune adds attack him - keep them off Brann.",
          "The stone faces (Kaddrak, Marnak, Abedneum) shoot beams and Searing Gaze - move out of the purple/red zones.",
          "Survive until Brann finishes; the Tribunal Chest appears at the end.",
        },
        lead = "Tank grabs every add wave; DPS kill Dark Rune Elementalists first. Mark this one done manually.",
        hard = "Achievement 'Brann Spankin' New': complete the Tribunal on heroic without Brann taking any damage.",
      },
      pl = {
        name = "Tribunal of Ages",
        keys = {
          "Eskorta: Brann pracuje przy konsoli, a fale addów Dark Rune go atakują - trzymajcie je z dala od Branna.",
          "Kamienne twarze (Kaddrak, Marnak, Abedneum) strzelają promieniami i Searing Gaze - wychodźcie z fioletowych/czerwonych stref.",
          "Przetrwajcie, aż Brann skończy; na końcu pojawia się Tribunal Chest.",
        },
        lead = "Tank łapie każdą falę addów; DPS najpierw Dark Rune Elementalistów. Zaliczenie ręczne.",
        hard = "Achievement 'Brann Spankin' New': ukończ Tribunal na heroicu bez żadnych obrażeń u Branna.",
      },
    },
    {
      key = "sjonnir",
      npc = { 27978 },
      en = {
        name = "Sjonnir the Ironshaper",
        keys = {
          "Lightning Ring, Static Charge and Chain Lightning - spread out a bit.",
          "Malformed Oozes come from the pipes and merge into Iron Sludges - kill them.",
          "Lightning Shield damages melee attackers - healers watch the melee.",
        },
        lead = "Assign an AoE player to the oozes and keep the tank in the middle of the room, away from the pipes.",
        hard = "Achievement 'Abuse the Ooze': kill Sjonnir on heroic after killing 5 Iron Sludges.",
      },
      pl = {
        name = "Sjonnir the Ironshaper",
        keys = {
          "Lightning Ring, Static Charge i Chain Lightning - trochę się rozproszcie.",
          "Malformed Oozes wychodzą z rur i łączą się w Iron Sludges - zabijajcie je.",
          "Lightning Shield rani atakujących wręcz - healerzy pilnują melee.",
        },
        lead = "Przydziel gracza z AoE na szlamy, a tank trzyma bossa na środku sali, z dala od rur.",
        hard = "Achievement 'Abuse the Ooze': zabij Sjonnira na heroicu po zabiciu 5 Iron Sludges.",
      },
    },
  },
})
