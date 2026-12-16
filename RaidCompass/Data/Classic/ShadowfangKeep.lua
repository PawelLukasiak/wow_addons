-- RaidCompass data: Shadowfang Keep
local RC = RaidCompass

RC:RegisterInstance({
  key = "SFK",
  order = 106,
  cat = "classic_d",
  level = "22-30",
  maps = {},
  zones = { "Shadowfang Keep" },
  en = {
    name = "Shadowfang Keep",
    info = "5-player dungeon in Silverpine Forest, south of Pyrewood Village. A haunted castle full of worgen and undead; final boss Archmage Arugal at the top of the tower.",
    tips = {
      "Horde quests: Deathstalkers in Shadowfang (High Executor Hadrec), The Book of Ur (Keeper Bel'dugur, Undercity), Arugal Must Die (Dalar Dawnweaver). Alliance: The Test of Righteousness (paladins) and The Orb of Soran'ruk (warlocks).",
      "Kill Rethilgore in the cellar, then talk to the freed prisoner (Sorcerer Ashcrombe for Alliance, Deathstalker Adamant for Horde) - he opens the courtyard door.",
      "Worgen packs are dense; Shadowfang Moonwalkers and Darkweavers hit hard - pull one pack at a time.",
      "The tower stairs have many patrols: watch behind you and don't chain-pull.",
    },
    trivia = {
      "Archmage Arugal of Dalaran summoned the worgen from another realm to fight the Scourge for the kingdom of Gilneas, but the beasts turned on everyone.",
      "The worgen slaughtered Baron Silverlaine and his people; Arugal went mad, took the keep and called the worgen his children.",
      "Shadowfang Keep was one of the original dungeons at WoW's launch and the setting of the worgen storyline that later led to the Gilneas expansion zone.",
    },
  },
  pl = {
    name = "Shadowfang Keep",
    info = "Loch dla 5 osób w Silverpine Forest, na południe od Pyrewood Village. Nawiedzony zamek pełen worgenów i nieumarłych; ostatni boss Archmage Arugal na szczycie wieży.",
    tips = {
      "Questy Hordy: Deathstalkers in Shadowfang (High Executor Hadrec), The Book of Ur (Keeper Bel'dugur, Undercity), Arugal Must Die (Dalar Dawnweaver). Przymierze: The Test of Righteousness (paladyni) i The Orb of Soran'ruk (warlocki).",
      "Zabij Rethilgore'a w piwnicy i porozmawiaj z uwolnionym więźniem (Sorcerer Ashcrombe dla Przymierza, Deathstalker Adamant dla Hordy) - otworzy drzwi na dziedziniec.",
      "Grupy worgenów stoją gęsto; Shadowfang Moonwalkery i Darkweavery mocno biją - pullujcie jedną grupę naraz.",
      "Na schodach wieży jest wiele patroli: patrzcie za siebie i nie pullujcie łańcuchowo.",
    },
    trivia = {
      "Archmage Arugal z Dalaranu przywołał worgeny z innego wymiaru, by walczyły ze Scourge dla królestwa Gilneas, ale bestie zwróciły się przeciw wszystkim.",
      "Worgeny wymordowały barona Silverlaine'a i jego ludzi; Arugal oszalał, zajął zamek i nazywał worgeny swoimi dziećmi.",
      "Shadowfang Keep był jednym z lochów od premiery WoW i początkiem wątku worgenów, który później doprowadził do strefy Gilneas.",
    },
  },
  bosses = {
    {
      key = "rethilgore",
      npc = { 3914 },
      en = {
        name = "Rethilgore",
        keys = {
          "Worgen jailer in the cellar - Soul Drain hits the tank, otherwise simple.",
          "After he dies talk to the prisoner to open the courtyard door.",
        },
        lead = "Must-kill: without the freed prisoner the door to the rest of the keep stays shut.",
      },
      pl = {
        name = "Rethilgore",
        keys = {
          "Worgen strażnik więzienia w piwnicy - Soul Drain na tanka, poza tym prosty.",
          "Po jego śmierci porozmawiajcie z więźniem, by otworzyć drzwi na dziedziniec.",
        },
        lead = "Obowiązkowy: bez uwolnionego więźnia drzwi do reszty zamku pozostaną zamknięte.",
      },
    },
    {
      key = "razorclaw",
      npc = { 3886 },
      en = {
        name = "Razorclaw the Butcher",
        keys = {
          "Worgen butcher in the kitchen - Butcher Drain heals him, Cleave on the tank's front.",
          "Only the tank in front; quick fight.",
        },
        lead = "Easy boss. Clear the dining hall first.",
      },
      pl = {
        name = "Razorclaw the Butcher",
        keys = {
          "Worgen rzeźnik w kuchni - Butcher Drain go leczy, Cleave przed sobą.",
          "Przed nim tylko tank; szybka walka.",
        },
        lead = "Łatwy boss. Najpierw wyczyśćcie jadalnię.",
      },
    },
    {
      key = "silverlaine",
      npc = { 3887 },
      en = {
        name = "Baron Silverlaine",
        keys = {
          "Ghost of the former lord - Veil of Shadow reduces healing on the tank, dispel it (curse).",
          "Easy tank-and-spank otherwise.",
        },
        lead = "Mages and druids should remove the curse so the healer isn't starved.",
      },
      pl = {
        name = "Baron Silverlaine",
        keys = {
          "Duch dawnego pana zamku - Veil of Shadow zmniejsza leczenie na tanku, zdejmijcie klątwę.",
          "Poza tym prosta walka.",
        },
        lead = "Magowie i druidzi niech zdejmują klątwę, żeby healer nadążał.",
      },
    },
    {
      key = "springvale",
      npc = { 4278 },
      en = {
        name = "Commander Springvale",
        keys = {
          "Undead paladin: heals himself (Holy Light) and uses Divine Shield - interrupt the heals.",
          "Comes with guards; kill or CC them first.",
        },
        lead = "Assign interrupts on Holy Light. Burn him after his bubble ends.",
      },
      pl = {
        name = "Commander Springvale",
        keys = {
          "Nieumarły paladyn: leczy się (Holy Light) i używa Divine Shield - przerywajcie leczenie.",
          "Ma strażników; najpierw ich zabijcie lub kontrolujcie.",
        },
        lead = "Przydziel przerwania na Holy Light. Palcie go po zakończeniu bańki.",
      },
    },
    {
      key = "odo",
      npc = { 4279 },
      en = {
        name = "Odo the Blindwatcher",
        keys = {
          "Blind worgen on the ramparts - Howling Rage makes him hit harder as he loses health.",
          "Kill him quickly; don't let it drag on.",
        },
        lead = "Fight where you stand, not near the next pack. Save cooldowns for the end of the fight.",
      },
      pl = {
        name = "Odo the Blindwatcher",
        keys = {
          "Ślepy worgen na blankach - Howling Rage sprawia, że bije mocniej, gdy traci HP.",
          "Zabijcie go szybko, nie przeciągajcie.",
        },
        lead = "Walczcie tam, gdzie stoicie, nie przy następnej grupie. Zostawcie cooldowny na koniec walki.",
      },
    },
    {
      key = "fenrus",
      npc = { 4274 },
      en = {
        name = "Fenrus the Devourer",
        keys = {
          "Huge wolf with Toxic Saliva (poison) - cure poison on the tank.",
          "After his death Arugal's voice summons Wolf Master Nandos nearby.",
        },
        lead = "Healer should have mana for two fights in a row - Nandos and his wolves come soon after.",
      },
      pl = {
        name = "Fenrus the Devourer",
        keys = {
          "Wielki wilk z Toxic Saliva (trucizna) - zdejmujcie truciznę z tanka.",
          "Po jego śmierci głos Arugala przyzywa Wolf Mastera Nandosa w pobliżu.",
        },
        lead = "Healer powinien mieć manę na dwie walki z rzędu - Nandos z wilkami przychodzi zaraz potem.",
      },
    },
    {
      key = "nandos",
      npc = { 3927 },
      en = {
        name = "Wolf Master Nandos",
        keys = {
          "Comes with several Lupine Horror / Bleak Worg wolves - AoE or tank all of them.",
          "Kill the wolves first if the healer struggles, then Nandos.",
        },
        lead = "Pull him back to a cleared area. AoE classes can shine here.",
      },
      pl = {
        name = "Wolf Master Nandos",
        keys = {
          "Przychodzi z kilkoma wilkami (Lupine Horror / Bleak Worg) - AoE albo tank bierze wszystkie.",
          "Jeśli healer nie daje rady, najpierw wilki, potem Nandos.",
        },
        lead = "Ściągnij go na wyczyszczony teren. Klasy z AoE mogą tu zabłysnąć.",
      },
    },
    {
      key = "arugal",
      npc = { 4275 },
      en = {
        name = "Archmage Arugal",
        keys = {
          "Teleports (Shadow Port) to ledges around the room - ranged keep damaging, melee chase him.",
          "Arugal's Curse turns a player into a worgen that attacks allies - remove curse or CC.",
          "Void Bolt hits hard; Thundershock hits everyone close.",
        },
        lead = "Spread a little and have curse removal ready. Kill him for Arugal Must Die (Horde) and the final loot.",
      },
      pl = {
        name = "Archmage Arugal",
        keys = {
          "Teleportuje się (Shadow Port) na półki wokół sali - rangedzi biją dalej, melee go gonią.",
          "Arugal's Curse zmienia gracza w worgena atakującego swoich - zdejmijcie klątwę albo CC.",
          "Void Bolt mocno bije; Thundershock trafia wszystkich obok.",
        },
        lead = "Trochę się rozstawcie i miejcie gotowe zdejmowanie klątw. Zabijcie go do Arugal Must Die (Horda) i po finałowy łup.",
      },
    },
  },
})
