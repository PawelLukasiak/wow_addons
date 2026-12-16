-- RaidCompass data: Gruul's Lair
local RC = RaidCompass

RC:RegisterInstance({
  key = "GRUUL",
  order = 401,
  cat = "tbc_r",
  level = "70",
  maps = {},
  zones = { "Gruul's Lair" },
  en = {
    name = "Gruul's Lair",
    info = "25-player raid in Blade's Edge Mountains (north of Bladespire Hold). Two bosses: the High King Maulgar council and Gruul the Dragonkiller.",
    tips = {
      "At level 80 a few players clear it in minutes - but Gruul's Ground Slam + Shatter still punishes players standing together. Spread out.",
      "At 70 the Maulgar council needs 5 tanks of different types: warriors, a mage for Krosh, a warlock for Olm, a hunter/feral for Kiggler.",
      "Clear the trash between bosses carefully: Lair Brutes charge and the Gronn-Priests heal.",
      "Gruul has a soft enrage (Growth) - DPS must be good enough to kill him before stacks get out of hand.",
    },
    trivia = {
      "Gruul the Dragonkiller earned his name by slaying dragons; dragon skeletons are impaled across Blade's Edge and in his lair.",
      "Gruul is the father of several gronn in Outland, including Grulloc and Maggoc, and the ogres of Blade's Edge serve him.",
      "Gruul's Lair and Magtheridon's Lair were the first 25-player raids of TBC and were often run together in one night.",
      "The ogres of Gruul's court keep a gronn as their overlord; Maulgar crowned himself High King and guards the way to Gruul.",
    },
  },
  pl = {
    name = "Gruul's Lair",
    info = "Raid na 25 osób w Blade's Edge Mountains (na północ od Bladespire Hold). Dwóch bossów: rada High King Maulgara i Gruul the Dragonkiller.",
    tips = {
      "Na 80 poziomie kilka osób czyści go w kilka minut - ale Ground Slam + Shatter Gruula nadal karze osoby stojące razem. Rozstawcie się.",
      "Na 70 rada Maulgara wymaga 5 tanków różnego typu: warriorzy, mag na Krosha, warlock na Olma, hunter/feral na Kigglera.",
      "Ostrożnie z trashem między bossami: Lair Brute szarżują, a Gronn-Priesty leczą.",
      "Gruul ma miękki enrage (Growth) - DPS musi zabić go, zanim stacki wymkną się spod kontroli.",
    },
    trivia = {
      "Gruul the Dragonkiller zdobył przydomek, zabijając smoki; ich szkielety wiszą na kolcach w całym Blade's Edge i w jego leżu.",
      "Gruul jest ojcem kilku gronnów w Outlandzie, m.in. Grulloca i Maggoca, a ogry z Blade's Edge mu służą.",
      "Gruul's Lair i Magtheridon's Lair to pierwsze raidy na 25 osób w TBC; często robiono je razem jednego wieczoru.",
      "Ogry z dworu Gruula uznają gronna za władcę; Maulgar ogłosił się Wysokim Królem i strzeże drogi do Gruula.",
    },
  },
  bosses = {
    {
      key = "maulgar",
      npc = { 18831, 18832, 18834, 18835, 18836 },
      kill = { 18831, 18832, 18834, 18835, 18836 },
      killAll = true,
      en = {
        name = "High King Maulgar",
        keys = {
          "Kill order: Blindeye the Seer (interrupt Prayer of Healing) > Olm the Summoner > Kiggler the Crazed > Krosh Firehand > Maulgar.",
          "Krosh: a mage tanks him with Spellsteal on his Spell Shield, far away from the raid (Blast Wave).",
          "Olm: a warlock tanks him; banish or fear his Felhunters. Kiggler: hunter or ranged tank, he knocks back and polymorphs.",
          "Maulgar: warrior tank, Whirlwind - melee step out; at 50% he fears (Intimidating Roar) and charges random players.",
        },
        tank = "Maulgar: warrior/paladin tank in a corner, Whirlwind every ~1 minute - tank stays, melee runs out. Krosh: mage tank spellsteals Spell Shield. Olm: warlock tank (Death Coil). Kiggler: hunter or moonkin kites, he knocks back.",
        heal = "Assign one healer group per tank. Krosh's Greater Fireball hits hard on the mage tank. Maulgar's Arcing Smash hurts the tank; at 50% fear - keep the tank stable.",
        dps = "Follow the kill order, all on Blindeye first and interrupt his Prayer of Healing / Heal. Never AoE near crowd-controlled targets. Stay out of Krosh's Blast Wave.",
        lead = "Mark each council member and assign a tank + healer to each. 'Interrupt Blindeye' is the first call. At 80 the council dies to AoE but stay off Maulgar's Whirlwind.",
        trivia = { "Maulgar's council members are the ogre lords of Gruul's court, each mimicking a player class: warrior, mage, warlock, shaman and priest." },
      },
      pl = {
        name = "High King Maulgar",
        keys = {
          "Kolejność: Blindeye the Seer (przerywać Prayer of Healing) > Olm the Summoner > Kiggler the Crazed > Krosh Firehand > Maulgar.",
          "Krosh: tankuje go mag, kradnąc Spell Shield (Spellsteal), daleko od raidu (Blast Wave).",
          "Olm: tankuje warlock; banish albo fear na jego Felhuntery. Kiggler: hunter lub ranged tank, odrzuca i zamienia w owce.",
          "Maulgar: tank warrior, Whirlwind - melee wychodzą; przy 50% straszy (Intimidating Roar) i szarżuje na losowe osoby.",
        },
        tank = "Maulgar: warrior/paladyn w rogu, Whirlwind co ok. minutę - tank stoi, melee wybiegają. Krosh: mag kradnie Spell Shield. Olm: warlock (Death Coil). Kiggler: hunter albo moonkin, odrzuca.",
        heal = "Przydziel grupę healerów do każdego tanka. Greater Fireball Krosha mocno bije maga-tanka. Arcing Smash Maulgara boli tanka; przy 50% fear - pilnuj tanka.",
        dps = "Trzymajcie się kolejności, wszyscy najpierw na Blindeye, przerywajcie Prayer of Healing / Heal. Żadnego AoE przy celach pod CC. Nie stójcie w Blast Wave Krosha.",
        lead = "Oznacz każdego członka rady i przydziel do niego tanka + healera. Pierwszy komunikat: 'przerywać Blindeye'. Na 80 rada pada od AoE, ale unikajcie Whirlwinda Maulgara.",
        trivia = { "Członkowie rady Maulgara to ogrzy władcy dworu Gruula, każdy naśladuje klasę gracza: warrior, mag, warlock, szaman i kapłan." },
      },
    },
    {
      key = "gruul",
      npc = { 19044 },
      en = {
        name = "Gruul the Dragonkiller",
        keys = {
          "Growth: Gruul gets bigger and deals 15% more damage every 30 seconds - a DPS race (soft enrage).",
          "Hurtful Strike hits the melee player with the 2nd-highest threat - an off-tank must stay second in melee range.",
          "Ground Slam pulls everyone close and stones them - then Shatter: everyone near you takes damage. Spread 15+ yards right away!",
          "Cave In: rocks fall on the ground - move out. Reverberation silences everyone for a few seconds.",
        },
        tank = "Main tank holds Gruul in the middle. 1-2 off-tanks stay second/third on threat in melee to take Hurtful Strike. After Ground Slam the tank must spread too.",
        heal = "Healers spread around the room in range of the tank. Reverberation silences you - top the tank before it. Shatter damage depends on distance between players.",
        dps = "After every Ground Slam spread immediately (before Shatter). Avoid Cave In. Don't pass the off-tank on threat - Hurtful Strike kills DPS.",
        lead = "Pre-assign spread positions around the room. Call 'SPREAD' on Ground Slam. At 80 Shatter can still kill clumped low-geared players - keep spreading even then.",
        trivia = { "Gruul drops Dragonspine Trophy, one of the strongest physical DPS trinkets of TBC." },
      },
      pl = {
        name = "Gruul the Dragonkiller",
        keys = {
          "Growth: co 30 sekund Gruul rośnie i zadaje o 15% więcej obrażeń - wyścig DPS (miękki enrage).",
          "Hurtful Strike trafia melee z drugim największym aggro - offtank musi być drugi na aggro w zasięgu melee.",
          "Ground Slam przyciąga wszystkich i zamienia w kamień - potem Shatter: każdy obok ciebie dostaje obrażenia. Od razu 15+ jardów odstępu!",
          "Cave In: kamienie spadają na ziemię - wychodźcie. Reverberation na kilka sekund wycisza wszystkich.",
        },
        tank = "Main tank trzyma Gruula na środku. 1-2 offtanki są drugie/trzecie na aggro w zasięgu melee, by brać Hurtful Strike. Po Ground Slam tank też się rozstawia.",
        heal = "Healerzy rozstawieni po sali w zasięgu tanka. Reverberation cię wycisza - napełnij tanka przed nim. Obrażenia Shatter zależą od odległości między graczami.",
        dps = "Po każdym Ground Slam natychmiast się rozstaw (przed Shatter). Unikaj Cave In. Nie przeskakuj offtanka na aggro - Hurtful Strike zabija DPS.",
        lead = "Wcześniej przydziel pozycje wokół sali. Ogłaszaj 'ROZSTAWIĆ SIĘ' na Ground Slam. Na 80 Shatter nadal może zabić słabiej ubranych stojących razem - rozstawiajcie się.",
        trivia = { "Z Gruula wypada Dragonspine Trophy, jeden z najmocniejszych trinketów dla fizycznych DPS w TBC." },
      },
    },
  },
})
