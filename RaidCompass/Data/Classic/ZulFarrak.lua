-- RaidCompass data: Zul'Farrak
local RC = RaidCompass

RC:RegisterInstance({
  key = "ZF",
  order = 152,
  cat = "classic_d",
  level = "44-54",
  maps = {},
  zones = { "Zul'Farrak" },
  en = {
    name = "Zul'Farrak",
    info = "5-player open-air troll city of the Sandfury tribe in northwest Tanaris. Graveyard, Sacred Pool, the famous pyramid stair event and Chief Ukorz Sandscalp at the top.",
    tips = {
      "Gahz'rilla is optional and is summoned by striking the gong at the Sacred Pool with the Mallet of Zul'Farrak (made at the Altar of Zul in the Hinterlands). His quest rewards the Carrot on a Stick trinket.",
      "Pyramid event: open the cages on top of the pyramid and the prisoners (Sergeant Bly and his crew) help you hold off waves of trolls on the stairs. Keep the group tight at the top and AoE.",
      "After the waves, Bly's crew turns on you (they hold the Divino-matic Rod). Do NOT let Weegli Blastfuse die before he blows up the door to Ukorz.",
      "Many quests: Tanaris (Gadgetzan, Steamwheedle Port), the Hinterlands and Thousand Needles. 'The Prophecy of Mosh'aru' and 'Divino-matic Rod' are worth bringing.",
    },
    trivia = {
      "Zul'Farrak is the capital of the Sandfury trolls, a desert offshoot of the old Gurubashi empire.",
      "The hydra Gahz'rilla's name is a play on Godzilla.",
      "Sergeant Bly and his adventurers came looking for treasure and ended up locked in cages on the pyramid, waiting to be sacrificed.",
      "Theka the Martyr can turn into a giant scarab - a nod to the Sandfury worship of insect-like loa of the desert.",
    },
  },
  pl = {
    name = "Zul'Farrak",
    info = "Loch 5-osobowy - otwarte miasto trolli Sandfury w północno-zachodnim Tanaris. Cmentarz, Sacred Pool, słynny event na schodach piramidy i Chief Ukorz Sandscalp na górze.",
    tips = {
      "Gahz'rilla jest opcjonalny - przywołuje się go, uderzając w gong przy Sacred Pool młotem Mallet of Zul'Farrak (robionym przy Altar of Zul w Hinterlands). Jego quest daje trinket Carrot on a Stick.",
      "Event piramidy: otwórzcie klatki na szczycie, a więźniowie (Sergeant Bly i ekipa) pomogą odpierać fale trolli na schodach. Grupa trzyma się razem na górze i bije AoE.",
      "Po falach ekipa Bly'a atakuje was (mają Divino-matic Rod). NIE pozwól zginąć Weegli Blastfuse, zanim wysadzi drzwi do Ukorza.",
      "Dużo questów: Tanaris (Gadgetzan, Steamwheedle Port), Hinterlands i Thousand Needles. Warto mieć 'The Prophecy of Mosh'aru' i 'Divino-matic Rod'.",
    },
    trivia = {
      "Zul'Farrak to stolica trolli Sandfury - pustynnej odnogi dawnego imperium Gurubashi.",
      "Imię hydry Gahz'rilli to gra słów z Godzillą.",
      "Sergeant Bly i jego poszukiwacze skarbów przyszli po łupy, a skończyli w klatkach na piramidzie, czekając na złożenie w ofierze.",
      "Theka the Martyr potrafi zmienić się w wielkiego skarabeusza - nawiązanie do pustynnych kultów Sandfury.",
    },
  },
  bosses = {
    {
      key = "antusul",
      npc = { 8127 },
      en = {
        name = "Antu'sul",
        keys = {
          "Optional boss on the basilisk hill. He drops healing ward totems - kill the totems at once.",
          "He calls waves of basilisk adds as his health drops; tank picks them up, burn Antu'sul.",
        },
        lead = "Clear the hill slowly, the basilisks respawn from the pits. Have AoE ready for the add waves and pull the boss to the bottom of the slope if possible.",
      },
      pl = {
        name = "Antu'sul",
        keys = {
          "Opcjonalny boss na wzgórzu bazyliszków. Stawia totemy leczące - od razu je niszczcie.",
          "Gdy traci HP, przywołuje fale bazyliszków; tank je zbiera, reszta pali Antu'sula.",
        },
        lead = "Czyść wzgórze powoli, bazyliszki wychodzą z dziur. Przygotuj AoE na fale addów i jeśli się da, ściągnij bossa na dół zbocza.",
      },
    },
    {
      key = "theka",
      npc = { 7272 },
      en = {
        name = "Theka the Martyr",
        keys = {
          "Troll priest who becomes a giant scarab at low health and gains a damage immunity - switch damage type or wait it out.",
          "Fevered Plague is a disease - cleanse it from the tank.",
        },
        lead = "Short fight near the graveyard area. Make sure you do not pull the nearby scarab packs with him.",
      },
      pl = {
        name = "Theka the Martyr",
        keys = {
          "Troll-kapłan, który przy niskim HP staje się wielkim skarabeuszem z odpornością na obrażenia - zmieńcie typ obrażeń albo przeczekajcie.",
          "Fevered Plague to choroba - czyśćcie ją z tanka.",
        },
        lead = "Krótka walka niedaleko cmentarza. Uważaj, żeby nie ściągnąć razem z nim pobliskich paczek skarabeuszy.",
      },
    },
    {
      key = "zumrah",
      npc = { 7271 },
      en = {
        name = "Witch Doctor Zum'rah",
        keys = {
          "He raises zombies from the graves around him - AoE them or let the tank gather them.",
          "Kill the Ward of Zum'rah totem fast; interrupt his Shadow Bolt Volley.",
        },
        lead = "Pull him away from the graves if you can (he turns hostile when you approach). Fewer graves nearby means fewer zombies.",
      },
      pl = {
        name = "Witch Doctor Zum'rah",
        keys = {
          "Wskrzesza zombie z grobów wokół siebie - AoE albo tank je zbiera.",
          "Szybko niszczcie totem Ward of Zum'rah; przerywajcie Shadow Bolt Volley.",
        },
        lead = "Jeśli się da, odciągnij go od grobów (atakuje, gdy podejdziecie). Mniej grobów w pobliżu to mniej zombie.",
      },
    },
    {
      key = "velratha",
      npc = { 7795 },
      en = {
        name = "Hydromancer Velratha",
        keys = {
          "Naga caster at the Sacred Pool with heals and frost spells - interrupt her heals.",
          "Clear the naga around the pool first; she drops the item for 'Tiara of the Deep'.",
        },
        lead = "Easy kill. After her, decide whether to summon Gahz'rilla - check that someone has the Mallet.",
      },
      pl = {
        name = "Hydromancer Velratha",
        keys = {
          "Naga-casterka przy Sacred Pool z leczeniem i mrozem - przerywajcie jej leczenie.",
          "Najpierw wyczyśćcie nagi wokół basenu; wypada z niej przedmiot do 'Tiara of the Deep'.",
        },
        lead = "Łatwy boss. Potem zdecyduj, czy przywołujecie Gahz'rillę - sprawdź, czy ktoś ma Mallet.",
      },
    },
    {
      key = "gahzrilla",
      npc = { 7273 },
      en = {
        name = "Gahz'rilla",
        keys = {
          "Summoned with the Mallet of Zul'Farrak at the gong. Freeze Solid stuns a target, Gahz'rilla Slam throws people up.",
          "Frost damage on the whole group - stand spread around him, not stacked.",
        },
        lead = "Optional. Heal through the frost damage and keep the tank topped up during Slam. Bring the scale for the Carrot on a Stick quest.",
      },
      pl = {
        name = "Gahz'rilla",
        keys = {
          "Przywoływany młotem Mallet of Zul'Farrak przy gongu. Freeze Solid ogłusza cel, Gahz'rilla Slam podrzuca ludzi.",
          "Obrażenia od mrozu na całą grupę - stańcie rozproszeni, nie w kupie.",
        },
        lead = "Opcjonalny. Leczcie przez mróz i pilnujcie tanka przy Slamie. Zabierzcie łuskę do questa na Carrot on a Stick.",
      },
    },
    {
      key = "pyramid",
      npc = { 7604, 7605, 7606, 7608 },
      kill = { 7604 },
      en = {
        name = "Pyramid Event (Sergeant Bly)",
        keys = {
          "Open the cages on top, then hold the stairs against troll waves. Stay together at the top, AoE and heal.",
          "After the waves, Bly's crew attacks. Kill Murta (healer) and Bly; do NOT kill Weegli Blastfuse.",
        },
        lead = "Have someone with the Executioner's Key ready. Pull Weegli aside before the crew turns; he later blows up the door to Ukorz. Nekrum and Sezz'ziz come down after the last wave.",
        trivia = { "Bly holds the Divino-matic Rod that the Horde and Alliance quest givers in Tanaris want back." },
      },
      pl = {
        name = "Pyramid Event (Sergeant Bly)",
        keys = {
          "Otwórzcie klatki na górze i brońcie schodów przed falami trolli. Wszyscy razem na szczycie, AoE i leczenie.",
          "Po falach ekipa Bly'a atakuje. Zabijcie Murtę (healer) i Bly'a; NIE zabijajcie Weegli Blastfuse.",
        },
        lead = "Ktoś musi mieć Executioner's Key. Zanim ekipa się odwróci, odsuń Weegliego - później wysadza drzwi do Ukorza. Nekrum i Sezz'ziz schodzą po ostatniej fali.",
        trivia = { "Bly ma Divino-matic Rod, który chcą odzyskać zleceniodawcy w Tanaris." },
      },
    },
    {
      key = "nekrum",
      npc = { 7796, 7275 },
      kill = { 7796, 7275 },
      killAll = true,
      en = {
        name = "Nekrum Gutchewer and Shadowpriest Sezz'ziz",
        keys = {
          "Both come down after the pyramid waves. Kill or interrupt Sezz'ziz first - he heals and fears.",
          "Nekrum spreads Fevered Plague - cleanse diseases.",
        },
        lead = "Fight on top of the pyramid. Nekrum's Medallion (Hinterlands quest) drops from Nekrum.",
      },
      pl = {
        name = "Nekrum Gutchewer and Shadowpriest Sezz'ziz",
        keys = {
          "Obaj schodzą po falach na piramidzie. Najpierw Sezz'ziz albo przerywajcie go - leczy i straszy.",
          "Nekrum rzuca Fevered Plague - czyśćcie choroby.",
        },
        lead = "Walka na szczycie piramidy. Z Nekruma wypada Nekrum's Medallion do questa z Hinterlands.",
      },
    },
    {
      key = "ukorz",
      npc = { 7267, 7797 },
      kill = { 7267 },
      en = {
        name = "Chief Ukorz Sandscalp",
        keys = {
          "Ukorz and his executioner Ruuzlu: tank Ukorz, kill Ruuzlu first or off-tank him.",
          "Ukorz cleaves (Wide Slash) - only the tank in front. He enrages at low health.",
        },
        lead = "After Weegli opens the door, go up together. Save cooldowns for the enrage at the end.",
      },
      pl = {
        name = "Chief Ukorz Sandscalp",
        keys = {
          "Ukorz i jego kat Ruuzlu: tank bierze Ukorza, najpierw zabijcie Ruuzlu albo niech ktoś go trzyma.",
          "Ukorz bije szeroko (Wide Slash) - z przodu tylko tank. Przy niskim HP wpada w szał.",
        },
        lead = "Gdy Weegli otworzy drzwi, wchodźcie razem. Cooldowny zostaw na szał pod koniec.",
      },
    },
  },
})
