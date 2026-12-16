-- RaidCompass data: Ahn'kahet: The Old Kingdom
local RC = RaidCompass

RC:RegisterInstance({
  key = "AK",
  order = 506,
  cat = "wotlk_d",
  level = "73-75",
  maps = { "Ahnkahet" },
  zones = { "Ahn'kahet: The Old Kingdom" },
  en = {
    name = "Ahn'kahet: The Old Kingdom",
    info = "5-player dungeon in Dragonblight, entered through the Pit of Narjun next to Azjol-Nerub. Bosses: Elder Nadox, Prince Taldaram, Jedoga Shadowseeker, Amanitar (heroic only) and Herald Volazj.",
    tips = {
      "Prince Taldaram's platform is opened by clicking the two glowing spheres (Ancient Devices) near Nadox's area.",
      "Amanitar (heroic) is optional and sits in a side cave - decide before the run whether to do him.",
      "Deep, dark caverns with many faceless and nerubian packs - watch for patrols and keep line of sight on the healer.",
    },
    trivia = {
      "Ahn'kahet is the oldest part of the nerubian kingdom, taken over by the Faceless Ones serving the Old God Yogg-Saron.",
      "Jedoga Shadowseeker leads the Twilight's Hammer cultists who sacrifice themselves to the Old Gods.",
      "Prince Taldaram is one of the San'layn and later returns as a Blood Prince in Icecrown Citadel.",
      "Herald Volazj is a faceless one; his Insanity phase splits the party into separate realities where you fight copies of your friends.",
    },
  },
  pl = {
    name = "Ahn'kahet: The Old Kingdom",
    info = "Loch na 5 osób w Dragonblight, wejście przez Pit of Narjun obok Azjol-Nerub. Bossowie: Elder Nadox, Prince Taldaram, Jedoga Shadowseeker, Amanitar (tylko heroic) i Herald Volazj.",
    tips = {
      "Platformę Prince'a Taldarama otwiera się, klikając dwie świecące kule (Ancient Devices) w okolicy Nadoxa.",
      "Amanitar (heroic) jest opcjonalny i siedzi w bocznej jaskini - zdecydujcie przed runem, czy go robicie.",
      "Głębokie, ciemne jaskinie z wieloma paczkami faceless i nerubian - uważajcie na patrole i pilnujcie widoczności healera.",
    },
    trivia = {
      "Ahn'kahet to najstarsza część królestwa nerubian, przejęta przez Faceless Ones służących Staremu Bogu Yogg-Saronowi.",
      "Jedoga Shadowseeker przewodzi kultystom Twilight's Hammer, którzy poświęcają się Starym Bogom.",
      "Prince Taldaram należy do San'layn i wraca później jako Blood Prince w Icecrown Citadel.",
      "Herald Volazj to faceless; jego faza Insanity dzieli drużynę na osobne rzeczywistości, w których walczy się z kopiami przyjaciół.",
    },
  },
  bosses = {
    {
      key = "nadox",
      npc = { 29309 },
      en = {
        name = "Elder Nadox",
        keys = {
          "Ahn'kahar Swarmers spawn constantly - AoE them down.",
          "An Ahn'kahar Guardian spawns and gives Nadox a damage-reduction aura - kill the Guardian fast.",
          "Brood Plague: nature DoT on a player - cure it if you can.",
        },
        lead = "Have the AoE classes handle the swarmers and everyone swap to the Guardian when it appears.",
        hard = "Heroic: Brood Rage enrages a swarmer. Achievement 'Respect Your Elders': kill Nadox without killing any Ahn'kahar Guardian - tank Nadox out of the Guardian's aura instead.",
      },
      pl = {
        name = "Elder Nadox",
        keys = {
          "Ahn'kahar Swarmers pojawiają się bez przerwy - AoE na nie.",
          "Pojawia się Ahn'kahar Guardian i daje Nadoxowi aurę zmniejszającą obrażenia - szybko zabijcie Guardiana.",
          "Brood Plague: DoT natury na graczu - zdejmujcie, jeśli możecie.",
        },
        lead = "Klasy z AoE zajmują się swarmerami, a wszyscy przełączają się na Guardiana, gdy się pojawi.",
        hard = "Heroic: Brood Rage wpienia swarmera. Achievement 'Respect Your Elders': zabij Nadoxa bez zabijania Ahn'kahar Guardiana - zamiast tego tank wyciąga Nadoxa poza aurę Guardiana.",
      },
    },
    {
      key = "taldaram",
      npc = { 29308 },
      en = {
        name = "Prince Taldaram",
        keys = {
          "Click both Ancient Devices (glowing spheres) to drop his shield and bring him down.",
          "Conjure Flame Sphere: fire orbs move out from him - step away from them.",
          "Vanish then Embrace of the Vampyr: he feeds on a player - burst him to break it.",
          "Bloodthirst heals him - keep DPS high.",
        },
        lead = "Keep the group close enough that DPS can reach him fast when he Embraces someone.",
      },
      pl = {
        name = "Prince Taldaram",
        keys = {
          "Kliknijcie oba Ancient Devices (świecące kule), żeby zdjąć jego tarczę i ściągnąć go na dół.",
          "Conjure Flame Sphere: ogniste kule lecą od niego - odsuńcie się od nich.",
          "Vanish, potem Embrace of the Vampyr: żywi się graczem - zbijcie mu HP burstem, żeby to przerwać.",
          "Bloodthirst go leczy - trzymajcie wysoki DPS.",
        },
        lead = "Trzymaj grupę na tyle blisko, żeby DPS szybko dobiegli do niego, gdy łapie kogoś Embrace.",
      },
    },
    {
      key = "jedoga",
      npc = { 29310 },
      en = {
        name = "Jedoga Shadowseeker",
        keys = {
          "She periodically flies up and picks a Twilight Volunteer - kill the chosen volunteer before it reaches her.",
          "If the sacrifice succeeds she gets a big damage buff (Gift of the Herald).",
          "Cyclone Strike: melee step out. Thundershock and Lightning Bolt hit the group.",
        },
        lead = "Assign one ranged DPS to kill the chosen volunteer every time she flies up.",
        hard = "Achievement 'Volunteer Work': kill Jedoga on heroic without killing any Twilight Volunteers - let the sacrifices happen and heal through the buff.",
      },
      pl = {
        name = "Jedoga Shadowseeker",
        keys = {
          "Co jakiś czas wzlatuje i wybiera Twilight Volunteera - zabijcie wybranego, zanim do niej dojdzie.",
          "Jeśli ofiara się uda, dostaje duży buff do obrażeń (Gift of the Herald).",
          "Cyclone Strike: melee wychodzą. Thundershock i Lightning Bolt biją w grupę.",
        },
        lead = "Wyznacz jednego rangeda do zabijania wybranego ochotnika za każdym razem, gdy wzlatuje.",
        hard = "Achievement 'Volunteer Work': zabij Jedogę na heroicu bez zabijania Twilight Volunteers - pozwólcie na ofiary i przeleczcie buff.",
      },
    },
    {
      key = "amanitar",
      npc = { 30258 },
      en = {
        name = "Amanitar",
        keys = {
          "Heroic only. Mini shrinks everyone - kill a Healthy Mushroom and stand in its spores (Potent Fungus) to remove it.",
          "Do NOT kill Poisonous Mushrooms near the group - their cloud hurts.",
          "Entangling Roots and Bash on the tank - otherwise a simple fight.",
        },
        lead = "Tell the group which mushrooms are which before the pull (healthy vs poisonous).",
      },
      pl = {
        name = "Amanitar",
        keys = {
          "Tylko heroic. Mini zmniejsza wszystkich - zabij Healthy Mushroom i stań w jego zarodnikach (Potent Fungus), żeby to zdjąć.",
          "NIE zabijajcie Poisonous Mushroom przy grupie - ich chmura boli.",
          "Entangling Roots i Bash na tanku - poza tym prosta walka.",
        },
        lead = "Przed pullem powiedz grupie, które grzyby są które (zdrowe vs trujące).",
      },
    },
    {
      key = "volazj",
      npc = { 29311 },
      en = {
        name = "Herald Volazj",
        keys = {
          "Insanity (at 66% and 33%): each player is phased alone and fights shadow copies of the other party members.",
          "Kill all copies in your phase to return - use your best single-target and survival skills.",
          "Mind Flay and Shadow Bolt Volley between phases - healers keep everyone up.",
        },
        lead = "Explain Insanity before the pull: kill the copies of your party members, the healer's copies are the hardest for DPS.",
        hard = "Achievement 'Quick Demise': kill Volazj on heroic in under 2 minutes.",
      },
      pl = {
        name = "Herald Volazj",
        keys = {
          "Insanity (na 66% i 33%): każdy gracz trafia sam do osobnej fazy i walczy z cienistymi kopiami reszty drużyny.",
          "Zabij wszystkie kopie w swojej fazie, żeby wrócić - używaj najlepszych umiejętności single-target i przetrwania.",
          "Mind Flay i Shadow Bolt Volley między fazami - healerzy pilnują wszystkich.",
        },
        lead = "Przed pullem wyjaśnij Insanity: zabijacie kopie członków drużyny, kopie healera są najtrudniejsze dla DPS.",
        hard = "Achievement 'Quick Demise': zabij Volazja na heroicu w mniej niż 2 minuty.",
      },
    },
  },
})
