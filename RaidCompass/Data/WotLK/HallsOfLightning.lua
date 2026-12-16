-- RaidCompass data: Halls of Lightning
local RC = RaidCompass

RC:RegisterInstance({
  key = "HOL",
  order = 516,
  cat = "wotlk_d",
  level = "79-80",
  maps = { "HallsofLightning" },
  zones = { "Halls of Lightning" },
  en = {
    name = "Halls of Lightning",
    info = "5-player dungeon in Ulduar, The Storm Peaks. Bosses: General Bjarngrim, Volkhan, Ionar and Loken.",
    tips = {
      "Bjarngrim patrols the first platform with his Stormforged Lieutenants - wait until he is alone or charged before pulling.",
      "Stormforged and Titanium trash packs hurt; interrupt runeshapers and avoid the Titanium Thunderers' AoE.",
      "Loken's room: everyone fights close to him (Pulsing Shockwave hurts more the farther you are).",
    },
    trivia = {
      "Loken is the titan keeper who fell to Yogg-Saron, murdered Thorim's wife Sif and framed the giants for it.",
      "Halls of Lightning is the inner wing of Ulduar; the iron dwarves and Stormforged here serve Loken.",
      "Volkhan forges iron golems on his anvil - the same creatures you fight as Iron Constructs in the Ulduar raid.",
    },
  },
  pl = {
    name = "Halls of Lightning",
    info = "Loch na 5 osób w Ulduar, The Storm Peaks. Bossowie: General Bjarngrim, Volkhan, Ionar i Loken.",
    tips = {
      "Bjarngrim patroluje pierwszą platformę ze Stormforged Lieutenants - poczekaj, aż będzie sam lub naładowany, zanim zaczniesz walkę.",
      "Paczki Stormforged i Titanium bolą; przerywajcie runeshaperów i unikajcie AoE Titanium Thunderers.",
      "Sala Lokena: wszyscy walczą blisko niego (Pulsing Shockwave boli tym bardziej, im dalej stoisz).",
    },
    trivia = {
      "Loken to tytański strażnik, który uległ Yogg-Saronowi, zamordował Sif, żonę Thorima, i zrzucił winę na olbrzymy.",
      "Halls of Lightning to wewnętrzne skrzydło Ulduaru; iron dwarves i Stormforged służą tu Lokenowi.",
      "Volkhan wykuwa żelazne golemy na swoim kowadle - podobne do Iron Constructs z raidu Ulduar.",
    },
  },
  bosses = {
    {
      key = "bjarngrim",
      npc = { 28586 },
      en = {
        name = "General Bjarngrim",
        keys = {
          "He switches stances: Battle (Mortal Strike, Whirlwind), Berserker (Cleave, Intercept), Defensive (Spell Reflection, Knock Away).",
          "Kill his two Stormforged Lieutenants first - they heal/buff him.",
          "In Berserker stance melee step back from Whirlwind and Cleave.",
        },
        lead = "Pull him when he is near the edge, away from other packs. Kill lieutenants, then the general.",
        hard = "Achievement 'Lightning Struck': kill Bjarngrim on heroic while he has Temporary Electrical Charge - pull him right after he gets charged at the anvil.",
      },
      pl = {
        name = "General Bjarngrim",
        keys = {
          "Zmienia postawy: Battle (Mortal Strike, Whirlwind), Berserker (Cleave, Intercept), Defensive (Spell Reflection, Knock Away).",
          "Najpierw zabijcie dwóch Stormforged Lieutenants - wspierają go.",
          "W postawie Berserker melee odsuwają się od Whirlwind i Cleave.",
        },
        lead = "Pulluj go przy krawędzi, z dala od innych paczek. Najpierw porucznicy, potem generał.",
        hard = "Achievement 'Lightning Struck': zabij Bjarngrima na heroicu, gdy ma Temporary Electrical Charge - pulluj go zaraz po naładowaniu przy kowadle.",
      },
    },
    {
      key = "volkhan",
      npc = { 28587 },
      en = {
        name = "Volkhan",
        keys = {
          "He summons Molten Golems at his anvil - tank or kill them; golems at low health become Brittle.",
          "Shattering Stomp shatters Brittle Golems for big AoE damage - kill golems away from the group or before the stomp.",
          "Golems keep coming every time he hammers the anvil (Temper) - the longer the fight, the more golems.",
        },
        lead = "Tank Volkhan away from the anvil; DPS kill golems far from the healer.",
        hard = "Achievement 'Shatter Resistant': kill Volkhan on heroic without shattering more than 4 golems - ignore the golems and burn the boss.",
      },
      pl = {
        name = "Volkhan",
        keys = {
          "Przyzywa Molten Golems przy kowadle - tank je bierze albo DPS bije; golemy z niskim HP stają się Brittle.",
          "Shattering Stomp rozbija Brittle Golems z dużym AoE - zabijajcie golemy z dala od grupy albo przed stompem.",
          "Golemy przybywają za każdym razem, gdy uderza w kowadło (Temper) - im dłuższa walka, tym więcej golemów.",
        },
        lead = "Tank trzyma Volkhana z dala od kowadła; DPS zabijają golemy daleko od healera.",
        hard = "Achievement 'Shatter Resistant': zabij Volkhana na heroicu bez rozbicia więcej niż 4 golemów - ignorujcie golemy i palcie bossa.",
      },
    },
    {
      key = "ionar",
      npc = { 28546 },
      en = {
        name = "Ionar",
        keys = {
          "Static Overload: the marked player runs away from the group before it explodes.",
          "Disperse: he splits into Sparks of Ionar that chase players - kite them, they reform into him.",
          "Ball Lightning hits random players - stay a little spread.",
        },
        lead = "Tell the group to run from Sparks when he disperses and move away with Static Overload.",
      },
      pl = {
        name = "Ionar",
        keys = {
          "Static Overload: oznaczony gracz odbiega od grupy, zanim wybuchnie.",
          "Disperse: rozpada się na Sparks of Ionar, które gonią graczy - uciekajcie, potem łączą się z powrotem.",
          "Ball Lightning trafia losowych graczy - stójcie trochę rozproszeni.",
        },
        lead = "Powiedz grupie, żeby uciekała przed Sparkami przy Disperse i odchodziła z Static Overload.",
      },
    },
    {
      key = "loken",
      npc = { 28923 },
      en = {
        name = "Loken",
        keys = {
          "Pulsing Shockwave: damage grows with distance - EVERYONE stands right under him.",
          "Lightning Nova: big AoE after a cast - healers top everyone, or step out if you can come back fast.",
          "Arc Lightning chains between players - healers keep everyone above half.",
        },
        lead = "Stack in melee range, including ranged and healers. Use Heroism/Bloodlust early.",
        hard = "Achievement 'Timely Death': kill Loken on heroic in under 2 minutes.",
      },
      pl = {
        name = "Loken",
        keys = {
          "Pulsing Shockwave: obrażenia rosną z odległością - WSZYSCY stoją tuż pod nim.",
          "Lightning Nova: duże AoE po caście - healerzy leczą wszystkich albo wyjdźcie, jeśli szybko wrócicie.",
          "Arc Lightning przeskakuje między graczami - healerzy trzymają wszystkich powyżej połowy.",
        },
        lead = "Stack w zasięgu melee, także rangedzi i healerzy. Heroism/Bloodlust wcześnie.",
        hard = "Achievement 'Timely Death': zabij Lokena na heroicu w mniej niż 2 minuty.",
      },
    },
  },
})
