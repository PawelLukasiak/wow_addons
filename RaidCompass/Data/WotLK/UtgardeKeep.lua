-- RaidCompass data: Utgarde Keep
local RC = RaidCompass

RC:RegisterInstance({
  key = "UK",
  order = 500,
  cat = "wotlk_d",
  level = "69-72",
  maps = { "UtgardeKeep" },
  zones = { "Utgarde Keep" },
  en = {
    name = "Utgarde Keep",
    info = "5-player dungeon in Howling Fjord, on the cliffs above Utgarde between Valgarde and Vengeance Landing. Three encounters: Prince Keleseth, Skarvald and Dalronn, Ingvar the Plunderer.",
    tips = {
      "The first WotLK dungeon - a good place to teach new players to wait for the tank and to stay out of frontal attacks.",
      "Dragonflayer trash hits hard in groups; pull packs one at a time and kill casters first.",
      "Forge areas between bosses have fire on the floor - path around it, not through it.",
      "Pick up the Howling Fjord dungeon quests at Valgarde / Vengeance Landing before entering.",
    },
    trivia = {
      "Utgarde is the seat of the Dragonflayer vrykul, who pledged themselves to the Lich King.",
      "Prince Keleseth is one of the San'layn, the darkfallen princes; he returns later as one of the Blood Princes in Icecrown Citadel.",
      "The vrykul of the Dragonflayer clan breed and ride proto-drakes, which you can see chained in the keep.",
      "Ingvar the Plunderer is raised again as an undead by the val'kyr Annhylde the Caller in the middle of the fight.",
    },
  },
  pl = {
    name = "Utgarde Keep",
    info = "Loch na 5 osób w Howling Fjord, na klifach nad Utgarde między Valgarde a Vengeance Landing. Trzy walki: Prince Keleseth, Skarvald i Dalronn, Ingvar the Plunderer.",
    tips = {
      "Pierwszy loch WotLK - dobre miejsce, żeby nauczyć nowych graczy czekania na tanka i nie stania przed bossem.",
      "Trash Dragonflayer mocno bije w grupach; pulluj paczki pojedynczo i najpierw zabijaj casterów.",
      "W kuźniach między bossami na podłodze jest ogień - obchodźcie go, nie przechodźcie przez niego.",
      "Przed wejściem weź questy do lochu w Valgarde / Vengeance Landing.",
    },
    trivia = {
      "Utgarde to siedziba vrykuli z klanu Dragonflayer, którzy przysięgli wierność Lich Kingowi.",
      "Prince Keleseth należy do San'layn, książąt darkfallen; wraca później jako jeden z Blood Princes w Icecrown Citadel.",
      "Vrykule z klanu Dragonflayer hodują i dosiadają proto-draków, które widać przykute w twierdzy.",
      "Ingvar the Plunderer zostaje w trakcie walki wskrzeszony jako nieumarły przez val'kyr Annhylde the Caller.",
    },
  },
  bosses = {
    {
      key = "keleseth",
      npc = { 23953 },
      en = {
        name = "Prince Keleseth",
        keys = {
          "Frost Tomb: a player gets frozen in an ice block - DPS break the tomb fast.",
          "Vrykul Skeletons rise and keep reviving - AoE them down or ignore them and burn the prince.",
          "Shadow Bolt hits the tank hard - healers keep the tank topped.",
        },
        lead = "Short tank-and-spank. Tell the DPS who breaks Frost Tombs and whether to AoE skeletons or focus the prince.",
        hard = "Heroic achievement 'On The Rocks': kill Keleseth without breaking any Frost Tomb - heal the frozen player through it instead.",
        trivia = { "Keleseth carries the Frost Tomb trick into Icecrown Citadel's Blood Prince Council." },
      },
      pl = {
        name = "Prince Keleseth",
        keys = {
          "Frost Tomb: gracz zostaje zamrożony w bloku lodu - DPS szybko rozbija grobowiec.",
          "Vrykul Skeletons wstają i ożywają ponownie - AoE na nie albo ignorujcie je i bijcie księcia.",
          "Shadow Bolt mocno bije tanka - healerzy trzymają tanka na pełnym HP.",
        },
        lead = "Krótka walka tank-and-spank. Powiedz DPS, kto rozbija Frost Tomb i czy AoE na szkielety, czy skupienie na księciu.",
        hard = "Achievement heroic 'On The Rocks': zabij Keleseth bez rozbijania żadnego Frost Tomb - leczcie zamrożonego gracza przez lód.",
        trivia = { "Keleseth przenosi swój Frost Tomb do walki z Blood Prince Council w Icecrown Citadel." },
      },
    },
    {
      key = "skarvald",
      npc = { 24200, 24201 },
      killAll = true,
      en = {
        name = "Skarvald the Constructor & Dalronn the Controller",
        keys = {
          "Two bosses at once: Skarvald (melee, Charge, Stone Strike) and Dalronn (caster, Shadow Bolt, Debilitate).",
          "The first one killed comes back as a ghost and keeps fighting until the second dies - focus one, then the other.",
          "Tank picks up both; ranged interrupt or kill Dalronn first so his Shadow Bolts stop.",
        },
        lead = "Pick a kill order before the pull (usually Dalronn first) and mark it. The fight ends only when both are dead.",
        hard = "On heroic Dalronn also summons skeletons - kill them or keep them on the tank.",
      },
      pl = {
        name = "Skarvald the Constructor & Dalronn the Controller",
        keys = {
          "Dwaj bossowie naraz: Skarvald (melee, Charge, Stone Strike) i Dalronn (caster, Shadow Bolt, Debilitate).",
          "Pierwszy zabity wraca jako duch i walczy, dopóki drugi nie zginie - skupcie jednego, potem drugiego.",
          "Tank bierze obu; rangedzi przerywają albo zabijają najpierw Dalronna, żeby skończyły się Shadow Bolty.",
        },
        lead = "Ustal kolejność przed pullem (zwykle najpierw Dalronn) i oznacz cel. Walka kończy się dopiero, gdy obaj zginą.",
        hard = "Na heroicu Dalronn przyzywa też szkielety - zabijajcie je albo trzymajcie na tanku.",
      },
    },
    {
      key = "ingvar",
      npc = { 23954, 23980 },
      kill = { 23980 },
      en = {
        name = "Ingvar the Plunderer",
        keys = {
          "Smash / Dark Smash: big frontal cast - tank side-steps, nobody stands in front of him.",
          "Staggering Roar / Dreadful Roar: AoE damage on the group - healers be ready.",
          "He 'dies' once and is raised by Annhylde as undead with new abilities - the fight is not over yet.",
          "Undead phase: Shadow Axe spins on the floor - move away from it. Woe Strike lowers healing on the tank.",
        },
        tank = "Face him away from the group. When he starts casting Smash, step to the side behind him; it is avoidable. Expect a short pause when he is raised - pick him up again immediately.",
        lead = "Warn the group that there are two phases. Save cooldowns (Heroism/Bloodlust) for the undead phase on heroic.",
        hard = "Heroic Smash and Dark Smash can one-shot the tank - sidestepping is mandatory. Enrage makes the undead phase a healing check.",
        trivia = { "Annhylde the Caller is a val'kyr; resurrecting fallen vrykul for the Lich King is the val'kyr's main role in Northrend." },
      },
      pl = {
        name = "Ingvar the Plunderer",
        keys = {
          "Smash / Dark Smash: duży cast przed sobą - tank uskakuje w bok, nikt nie stoi przed bossem.",
          "Staggering Roar / Dreadful Roar: obrażenia AoE na grupę - healerzy w gotowości.",
          "Raz 'ginie' i Annhylde wskrzesza go jako nieumarłego z nowymi umiejętnościami - to jeszcze nie koniec.",
          "Faza nieumarła: Shadow Axe kręci się po podłodze - odsuńcie się. Woe Strike zmniejsza leczenie tanka.",
        },
        tank = "Obróć go od grupy. Gdy zaczyna castować Smash, zejdź w bok za niego; da się go uniknąć. Po wskrzeszeniu jest krótka przerwa - od razu go podnieś.",
        lead = "Uprzedź grupę, że są dwie fazy. Na heroicu zostaw cooldowny (Heroism/Bloodlust) na fazę nieumarłą.",
        hard = "Na heroicu Smash i Dark Smash mogą zabić tanka jednym ciosem - unikanie jest obowiązkowe. Enrage robi z fazy nieumarłej test healerów.",
        trivia = { "Annhylde the Caller to val'kyr; wskrzeszanie poległych vrykuli dla Lich Kinga to główne zadanie val'kyr w Northrend." },
      },
    },
  },
})
