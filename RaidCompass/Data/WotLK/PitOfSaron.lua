-- RaidCompass data: Pit of Saron
local RC = RaidCompass

RC:RegisterInstance({
  key = "POS",
  order = 528,
  cat = "wotlk_d",
  level = "80",
  maps = { "PitofSaron" },
  zones = { "Pit of Saron" },
  en = {
    name = "Pit of Saron",
    info = "5-player dungeon in the Frozen Halls of Icecrown Citadel, the second ICC 5-man. Bosses: Forgemaster Garfrost, Ick and Krick, and Scourgelord Tyrannus with his frost wyrm Rimefang.",
    tips = {
      "Continue the Frozen Halls quest chain from the Forge of Souls; Jaina or Sylvanas waits at the start and frees the slaves along the way.",
      "Scourgelord's Tunnel before Tyrannus: icicles fall from the ceiling (watch for shadows on the ground) and Rimefang freezes the path - keep moving.",
      "Large packs of Ymirjar and freed slaves fighting nearby - the tank should pull to a wall and let AoE do the work.",
    },
    trivia = {
      "Saronite is believed to be the crystallised blood of the Old God Yogg-Saron; the Scourge mines it with enslaved prisoners here.",
      "Krick is a gnome who rides the huge abomination Ick; Tyrannus kills him after he betrays his master's plans.",
      "Scourgelord Tyrannus rides the frost wyrm Rimefang and is the Lich King's overseer of the pit.",
      "Freed prisoners Martin Victus (Alliance) and Gorkun Ironskull (Horde) help you at the end of the dungeon.",
    },
  },
  pl = {
    name = "Pit of Saron",
    info = "Loch na 5 osób w Frozen Halls w Icecrown Citadel, drugi z 5-osobowych lochów ICC. Bossowie: Forgemaster Garfrost, Ick i Krick oraz Scourgelord Tyrannus z lodowym smokiem Rimefangiem.",
    tips = {
      "Kontynuujcie łańcuch questów Frozen Halls z Forge of Souls; Jaina albo Sylvanas czeka na początku i po drodze uwalnia niewolników.",
      "Scourgelord's Tunnel przed Tyrannusem: z sufitu spadają sople (patrzcie na cienie na ziemi), a Rimefang zamraża ścieżkę - ruszajcie się.",
      "Duże paczki Ymirjar i uwolnieni niewolnicy walczący obok - tank pulluje pod ścianę, a AoE robi resztę.",
    },
    trivia = {
      "Saronit uważa się za skrystalizowaną krew Starego Boga Yogg-Sarona; Plaga wydobywa go tu rękami więźniów.",
      "Krick to gnom dosiadający ogromnej abominacji Icka; Tyrannus zabija go, gdy ten zdradza plany swojego pana.",
      "Scourgelord Tyrannus dosiada lodowego smoka Rimefanga i jest nadzorcą kopalni z ramienia Lich Kinga.",
      "Uwolnieni więźniowie Martin Victus (Przymierze) i Gorkun Ironskull (Horda) pomagają wam pod koniec lochu.",
    },
  },
  bosses = {
    {
      key = "garfrost",
      npc = { 36494 },
      en = {
        name = "Forgemaster Garfrost",
        keys = {
          "Permafrost stacks on everyone - hide behind a saronite boulder to break line of sight and clear the stacks.",
          "Throw Saronite: he throws boulders at players - move out of the marked spot; the boulders become your cover.",
          "At 66% and 33% he jumps to his forge for a new weapon: Chilling Wave (frontal) then Deep Freeze on a player.",
        },
        lead = "Ranged and healers stand behind boulders to drop Permafrost; the tank follows him when he jumps to the forge.",
        hard = "Achievement 'Doesn't Go to Eleven': kill Garfrost on heroic without anyone reaching 11 stacks of Permafrost.",
      },
      pl = {
        name = "Forgemaster Garfrost",
        keys = {
          "Permafrost kumuluje się na wszystkich - schowaj się za blokiem saronitu, żeby zerwać linię wzroku i wyzerować stacki.",
          "Throw Saronite: rzuca głazami w graczy - zejdźcie z zaznaczonego miejsca; głazy stają się waszą osłoną.",
          "Na 66% i 33% skacze do kuźni po nową broń: Chilling Wave (przed nim), potem Deep Freeze na graczu.",
        },
        lead = "Rangedzi i healerzy stoją za głazami, żeby zrzucać Permafrost; tank idzie za nim, gdy skacze do kuźni.",
        hard = "Achievement 'Doesn't Go to Eleven': zabij Garfrosta na heroicu tak, by nikt nie dobił do 11 stacków Permafrost.",
      },
    },
    {
      key = "ickkrick",
      npc = { 36476, 36477 },
      kill = { 36476 },
      en = {
        name = "Ick & Krick",
        keys = {
          "Pursuit: Ick chases one player - that player runs away and kites until it ends.",
          "Poison Nova: AoE around Ick after a cast - everyone runs out.",
          "Explosive Barrage: Krick throws mines everywhere - dodge them. Mighty Kick hits the tank, Toxic Waste on the ground.",
        },
        lead = "Call 'run!' for Poison Nova and the Pursuit target. You fight Ick; Krick rides on top and dies in the cutscene.",
      },
      pl = {
        name = "Ick & Krick",
        keys = {
          "Pursuit: Ick goni jednego gracza - ten ucieka i kituje, aż się skończy.",
          "Poison Nova: AoE wokół Icka po caście - wszyscy wybiegają.",
          "Explosive Barrage: Krick rzuca wszędzie miny - unikajcie ich. Mighty Kick na tanku, Toxic Waste na ziemi.",
        },
        lead = "Wołaj 'uciekać!' przy Poison Nova i celu Pursuit. Walczycie z Ickiem; Krick siedzi na górze i ginie w scenie po walce.",
      },
    },
    {
      key = "tyrannus",
      npc = { 36658, 36661 },
      kill = { 36658 },
      en = {
        name = "Scourgelord Tyrannus & Rimefang",
        keys = {
          "Rimefang flies above: Icy Blast leaves ice pools - move out. Mark of Rimefang + Hoarfrost on a player - run away from the group.",
          "Overlord's Brand: damage and healing done by the branded player are copied by Tyrannus - branded DPS stop, branded healer pauses.",
          "Unholy Power then Forceful Smash on the tank - tank uses cooldowns.",
        },
        lead = "Only Tyrannus can be attacked; Rimefang leaves when he dies. Explain Overlord's Brand before the pull.",
        hard = "Achievement 'Don't Look Up': get through Scourgelord's Tunnel on heroic without being hit by falling icicles.",
      },
      pl = {
        name = "Scourgelord Tyrannus & Rimefang",
        keys = {
          "Rimefang lata nad wami: Icy Blast zostawia lodowe kałuże - wychodźcie. Mark of Rimefang + Hoarfrost na graczu - odbiegnij od grupy.",
          "Overlord's Brand: obrażenia i leczenie oznaczonego gracza są kopiowane przez Tyrannusa - oznaczony DPS przestaje, oznaczony healer robi pauzę.",
          "Unholy Power, potem Forceful Smash na tanku - tank używa cooldownów.",
        },
        lead = "Atakować można tylko Tyrannusa; Rimefang odlatuje po jego śmierci. Wyjaśnij Overlord's Brand przed pullem.",
        hard = "Achievement 'Don't Look Up': przejdź Scourgelord's Tunnel na heroicu bez trafienia spadającym soplem.",
      },
    },
  },
})
