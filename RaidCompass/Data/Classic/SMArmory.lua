-- RaidCompass data: Scarlet Monastery - Armory
local RC = RaidCompass

RC:RegisterInstance({
  key = "SMARM",
  order = 120,
  cat = "classic_d",
  level = "32-42",
  maps = {},
  zones = { "Scarlet Monastery" },
  en = {
    name = "Scarlet Monastery: Armory",
    info = "Third wing of the Scarlet Monastery (Tirisfal Glades). All four wings report the zone 'Scarlet Monastery', so pick the wing manually if detection shows the wrong one. One boss: Herod, the Scarlet Champion.",
    tips = {
      "The door needs the Scarlet Key from the Library (or a rogue to pick the lock).",
      "Packs of Scarlet soldiers, defenders and trainees in the halls and courtyard - pull one group at a time, they hit hard for the level.",
      "Herod drops several popular leveling weapons and armor (Ravager axe, Herod's Shoulder, Scarlet Leggings set pieces).",
    },
    trivia = {
      "Herod trains the Crusade's soldiers in the Armory's great hall; his yells 'Blades of Light!' and 'Ah, I've been waiting for a real challenge!' are classic WoW sounds.",
      "The Armory supplies the whole Scarlet Crusade, which is why its halls are filled with training dummies and weapon racks.",
      "The Scarlet Leggings, Gauntlets, Boots and Chestpiece found across the monastery form the Chain of the Scarlet Crusade set.",
    },
  },
  pl = {
    name = "Scarlet Monastery: Armory",
    info = "Trzecie skrzydło Scarlet Monastery (Tirisfal Glades). Wszystkie cztery skrzydła mają strefę 'Scarlet Monastery', więc jeśli wykrywanie pokaże złe skrzydło, wybierz je ręcznie. Jeden boss: Herod, Szkarłatny Czempion.",
    tips = {
      "Drzwi wymagają Scarlet Key z Library (albo rogue z wytrychem).",
      "Grupy żołnierzy, obrońców i rekrutów w korytarzach i na dziedzińcu - pullujcie po jednej grupie, mocno biją jak na swój poziom.",
      "Z Heroda wypada kilka popularnych broni i zbroi do levelowania (topór Ravager, Herod's Shoulder, części zestawu Scarlet).",
    },
    trivia = {
      "Herod szkoli żołnierzy Krucjaty w wielkiej sali Zbrojowni; jego okrzyki 'Blades of Light!' i 'Ah, I've been waiting for a real challenge!' to klasyczne dźwięki WoW.",
      "Zbrojownia zaopatruje całą Szkarłatną Krucjatę, dlatego w jej salach stoją manekiny treningowe i stojaki z bronią.",
      "Scarlet Leggings, Gauntlets, Boots i Chestpiece zdobywane w klasztorze tworzą zestaw Chain of the Scarlet Crusade.",
    },
  },
  bosses = {
    {
      key = "herod",
      npc = { 3975 },
      en = {
        name = "Herod",
        keys = {
          "Whirlwind ('Blades of Light!') - melee and healer get OUT of range until it ends.",
          "Enrages at low health and hits much harder - save cooldowns and burn him.",
          "After he dies about 20 Scarlet Trainees rush in - stay together and AoE them, or run to the door.",
        },
        lead = "Clear his hall first. Warn about Whirlwind and the trainees wave before the pull; healer stands at max range.",
        trivia = { "Herod's Shoulder and the Ravager axe made him one of the most farmed bosses of vanilla leveling." },
      },
      pl = {
        name = "Herod",
        keys = {
          "Whirlwind ('Blades of Light!') - melee i healer WYCHODZĄ z zasięgu, aż się skończy.",
          "Przy niskim HP wpada w szał i bije dużo mocniej - zostawcie cooldowny i palcie go.",
          "Po jego śmierci wbiega ok. 20 Scarlet Trainees - trzymajcie się razem i AoE, albo uciekajcie do drzwi.",
        },
        lead = "Najpierw wyczyść jego salę. Przed pullem ostrzeż o Whirlwind i fali rekrutów; healer na maksymalnym dystansie.",
        trivia = { "Herod's Shoulder i topór Ravager sprawiły, że był jednym z najczęściej farmionych bossów levelowania w klasyku." },
      },
    },
  },
})
