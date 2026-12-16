-- RaidCompass data: The Violet Hold
local RC = RaidCompass

RC:RegisterInstance({
  key = "VH",
  order = 510,
  cat = "wotlk_d",
  level = "75-77",
  maps = { "VioletHold" },
  zones = { "The Violet Hold" },
  en = {
    name = "The Violet Hold",
    info = "5-player dungeon inside Dalaran. A defence event: 18 portal waves, a random boss at portals 6 and 12 (two of six: Erekem, Moragg, Ichoron, Xevozz, Lavanthor, Zuramat), and Cyanigosa at portal 18.",
    tips = {
      "Talk to Lieutenant Sinclari to start. Kill portal guardians fast - the Prison Seal loses integrity when mobs reach the door; at 0% the run fails.",
      "Defense Control Crystals around the room stun all adds - use them in an emergency (not for the 'Defenseless' achievement).",
      "Split the party: the tank and AoE handle the trash waves, ranged kill portal keepers/guardians that channel the portals.",
      "Bosses are random each run - check which cell opens and read the boss notes before it attacks.",
    },
    trivia = {
      "The Violet Hold is the prison of Dalaran, where the Kirin Tor keep dangerous creatures; the blue dragonflight attacks it to free them.",
      "Cyanigosa is a blue dragon lieutenant of Malygos who leads the assault on the Hold.",
      "If a boss was killed in a previous run, a ghostly or alternative version may appear in its place.",
      "The dungeon entrance is inside Dalaran itself, making it the only WotLK 5-man inside a capital city.",
    },
  },
  pl = {
    name = "The Violet Hold",
    info = "Loch na 5 osób w Dalaranie. Obrona: 18 fal z portali, losowy boss przy portalu 6 i 12 (dwóch z sześciu: Erekem, Moragg, Ichoron, Xevozz, Lavanthor, Zuramat) i Cyanigosa przy portalu 18.",
    tips = {
      "Porozmawiaj z Lieutenant Sinclari, żeby zacząć. Szybko zabijajcie strażników portali - Prison Seal traci integralność, gdy moby dojdą do drzwi; przy 0% run przepada.",
      "Defense Control Crystals w sali ogłuszają wszystkie addy - używajcie ich awaryjnie (nie przy achievemencie 'Defenseless').",
      "Podzielcie drużynę: tank i AoE biorą fale trashu, rangedzi zabijają strażników portali, którzy je podtrzymują.",
      "Bossowie są losowi w każdym runie - sprawdźcie, która cela się otwiera, i przeczytajcie notatki, zanim boss zaatakuje.",
    },
    trivia = {
      "Violet Hold to więzienie Dalaranu, gdzie Kirin Tor trzymają groźne istoty; niebieskie stado atakuje je, żeby je uwolnić.",
      "Cyanigosa to niebieska smoczyca, porucznik Malygosa, która prowadzi atak na więzienie.",
      "Jeśli boss został zabity we wcześniejszym runie, w jego miejscu może pojawić się widmowa lub alternatywna wersja.",
      "Wejście znajduje się w samym Dalaranie - to jedyny loch 5-osobowy WotLK w stolicy.",
    },
  },
  bosses = {
    {
      key = "erekem",
      npc = { 29315 },
      en = {
        name = "Erekem",
        keys = {
          "Random boss (portal 6 or 12). Comes with Erekem Guards - kill the guards first.",
          "Interrupt Chain Heal and Healing Wave; purge Earth Shield if you can.",
          "Storm Strike and Lightning Bolt on the group - otherwise easy once the guards are dead.",
        },
        lead = "Assign interrupts on Erekem's heals and kill the guards first.",
      },
      pl = {
        name = "Erekem",
        keys = {
          "Losowy boss (portal 6 albo 12). Przychodzi z Erekem Guards - najpierw zabijcie strażników.",
          "Przerywajcie Chain Heal i Healing Wave; zdejmujcie Earth Shield, jeśli możecie.",
          "Storm Strike i Lightning Bolt na grupę - poza tym łatwo, gdy strażnicy padną.",
        },
        lead = "Przydziel przerwania na leczenie Erekema i najpierw zabijcie strażników.",
      },
    },
    {
      key = "moragg",
      npc = { 29316 },
      en = {
        name = "Moragg",
        keys = {
          "Random boss (portal 6 or 12). Optic Link: a beam that ramps up damage on a player - break line of sight.",
          "Corrosive Saliva reduces the tank's armor - healers keep the tank up.",
          "Ray of Pain / Ray of Suffering tick on random players.",
        },
        lead = "Simple tank-and-spank; watch Optic Link targets.",
      },
      pl = {
        name = "Moragg",
        keys = {
          "Losowy boss (portal 6 albo 12). Optic Link: promień z rosnącymi obrażeniami na graczu - zerwijcie linię wzroku.",
          "Corrosive Saliva zmniejsza pancerz tanka - healerzy trzymają tanka.",
          "Ray of Pain / Ray of Suffering tykają na losowych graczach.",
        },
        lead = "Prosty tank-and-spank; obserwuj cele Optic Link.",
      },
    },
    {
      key = "ichoron",
      npc = { 29313 },
      en = {
        name = "Ichoron",
        keys = {
          "Random boss (portal 6 or 12). When his Water Bubble pops he splits into Ichor Globules.",
          "Kill the globules before they reach him - each one that merges heals him.",
          "Water Blast and Frenzy - burn him while he is solid.",
        },
        lead = "AoE the globules when the bubble bursts.",
        hard = "Achievement 'Dehydration': kill Ichoron on heroic without letting any Ichor Globule merge with him.",
      },
      pl = {
        name = "Ichoron",
        keys = {
          "Losowy boss (portal 6 albo 12). Gdy pęka jego Water Bubble, rozpada się na Ichor Globules.",
          "Zabijcie kule, zanim do niego dotrą - każda, która się połączy, go leczy.",
          "Water Blast i Frenzy - palcie go, gdy jest w całości.",
        },
        lead = "AoE na kule, gdy bańka pęka.",
        hard = "Achievement 'Dehydration': zabij Ichorona na heroicu bez pozwolenia, by jakakolwiek Ichor Globule się z nim połączyła.",
      },
    },
    {
      key = "xevozz",
      npc = { 29266 },
      en = {
        name = "Xevozz",
        keys = {
          "Random boss (portal 6 or 12). Summons Ethereal Spheres that drift to him and empower him.",
          "Tank kites Xevozz away from the spheres - never let them touch him.",
          "Arcane Barrage Volley hits the whole group - healers be ready.",
        },
        lead = "Tell the tank to keep moving him away from every sphere.",
      },
      pl = {
        name = "Xevozz",
        keys = {
          "Losowy boss (portal 6 albo 12). Przyzywa Ethereal Spheres, które dryfują do niego i go wzmacniają.",
          "Tank odciąga Xevozza od kul - nie pozwól, żeby go dotknęły.",
          "Arcane Barrage Volley bije całą grupę - healerzy w gotowości.",
        },
        lead = "Powiedz tankowi, żeby ciągle odciągał go od każdej kuli.",
      },
    },
    {
      key = "lavanthor",
      npc = { 29312 },
      en = {
        name = "Lavanthor",
        keys = {
          "Random boss (portal 6 or 12). Lava hound: Flame Breath frontal - face him away.",
          "Lava Burn and Cauterizing Flames - move out of fire on the ground.",
        },
        lead = "Easiest of the random bosses - tank-and-spank, stay out of fire.",
      },
      pl = {
        name = "Lavanthor",
        keys = {
          "Losowy boss (portal 6 albo 12). Ogar lawy: Flame Breath przed sobą - obróć go od grupy.",
          "Lava Burn i Cauterizing Flames - wychodźcie z ognia na ziemi.",
        },
        lead = "Najłatwiejszy z losowych bossów - tank-and-spank, nie stójcie w ogniu.",
      },
    },
    {
      key = "zuramat",
      npc = { 29314 },
      en = {
        name = "Zuramat the Obliterator",
        keys = {
          "Random boss (portal 6 or 12). Void Shift sends a player into the void - from there kill the Void Sentries.",
          "Void Sentries buff him - kill them quickly (players in the void can see and hit them).",
          "Shroud of Darkness pulses shadow damage on the group - healers be ready, tank keeps him in the middle.",
        },
        lead = "Explain Void Shift: the shifted player turns on the Void Sentries.",
        hard = "Achievement 'A Void Dance': kill Zuramat on heroic without killing any Void Sentry.",
      },
      pl = {
        name = "Zuramat the Obliterator",
        keys = {
          "Losowy boss (portal 6 albo 12). Void Shift przenosi gracza do pustki - stamtąd zabija Void Sentries.",
          "Void Sentries go wzmacniają - zabijajcie je szybko (gracze w pustce je widzą i mogą bić).",
          "Shroud of Darkness pulsuje obrażeniami cienia na grupę - healerzy w gotowości, tank trzyma go na środku.",
        },
        lead = "Wyjaśnij Void Shift: gracz w pustce przełącza się na Void Sentries.",
        hard = "Achievement 'A Void Dance': zabij Zuramata na heroicu bez zabijania żadnego Void Sentry.",
      },
    },
    {
      key = "cyanigosa",
      npc = { 31134 },
      en = {
        name = "Cyanigosa",
        keys = {
          "Final boss at portal 18. Arcane Vacuum pulls everyone to her - be ready to move right after.",
          "Blizzard: move out. Tail Sweep: nobody behind her. Tank faces her away.",
          "Uncontrollable Energy and Mana Destruction hit the group - healers watch mana.",
        },
        lead = "Clear the last waves cleanly so the group starts the fight at full mana and health.",
        hard = "Achievement 'Defenseless': beat the Violet Hold on heroic without using Defense Control Crystals and with the Prison Seal at 100%.",
      },
      pl = {
        name = "Cyanigosa",
        keys = {
          "Ostatni boss przy portalu 18. Arcane Vacuum przyciąga wszystkich do niej - bądźcie gotowi od razu się ruszyć.",
          "Blizzard: wychodźcie. Tail Sweep: nikt za nią. Tank obraca ją od grupy.",
          "Uncontrollable Energy i Mana Destruction biją w grupę - healerzy pilnują many.",
        },
        lead = "Czysto przejdźcie ostatnie fale, żeby zacząć walkę z pełną maną i HP.",
        hard = "Achievement 'Defenseless': przejdź Violet Hold na heroicu bez używania Defense Control Crystals i z Prison Seal na 100%.",
      },
    },
  },
})
