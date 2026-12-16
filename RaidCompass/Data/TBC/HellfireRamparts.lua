-- RaidCompass data: Hellfire Ramparts
local RC = RaidCompass

RC:RegisterInstance({
  key = "RAMPS",
  order = 300,
  cat = "tbc_d",
  level = "60-62",
  maps = {},
  zones = { "Hellfire Ramparts" },
  en = {
    name = "Hellfire Ramparts",
    info = "5-player dungeon of Hellfire Citadel in Hellfire Peninsula. Entrance on the outer wall of the citadel. Three bosses, the first Outland dungeon for most players.",
    tips = {
      "Short dungeon: Gargolmar, Omor and the Vazruden + Nazan event on the top of the wall. A full run takes 20-30 minutes.",
      "Fel orc packs often contain healers and casters - kill or crowd-control them first.",
      "Pick up the quests in Honor Hold / Thrallmar first (e.g. 'Weaken the Ramparts') - they reward good blues.",
      "Heroic needs the Flamewrought Key (Revered with Honor Hold or Thrallmar).",
    },
    trivia = {
      "Hellfire Citadel was the headquarters of the Horde during the First and Second War. The fel orcs inside were bred from Magtheridon's blood.",
      "The citadel has four wings: Hellfire Ramparts, The Blood Furnace, The Shattered Halls and Magtheridon's Lair.",
      "Vazruden the Herald rides a fel-corrupted drake called Nazan - the first 'dragon' many players killed in Outland.",
      "Ramparts sits right next to the Dark Portal, so it was the first dungeon of the Burning Crusade for most of the player base in January 2007.",
    },
  },
  pl = {
    name = "Hellfire Ramparts",
    info = "Loch 5-osobowy w Hellfire Citadel na Hellfire Peninsula. Wejście na zewnętrznym murze cytadeli. Trzech bossów, dla większości graczy pierwszy loch w Outland.",
    tips = {
      "Krótki loch: Gargolmar, Omor i event z Vazrudenem i Nazanem na szczycie muru. Cały przebieg to 20-30 minut.",
      "W grupach fel orków bywają healerzy i casterzy - zabijajcie ich pierwszych albo dajcie CC.",
      "Weź wcześniej questy w Honor Hold / Thrallmar (np. 'Weaken the Ramparts') - dają dobre niebieskie przedmioty.",
      "Heroic wymaga Flamewrought Key (Revered u Honor Hold lub Thrallmar).",
    },
    trivia = {
      "Hellfire Citadel była kwaterą główną Hordy w Pierwszej i Drugiej Wojnie. Fel orki w środku powstały z krwi Magtheridona.",
      "Cytadela ma cztery skrzydła: Hellfire Ramparts, The Blood Furnace, The Shattered Halls i Magtheridon's Lair.",
      "Vazruden the Herald dosiada skażonego smoka Nazana - dla wielu graczy pierwszy zabity 'smok' w Outland.",
      "Ramparts leży tuż obok Dark Portal, więc w styczniu 2007 był to pierwszy loch Burning Crusade dla większości graczy.",
    },
  },
  bosses = {
    {
      key = "gargolmar",
      npc = { 17306 },
      en = {
        name = "Watchkeeper Gargolmar",
        keys = {
          "He calls two Hellfire Watchers (healers) - interrupt or kill them first, otherwise they heal him to full.",
          "Mortal Wound stacks on the tank and reduces healing - tank may need a cooldown at high stacks.",
          "Surge: he charges a far-away player and knocks nearby people back. Do not stand at the edge of the wall.",
        },
        lead = "Pull him away from the edge, kill the two Watchers first (mark them), then burn Gargolmar.",
        hard = "Heroic: Mortal Wound hits harder and he gains Retaliation at low health - melee stop attacking from the front while it is up.",
      },
      pl = {
        name = "Watchkeeper Gargolmar",
        keys = {
          "Przywołuje dwóch Hellfire Watcherów (healerzy) - przerywajcie albo zabijcie ich pierwszych, bo wyleczą go do pełna.",
          "Mortal Wound kumuluje się na tanku i obniża leczenie - przy wielu stackach tank może potrzebować cooldownu.",
          "Surge: szarżuje na daleko stojącego gracza i odrzuca osoby obok. Nie stójcie przy krawędzi muru.",
        },
        lead = "Odciągnij go od krawędzi, najpierw zabijcie obu Watcherów (oznacz ich), potem Gargolmar.",
        hard = "Heroic: Mortal Wound bije mocniej, a przy niskim HP włącza Retaliation - melee przestaje bić od przodu, gdy jest aktywne.",
      },
    },
    {
      key = "omor",
      npc = { 17308 },
      en = {
        name = "Omor the Unscarred",
        keys = {
          "Fiendish Hounds spawn during the fight - kill them (they drain mana) or let the tank pick them up.",
          "Treacherous Aura / Bane of Treachery on a player: that player runs away from the group until it fades.",
          "Shadow Whip lifts a player into the air - healers top them up. At 20% he shields himself: keep the damage going.",
        },
        lead = "Fight him on his platform with ranged spread out. Call out the player with the aura so they move away.",
        hard = "Heroic: the aura (Bane of Treachery) deals heavy damage to everyone near the target - spread wide.",
      },
      pl = {
        name = "Omor the Unscarred",
        keys = {
          "W trakcie walki pojawiają się Fiendish Houndy - zabijcie je (palą manę) albo niech tank je weźmie.",
          "Treacherous Aura / Bane of Treachery na graczu: ta osoba odbiega od grupy, dopóki nie spadnie.",
          "Shadow Whip podnosi gracza w powietrze - healerzy go doleczają. Na 20% osłania się tarczą: dalej bijcie.",
        },
        lead = "Walczcie na jego platformie, rangedzi rozstawieni. Wołaj gracza z aurą, żeby się odsunął.",
        hard = "Heroic: aura (Bane of Treachery) mocno bije wszystkich obok celu - rozstawcie się szeroko.",
      },
    },
    {
      key = "vazruden",
      npc = { 17537, 17536, 17307 },
      kill = { 17537, 17536 },
      killAll = true,
      en = {
        name = "Vazruden & Nazan",
        keys = {
          "Clear the sentries on the platform - this starts the event. Nazan circles above and drops Liquid Fire: move out of the fire.",
          "Vazruden lands first - tank him in the middle of the platform, away from fire patches.",
          "Nazan lands when Vazruden gets low - pick her up and face her away from the group (Cone of Fire).",
          "Both must die. The Reinforced Fel Iron Chest with loot appears afterwards.",
        },
        lead = "Burn Vazruden while dodging fire, then switch to Nazan as soon as she lands. Healers watch fire damage on melee.",
        hard = "Heroic: Nazan uses Bellowing Roar (fear) once on the ground - Fear Ward or Tremor Totem on the tank helps.",
        trivia = { "Vazruden and Nazan are a two-part encounter: the Herald on the drake first only bombards you, the real fight starts when they come down." },
      },
      pl = {
        name = "Vazruden & Nazan",
        keys = {
          "Wyczyśćcie strażników na platformie - to zaczyna event. Nazan krąży nad wami i zrzuca Liquid Fire: wychodźcie z ognia.",
          "Najpierw ląduje Vazruden - tank trzyma go na środku platformy, z dala od ognia.",
          "Nazan ląduje, gdy Vazruden ma mało HP - tank ją bierze i odwraca od grupy (Cone of Fire).",
          "Oboje muszą zginąć. Potem pojawia się skrzynia Reinforced Fel Iron Chest z lootem.",
        },
        lead = "Bijcie Vazrudena, unikając ognia, i przejdźcie na Nazan, gdy tylko wyląduje. Healerzy pilnują obrażeń od ognia na melee.",
        hard = "Heroic: Nazan na ziemi używa Bellowing Roar (strach) - Fear Ward albo Tremor Totem na tanku pomaga.",
        trivia = { "Vazruden i Nazan to walka dwuetapowa: Herald na smoku najpierw tylko was ostrzeliwuje, prawdziwa walka zaczyna się, gdy zejdą na ziemię." },
      },
    },
  },
})
