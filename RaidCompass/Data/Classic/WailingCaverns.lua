-- RaidCompass data: Wailing Caverns
local RC = RaidCompass

RC:RegisterInstance({
  key = "WC",
  order = 102,
  cat = "classic_d",
  level = "17-24",
  maps = {},
  zones = { "Wailing Caverns" },
  en = {
    name = "Wailing Caverns",
    info = "5-player dungeon in the Northern Barrens, inside a cave under the Lushwater Oasis. Four Fanglords, several other bosses and the Naralex escort event at the end.",
    tips = {
      "The caves are a maze. Follow the right-hand path to the Fanglords and the Disciple of Naralex at the entrance hub; the inner pit leads to Mutanus.",
      "Quests: Leaders of the Fang (kill the four Fanglords, Nara Wildmane in Thunder Bluff), Serpentbloom (Apothecary Zamah) and Deviate Hides / Deviate Eradication (Nalpak and Ebru in the cave above the entrance).",
      "Druids of the Fang cast Sleep and heal - interrupt and kill them first. Deviate Stinglashers and Ravagers hit hard at this level.",
      "After all four Fanglords are dead, talk to the Disciple of Naralex at the start and protect him during the ritual to summon Mutanus.",
    },
    trivia = {
      "The night elf druid Naralex wanted to heal the Barrens through the Emerald Dream, but his dream turned into a nightmare that twisted the caves and their wildlife.",
      "His disciples, the Druids of the Fang, were corrupted by the Nightmare and now hunt their former master's allies.",
      "The name comes from the eerie wailing sound of wind blowing through the cave fissures.",
      "The rare Deviate Faerie Dragon in the caves is a nod to the corrupted fauna; Deviate Fish caught around the oasis are a famous cooking ingredient.",
    },
  },
  pl = {
    name = "Wailing Caverns",
    info = "Loch dla 5 osób w północnym Barrens, w jaskini pod oazą Lushwater. Czterech Fanglordów, kilku innych bossów i eskorta Naraleksa na końcu.",
    tips = {
      "Jaskinie to labirynt. Trzymaj się prawej ścieżki do Fanglordów; Disciple of Naralex stoi przy wejściu, a wewnętrzna kotlina prowadzi do Mutanusa.",
      "Questy: Leaders of the Fang (zabij czterech Fanglordów, Nara Wildmane w Thunder Bluff), Serpentbloom (Apothecary Zamah) oraz Deviate Hides / Deviate Eradication (Nalpak i Ebru w jaskini nad wejściem).",
      "Druids of the Fang rzucają Sleep i leczą - przerywajcie i zabijajcie ich pierwszych. Deviate Stinglashery i Ravagery mocno biją na tym poziomie.",
      "Po zabiciu czterech Fanglordów porozmawiaj z Disciple of Naralex na początku i broń go podczas rytuału, aby przywołać Mutanusa.",
    },
    trivia = {
      "Nocny elf druid Naralex chciał uzdrowić Barrens przez Szmaragdowy Sen, ale jego sen zamienił się w koszmar, który wypaczył jaskinie i ich faunę.",
      "Jego uczniowie, Druids of the Fang, ulegli Koszmarowi i teraz polują na sojuszników dawnego mistrza.",
      "Nazwa pochodzi od upiornego zawodzenia wiatru przechodzącego przez szczeliny jaskini.",
      "Rzadki Deviate Faerie Dragon to ukłon w stronę wypaczonej fauny; ryby Deviate Fish łowione przy oazie to słynny składnik kulinarny.",
    },
  },
  bosses = {
    {
      key = "anacondra",
      npc = { 3671 },
      en = {
        name = "Lady Anacondra",
        keys = {
          "Fanglord caster: Lightning Bolt, Healing Touch and Sleep - interrupt her heals.",
          "Pull her away from the nearby Druids of the Fang to avoid extra casters.",
        },
        lead = "First Fanglord on the way. Assign an interrupter (rogue Kick, warrior Pummel, shaman Earth Shock) to her Healing Touch.",
      },
      pl = {
        name = "Lady Anacondra",
        keys = {
          "Fanglord caster: Lightning Bolt, Healing Touch i Sleep - przerywajcie jej leczenie.",
          "Odciągnijcie ją od pobliskich Druids of the Fang, żeby nie walczyć z dodatkowymi casterami.",
        },
        lead = "Pierwsza Fanglordka po drodze. Przydziel osobę do przerywania Healing Touch (Kick, Pummel, Earth Shock).",
      },
    },
    {
      key = "cobrahn",
      npc = { 3669 },
      en = {
        name = "Lord Cobrahn",
        keys = {
          "Casts Poison and heals himself; at low health he shapeshifts into a big serpent.",
          "Interrupt Healing Touch, cure poison on the tank.",
        },
        lead = "Stands on a ledge above the path - clear the trash around him before the pull.",
      },
      pl = {
        name = "Lord Cobrahn",
        keys = {
          "Rzuca truciznę i leczy się; przy niskim HP zmienia się w wielkiego węża.",
          "Przerywajcie Healing Touch, zdejmujcie truciznę z tanka.",
        },
        lead = "Stoi na półce nad ścieżką - przed pullem wyczyść moby wokół niego.",
      },
    },
    {
      key = "kresh",
      npc = { 3653 },
      en = {
        name = "Kresh",
        keys = {
          "Giant turtle swimming in the water channel - optional, easy kill.",
          "Pull him onto land if you can; fighting in deep water slows melee.",
        },
        lead = "Optional boss, worth killing for his shield drop if you pass by the water.",
      },
      pl = {
        name = "Kresh",
        keys = {
          "Wielki żółw pływający w kanale - opcjonalny, łatwy.",
          "Jeśli się da, ściągnijcie go na ląd; walka w głębokiej wodzie spowalnia melee.",
        },
        lead = "Opcjonalny boss, warto go zabić dla tarczy, jeśli przechodzicie obok wody.",
      },
    },
    {
      key = "pythas",
      npc = { 3670 },
      en = {
        name = "Lord Pythas",
        keys = {
          "Fanglord caster: Lightning Bolt, Thunderclap and Sleep - interrupt his Healing Touch.",
          "Kill the Druids of the Fang next to him first.",
        },
        lead = "Same pattern as the other Fanglords: interrupts and focus fire end the fight quickly.",
      },
      pl = {
        name = "Lord Pythas",
        keys = {
          "Fanglord caster: Lightning Bolt, Thunderclap i Sleep - przerywajcie jego Healing Touch.",
          "Najpierw zabijcie Druids of the Fang obok niego.",
        },
        lead = "Ten sam schemat co u innych Fanglordów: przerwania i skupiony ogień kończą walkę szybko.",
      },
    },
    {
      key = "skum",
      npc = { 3674 },
      en = {
        name = "Skum",
        keys = {
          "Large thunder lizard in the flooded cave - Chained Bolt hits nearby players.",
          "Optional; kill him on the way to Lord Serpentis.",
        },
        lead = "Easy optional boss. Keep the group behind him and away from deep water adds.",
      },
      pl = {
        name = "Skum",
        keys = {
          "Duży thunder lizard w zalanej jaskini - Chained Bolt trafia graczy obok.",
          "Opcjonalny; zabijcie go po drodze do Lorda Serpentisa.",
        },
        lead = "Łatwy opcjonalny boss. Grupa za nim i z dala od mobów w głębokiej wodzie.",
      },
    },
    {
      key = "serpentis",
      npc = { 3673 },
      en = {
        name = "Lord Serpentis",
        keys = {
          "Last Fanglord, at the top of the long ramp. Casts Lightning Bolt, Sleep and Healing Touch.",
          "Interrupt heals, dispel Sleep from the healer if possible.",
        },
        lead = "After him all four Fanglords should be dead - check the quest log before going back to Naralex.",
      },
      pl = {
        name = "Lord Serpentis",
        keys = {
          "Ostatni Fanglord, na szczycie długiej rampy. Rzuca Lightning Bolt, Sleep i Healing Touch.",
          "Przerywajcie leczenie, zdejmujcie Sleep z healera, jeśli się da.",
        },
        lead = "Po nim wszyscy czterej Fanglordowie powinni nie żyć - sprawdźcie dziennik questów przed powrotem do Naraleksa.",
      },
    },
    {
      key = "verdan",
      npc = { 5775 },
      en = {
        name = "Verdan the Everliving",
        keys = {
          "Huge plant elemental - Grasping Vines knocks down everyone in melee range.",
          "Ranged and healer stay at max range; melee, step back if knocked.",
        },
        lead = "Optional boss in a side cave near Serpentis. Drops good leveling gear (Living Root, Seedcloud Buckler).",
      },
      pl = {
        name = "Verdan the Everliving",
        keys = {
          "Ogromny żywiołak roślin - Grasping Vines przewraca wszystkich w zasięgu melee.",
          "Rangedzi i healer na maksymalnym dystansie; melee, wracajcie po przewróceniu.",
        },
        lead = "Opcjonalny boss w bocznej jaskini przy Serpentisie. Daje dobry sprzęt do levelowania (Living Root, Seedcloud Buckler).",
      },
    },
    {
      key = "dragon",
      npc = { 5912 },
      en = {
        name = "Deviate Faerie Dragon",
        keys = {
          "Rare spawn: Arcane Explosion around it and Sleep - spread out a bit.",
          "Not always present; kill it if you see it.",
        },
        lead = "Rare elite. Low priority, but drops a nice caster item.",
      },
      pl = {
        name = "Deviate Faerie Dragon",
        keys = {
          "Rzadki spawn: Arcane Explosion wokół siebie i Sleep - trochę się rozstawcie.",
          "Nie zawsze jest; jeśli go widać, zabijcie.",
        },
        lead = "Rzadki elitarny mob. Niski priorytet, ale wypada z niego fajny przedmiot dla castera.",
      },
    },
    {
      key = "mutanus",
      npc = { 3654 },
      en = {
        name = "Mutanus the Devourer",
        keys = {
          "Summoned at the end of the Naralex ritual after waves of deviate adds - protect the Disciple.",
          "Naralex's Nightmare puts a player to sleep and Terrify fears - Fear Ward / Tremor Totem help.",
          "Thundercrack stuns everyone nearby; casters stay at range.",
        },
        lead = "Have full mana before talking to the Disciple. Off-tank or CC the adds during the escort, then burn Mutanus. Killing him wakes Naralex.",
        trivia = { "Mutanus is a murloc-like horror born from Naralex's nightmare; killing him frees the druid from the Emerald Nightmare." },
      },
      pl = {
        name = "Mutanus the Devourer",
        keys = {
          "Pojawia się na końcu rytuału Naraleksa po falach dodatków - chrońcie Disciple.",
          "Naralex's Nightmare usypia gracza, a Terrify straszy - Fear Ward / Tremor Totem pomagają.",
          "Thundercrack ogłusza wszystkich obok; casterzy stoją na dystans.",
        },
        lead = "Przed rozmową z Disciple miejcie pełną manę. Podczas eskorty offtankujcie lub kontrolujcie dodatki, potem spalcie Mutanusa. Jego śmierć budzi Naraleksa.",
        trivia = { "Mutanus to podobny do murloka potwór zrodzony z koszmaru Naraleksa; jego śmierć uwalnia druida ze Szmaragdowego Koszmaru." },
      },
    },
  },
})
