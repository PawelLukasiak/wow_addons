-- RaidCompass data: Onyxia's Lair (level 80 version, patch 3.2.2)
local RC = RaidCompass

RC:RegisterInstance({
  key = "ONY",
  order = 605,
  cat = "wotlk_r",
  level = "80",
  maps = { "OnyxiasLair" },
  zones = { "Onyxia's Lair", "Leże Onyksji" },
  en = {
    name = "Onyxia's Lair",
    info = "10/25-player raid in Dustwallow Marsh (Wyrmbog). One boss: Onyxia, re-tuned to level 80 in patch 3.2.2 for WoW's 5th anniversary.",
    tips = {
      "Clear the whelp eggs area carefully - pulling too many whelps early is the classic wipe.",
      "Assign 2-3 AoE players (mages, warlocks, paladins, DKs) to each whelp cave side in phase 2.",
      "Keep everyone on the sides of the room in phase 2 - the centre is Deep Breath territory.",
      "Bring fire resistance? Not needed at 80, gear and spacing matter more.",
    },
    trivia = {
      "Onyxia is the daughter of Deathwing. In Stormwind she posed as Lady Katrana Prestor, an advisor to the young king.",
      "The famous 'Many whelps! Handle it!' recording of a guild wiping on Onyxia (2005) became one of WoW's most quoted memes - including '50 DKP minus!'.",
      "In 3.2.2 Onyxia was upgraded to level 80 and dropped a Reins of the Onyxian Drake mount (rare) - a nod to the 5th anniversary.",
      "Onyxia's Lair originally was a 40-player raid in vanilla WoW and required a long attunement quest chain for the Alliance and the Horde.",
    },
  },
  pl = {
    name = "Leże Onyksji",
    info = "Raid 10/25 osób w Dustwallow Marsh (Wyrmbog). Jeden boss: Onyksja, przerobiona na 80 poziom w patchu 3.2.2 z okazji 5-lecia WoW.",
    tips = {
      "Ostrożnie przy jajach smocząt - zbyt wiele whelpów na starcie to klasyczny wipe.",
      "W fazie 2 przydziel 2-3 osoby z AoE (magowie, warlocki, paladyni, DK) do każdej jaskini z whelpami.",
      "W fazie 2 wszyscy stoją przy ścianach - środek sali to zasięg Deep Breath.",
      "Odporność na ogień nie jest potrzebna na 80 poziomie - liczy się ekwipunek i rozstawienie.",
    },
    trivia = {
      "Onyksja jest córką Deathwinga. W Stormwind udawała Lady Katranę Prestor, doradczynię młodego króla.",
      "Słynne nagranie gildii wipującej na Onyksji (2005) z tekstem 'Many whelps! Handle it!' i '50 DKP minus!' to jeden z najbardziej znanych memów WoW.",
      "W 3.2.2 Onyksja dostała 80 poziom, a z niej mógł wypaść rzadki wierzchowiec Reins of the Onyxian Drake - ukłon na 5-lecie gry.",
      "W klasycznym WoW Leże Onyksji było raidem na 40 osób i wymagało długiego łańcucha questów (attunement).",
    },
  },
  bosses = {
    {
      key = "onyxia",
      npc = { 10184 },
      en = {
        name = "Onyxia",
        keys = {
          "P1 (100-65%): tank faces Onyxia away from the raid, nobody stands in front or behind (Cleave, Tail Sweep).",
          "P2 (65-40%): she flies. Spread on the sides, NEVER stand in the line of Deep Breath. AoE the whelps from the caves.",
          "P2: Lair Guards spawn - an off-tank picks them up and keeps them away from the raid (Blast Nova).",
          "P3 (40%): she lands - tank her again, everyone behind her flanks. Bellowing Roar fears: use Fear Ward / Tremor Totem.",
          "P3: lava eruptions from cracks in the floor - keep moving off the cracks.",
        },
        tank = "P1: pull Onyxia to the back wall facing north, side-step tail.\nP2: off-tank collects Lair Guards (pick them up fast, they hit hard and use Blast Nova) and tanks them away from the raid.\nP3: main tank picks Onyxia up where she lands, facing her away. Fear Ward / Tremor Totem on the tank helps a lot.",
        heal = "P1 is mostly tank healing. In P2 expect raid damage from Fireballs and Deep Breath mistakes; keep the off-tank on Guards alive. In P3 Bellowing Roar fears everyone - pre-HoT the tank before each roar.",
        dps = "P1: attack from the sides only. P2: ranged nuke Onyxia, melee and AoE classes kill whelps first. P3: return to Onyxia, avoid cracks and fire. Don't pull aggro right after she lands - give the tank 2-3 seconds.",
        lead = "Assign one off-tank for Lair Guards and 2-3 AoE players per whelp cave. Mark the tank with Skull and the Guard tank with Square. Tell the raid where to stand in P2 (sides, not centre) BEFORE the pull. Call 'Deep Breath!' on the raid warning when she inhales.",
        trivia = { "Onyxia's Deep Breath one-shot many vanilla raids; she was the first raid boss most players ever saw." },
      },
      pl = {
        name = "Onyksja",
        keys = {
          "F1 (100-65%): tank obraca Onyksję od raidu, nikt nie stoi przed nią ani za nią (Cleave, Tail Sweep).",
          "F2 (65-40%): Onyksja lata. Rozstawcie się przy ścianach, NIGDY w linii Deep Breath. AoE na whelpy z jaskiń.",
          "F2: pojawiają się Lair Guardy - offtank je zbiera i trzyma z dala od raidu (Blast Nova).",
          "F3 (40%): ląduje - tank znów ją bierze, reszta z boków. Bellowing Roar straszy: Fear Ward / Tremor Totem.",
          "F3: lawa wybucha ze szczelin w podłodze - schodźcie ze szczelin.",
        },
        tank = "F1: ustaw Onyksję przy tylnej ścianie, przodem od raidu, uważaj na ogon.\nF2: offtank zbiera Lair Guardy (szybko, mocno biją i używają Blast Nova) i trzyma je z dala od raidu.\nF3: main tank bierze Onyksję tam, gdzie wyląduje, i odwraca ją od raidu. Fear Ward / Tremor Totem na tanku bardzo pomaga.",
        heal = "F1 to głównie leczenie tanka. W F2 obrażenia na raid od Fireballi i błędów przy Deep Breath; pilnuj offtanka na Guardach. W F3 Bellowing Roar straszy wszystkich - wrzuć HoTy na tanka przed każdym roarem.",
        dps = "F1: bij tylko z boków. F2: rangedzi biją Onyksję, melee i klasy z AoE najpierw whelpy. F3: wracajcie na Onyksję, unikajcie szczelin i ognia. Nie zrywaj aggro tuż po lądowaniu - daj tankowi 2-3 sekundy.",
        lead = "Przydziel jednego offtanka na Lair Guardy i 2-3 osoby z AoE na każdą jaskinię. Oznacz tanka Czaszką, a tanka Guardów Kwadratem. PRZED pullem powiedz, gdzie stać w F2 (przy ścianach, nie na środku). Ogłaszaj 'Deep Breath!' na raid warningu, gdy nabiera powietrza.",
        trivia = { "Deep Breath Onyksji zabił niezliczone raidy w klasyku; dla wielu graczy był to pierwszy boss raidowy w życiu." },
      },
    },
  },
})
