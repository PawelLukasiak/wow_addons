-- RaidCompass: fastest route through every instance, posted on /p by the "Droga PL" and
-- "Route EN" buttons. Each step is one chat line: max 240 bytes, no "|" and no line breaks.
local RC = RaidCompass
RC.routes = {}
local function R(key, pl, en) RC.routes[key] = { pl = pl, en = en } end

---------------------------------------------------------------------------
-- Classic dungeons
---------------------------------------------------------------------------
R("RFC", {
  "Schodzimy główną jaskinią przez troggi, Oggleflint stoi po drodze.",
  "Dalej do komnaty z lawą, na środku stoi Taragaman the Hungerer.",
  "Na końcu, u kultystów Searing Blade: Jergosh the Invoker i Bazzalan.",
}, {
  "Follow the main cave down through the troggs, Oggleflint is on the way.",
  "Go on to the lava chamber, Taragaman the Hungerer stands in the middle.",
  "At the end, among the Searing Blade cultists: Jergosh the Invoker and Bazzalan.",
})
R("WC", {
  "Potrzebne są 4 Fanglordy: Lady Anacondra, Lord Cobrahn, Lord Pythas i Lord Serpentis.",
  "Najpierw dolne korytarze (Anacondra, Cobrahn, Pythas), potem górą do Serpentisa.",
  "Pomijamy Kresha, Skuma, Verdana i Faerie Dragona, jeśli nikt ich nie potrzebuje.",
  "Po 4 Fanglordach wracamy na start, gadamy z Disciple of Naralex i go eskortujemy.",
  "Przy śpiącym Naralexie bronimy ucznia przed falami, na końcu wychodzi Mutanus the Devourer.",
}, {
  "We need the 4 Fanglords: Lady Anacondra, Lord Cobrahn, Lord Pythas and Lord Serpentis.",
  "Lower tunnels first (Anacondra, Cobrahn, Pythas), then the upper path to Serpentis.",
  "Skip Kresh, Skum, Verdan and the Faerie Dragon unless somebody needs them.",
  "After the 4 Fanglords go back to the start, talk to the Disciple of Naralex and escort him.",
  "Protect him from the waves next to sleeping Naralex, Mutanus the Devourer comes last.",
})
R("DM", {
  "Cały czas prosto kopalnią: Rhahk'Zor, potem Sneed w tartaku i Gilnid w odlewni.",
  "Miner Johnson jest w bocznym tunelu, pomijamy.",
  "Za Gilnidem bierzemy proch (Defias Gunpowder) ze skrzyni i strzelamy z armaty w żelazne drzwi.",
  "W zatoce wchodzimy na statek: Mr. Smite na trapie, wyżej Captain Greenskin.",
  "Na górnym pokładzie Edwin VanCleef. Cookie na statku jest opcjonalny.",
}, {
  "Straight through the mine: Rhahk'Zor, then Sneed in the mast room and Gilnid in the foundry.",
  "Miner Johnson is in a side tunnel, skip him.",
  "Past Gilnid loot the Defias Gunpowder and fire the cannon at the iron door.",
  "In the cove board the ship: Mr. Smite on the ramp, Captain Greenskin higher up.",
  "Edwin VanCleef is on the top deck. Cookie on the ship is optional.",
})
R("SFK", {
  "Najpierw cele: zabijamy Rethilgore'a i uwalniamy więźnia, który otworzy drzwi na dziedziniec.",
  "Przez dziedziniec i kuchnię (Razorclaw), potem jadalnia (Baron Silverlaine) i Commander Springvale.",
  "Murami na górę: Odo the Blindwatcher, potem Fenrus the Devourer.",
  "Po Fenrusie zabijamy voidwalkery Arugala, dalej Wolf Master Nandos i jego wilki.",
  "Na szczycie wieży Archmage Arugal.",
}, {
  "Cells first: kill Rethilgore and free the prisoner, he opens the courtyard door.",
  "Through the courtyard and kitchen (Razorclaw), then the dining hall (Baron Silverlaine) and Commander Springvale.",
  "Up along the walls: Odo the Blindwatcher, then Fenrus the Devourer.",
  "After Fenrus kill Arugal's voidwalkers, then Wolf Master Nandos and his wolves.",
  "Archmage Arugal is at the top of the tower.",
})
R("BFD", {
  "Od wejścia korytarzem do wody i po filarach na drugą stronę. Ghamoo-ra i Lady Sarevess są opcjonalni.",
  "Dalej przez murloki (Gelihast) do świątyni Twilight's Hammer.",
  "W świątyni zabijamy Twilight Lorda Kelrisa.",
  "Zapalamy 4 ognie przy posągu, najlepiej po jednym, bo każdy woła falę mobów.",
  "Po 4 falach otwierają się drzwi do Aku'mai, ostatniego bossa.",
}, {
  "From the entrance to the water, then jump the pillars across. Ghamoo-ra and Lady Sarevess are optional.",
  "Go through the murlocs (Gelihast) to the Twilight's Hammer temple.",
  "Kill Twilight Lord Kelris in the temple.",
  "Light the 4 fires by the statue, best one at a time, each one calls a wave.",
  "After 4 waves the door to Aku'mai, the last boss, opens.",
})
R("STOCKS", {
  "Jeden korytarz z celami po bokach. Idziemy środkiem i ciągniemy tylko to, co stoi na drodze.",
  "Targorr, Kam Deepfury i Hamhock są po drodze lub w celach, bijemy ich przy okazji.",
  "Celem jest Bazil Thredd w głębi więzienia. Dextren Ward i Bruegal są opcjonalni.",
}, {
  "One corridor with cells on the sides. Stay in the middle and pull only what blocks the way.",
  "Targorr, Kam Deepfury and Hamhock are on the way or in the cells, kill them as we pass.",
  "The goal is Bazil Thredd deep in the prison. Dextren Ward and Bruegal are optional.",
})
R("SMGY", {
  "Przez salę tortur (Interrogator Vishas jest opcjonalny) wychodzimy na cmentarz.",
  "Idziemy przez cmentarz prosto do krypty, boczne grupy omijamy.",
  "Ironspine, Azshir i Fallen Champion to rzadkie moby, bijemy je tylko, gdy są.",
  "Na końcu krypty stoi Bloodmage Thalnos.",
}, {
  "Through the torture chamber (Interrogator Vishas is optional) and out to the graveyard.",
  "Cross the graveyard straight to the crypt, avoid the side packs.",
  "Ironspine, Azshir and Fallen Champion are rare spawns, kill them only if they are up.",
  "Bloodmage Thalnos is at the end of the crypt.",
})
R("GNOMER", {
  "Najszybciej tylnym wejściem, jeśli ktoś ma Workshop Key. Grubbisa przy głównym wejściu pomijamy.",
  "Schodzimy do Hall of Gears, Viscous Fallout jest opcjonalny.",
  "Dalej Launch Bay (Electrocutioner 6000) i Engineering Labs (Crowd Pummeler 9-60).",
  "Na samym dole, w Tinkers' Court, Mekgineer Thermaplugg.",
  "W walce wciskamy przyciski przy kolumnach, żeby zatrzymać bomby.",
}, {
  "Fastest through the back door if somebody has a Workshop Key. Skip Grubbis at the main entrance.",
  "Go down to the Hall of Gears, Viscous Fallout is optional.",
  "Then the Launch Bay (Electrocutioner 6000) and Engineering Labs (Crowd Pummeler 9-60).",
  "At the very bottom, in Tinkers' Court, is Mekgineer Thermaplugg.",
  "During the fight press the buttons on the pillars to stop the bombs.",
})
R("SMLIB", {
  "Prosto przez krużganki, na dziedzińcu Houndmaster Loksey z psami.",
  "Dalej galerią przez bibliotekę do ostatniej sali, bocznych grup nie ciągniemy.",
  "Na końcu Arcanist Doan. Gdy zaczyna Detonation, odbiegamy od niego.",
  "W skrzyni za nim jest Scarlet Key do Armory i Cathedral.",
}, {
  "Straight through the cloister, Houndmaster Loksey and his dogs are in the yard.",
  "Then along the gallery through the library to the last room, leave the side packs.",
  "Arcanist Doan is at the end. Run away from him when he casts Detonation.",
  "The chest behind him holds the Scarlet Key for the Armory and Cathedral.",
})
R("RFK", {
  "Celem jest Charlga Razorflank. Roogug, Aggem Thorncurse i Jargba są opcjonalni.",
  "Idziemy głównym szlakiem przez obozy do Overlorda Ramtuska.",
  "Zabijamy Ward Keepery, wtedy znika bariera na drodze do Agathelosa.",
  "Za Agathelosem przez jaskinię nietoperzy i na górę do Charlgi Razorflank.",
}, {
  "The goal is Charlga Razorflank. Roogug, Aggem Thorncurse and Jargba are optional.",
  "Follow the main trail through the camps to Overlord Ramtusk.",
  "Kill the Ward Keepers to remove the barrier on the way to Agathelos.",
  "Past Agathelos go through the bat cave and up to Charlga Razorflank.",
})
R("SMARM", {
  "Jedna droga: korytarzem przez sale treningowe, bez skrótów.",
  "Uciekające moby dobijamy albo spowalniamy, żeby nie sprowadziły kolejnych grup.",
  "Na końcu Herod. Gdy zaczyna Whirlwind, wszyscy odbiegają.",
  "Po śmierci Heroda wbiega grupa Scarlet Trainee, tank i AoE na schodach.",
}, {
  "One way only: follow the corridor through the training halls, no shortcuts.",
  "Finish or slow runners so they do not bring more packs.",
  "Herod is at the end. Everybody runs out when he starts Whirlwind.",
  "After Herod dies a group of Scarlet Trainees rushes in, tank and AoE them on the stairs.",
})
R("SMCATH", {
  "Przez ogród z fontanną prosto do drzwi katedry, boczne grupy omijamy.",
  "W katedrze najpierw czyścimy nawę, bo Mograine woła pomoc.",
  "Scarlet Commander Mograine, potem wychodzi Whitemane i go wskrzesza, bijemy ją pierwszą.",
  "Fairbanks siedzi w ukrytym pokoju obok ołtarza, opcjonalnie.",
}, {
  "Through the fountain garden straight to the cathedral door, avoid the side packs.",
  "Clear the nave first, Mograine calls for help.",
  "Scarlet Commander Mograine, then Whitemane comes out and resurrects him, kill her first.",
  "Fairbanks is in a hidden room near the altar, optional.",
})
R("RFD", {
  "Tuten'kash (3 razy gong) jest opcjonalny, pomijamy go, jeśli się spieszymy.",
  "Plaguemaw wymaga eskorty Belnistrasza, też pomijamy.",
  "Idziemy przez Bone Pile, gdzie Mordresh Fire Eye stoi wśród szkieletów.",
  "Potem spiralą na górę obok Gluttona do Amnennara the Coldbringera na szczycie.",
}, {
  "Tuten'kash (ring the gong 3 times) is optional, skip him if we are in a hurry.",
  "Plaguemaw needs the Belnistrasz escort, skip that too.",
  "Go through the Bone Pile, Mordresh Fire Eye stands among the skeletons.",
  "Then up the spiral past Glutton to Amnennar the Coldbringer at the top.",
})
R("ULDA", {
  "Ironaya (kostur w sali mapy) jest opcjonalna. Bez niej idziemy prosto do Hall of the Keepers.",
  "Przy ołtarzu klikają 3 osoby naraz i bijemy Stone Keepery po kolei, wtedy otwierają się drzwi.",
  "Dalej Ancient Stone Keeper i Galgann Firehammer. Grimlok jest z boku, pomijamy.",
  "Na końcu Archaedas: ołtarz też aktywują 3 osoby naraz.",
}, {
  "Ironaya (staff in the Map Room) is optional. Without her go straight to the Hall of the Keepers.",
  "3 people click the altar together, then kill the Stone Keepers one by one to open the door.",
  "Then Ancient Stone Keeper and Galgann Firehammer. Grimlok is off to the side, skip him.",
  "Archaedas is last: his altar also needs 3 people at once.",
})
R("ZF", {
  "Najszybciej prosto do piramidy. Antu'sul, Theka, Zum'rah, Velratha i Gahz'rilla są opcjonalni.",
  "Na szczycie zabijamy Sandfury Executionera, bierzemy klucz i otwieramy klatki.",
  "Bronimy schodów przed falami trolli razem z ekipą Bly'a, na końcu Nekrum i Sezz'ziz.",
  "Prosimy Weegliego, żeby wysadził bramę. Z Bly'em gadamy tylko, gdy chcemy z nim walczyć.",
  "Za bramą Chief Ukorz Sandscalp, ostatni boss.",
}, {
  "Fastest is straight to the pyramid. Antu'sul, Theka, Zum'rah, Velratha and Gahz'rilla are optional.",
  "At the top kill the Sandfury Executioner, take the key and open the cages.",
  "Hold the stairs against the troll waves with Bly's crew, Nekrum and Sezz'ziz come last.",
  "Ask Weegli to blow the gate. Talk to Bly only if you want to fight him.",
  "Chief Ukorz Sandscalp, the last boss, is behind the gate.",
})
R("MARA", {
  "Najszybciej portalem Scepter of Celebras prosto do wewnętrznej części przy wodospadach.",
  "Bez berła: stroną pomarańczową (Noxxion, Razorlash) albo fioletową (Vyletongue) do Celebrasa.",
  "Na dole skaczemy z wodospadu do jeziora. Landslide i Gizlock są opcjonalni.",
  "Rotgrip pływa w jeziorze, można go ominąć. Dalej do Princess Theradras, ostatniego bossa.",
}, {
  "Fastest is the Scepter of Celebras portal straight to the inner part by the waterfalls.",
  "No scepter: orange side (Noxxion, Razorlash) or purple side (Vyletongue) to Celebras.",
  "Jump down the waterfall into the lake. Landslide and Gizlock are optional.",
  "Rotgrip swims in the lake and can be avoided. Go on to Princess Theradras, the last boss.",
})
R("ST", {
  "Najpierw 6 trolli na balkonach górnego pierścienia, to zdejmuje barierę Jammal'ana.",
  "Potem Jammal'an the Prophet i Ogom w jego komnacie.",
  "Schodzimy do smoków: Morphaz i Hazzas, za nimi Shade of Eranikus, ostatni boss.",
  "Atal'alarion (posągi na dole) i Avatar of Hakkar są opcjonalni, pomijamy.",
}, {
  "First the 6 trolls on the balconies of the upper ring, that removes Jammal'an's barrier.",
  "Then Jammal'an the Prophet and Ogom in his chamber.",
  "Go down to the dragons: Morphaz and Hazzas, behind them Shade of Eranikus, the last boss.",
  "Atal'alarion (statues at the bottom) and the Avatar of Hakkar are optional, skip them.",
})
R("BRD", {
  "Shadowforge Key bardzo skraca drogę. Bez niego przez Ring of Law i dalej w głąb miasta.",
  "General Angerforge, Golem Lord Argelmach, potem bar Grim Guzzler.",
  "W barze dajemy piwo Rocknotowi, rozbije beczkę i drzwi. Potem Ambassador Flamelash i The Seven.",
  "W Lyceum bierzemy 2 pochodnie z Shadowforge Flame Keeperów i zapalamy oba ognie, resztę mobów omijamy.",
  "Na końcu Magmus i Emperor Dagran Thaurissan. Boczni bossowie są opcjonalni.",
}, {
  "A Shadowforge Key saves a lot of time. Without it go through the Ring of Law and deeper into the city.",
  "General Angerforge, Golem Lord Argelmach, then the Grim Guzzler bar.",
  "Give ale to Rocknot in the bar, he breaks the keg and the door. Then Ambassador Flamelash and The Seven.",
  "In the Lyceum get 2 torches from the Shadowforge Flame Keepers and light both fires, avoid the other mobs.",
  "Magmus and Emperor Dagran Thaurissan are last. Side bosses are optional.",
})
R("LBRS", {
  "Od wejścia w dół do miasta orków. Highlord Omokk jest opcjonalny.",
  "Przez trolle: Shadow Hunter Vosh'gajin, potem War Master Voone.",
  "Dalej tunelami pająków (Mother Smolderweb) i obok Quartermastera Zigrisa.",
  "Legowisko worgów: Halycon i Gizrul. Za nimi Overlord Wyrmthalak, ostatni boss.",
  "Urok (przyzywany) pomijamy. Uwaga na krawędzie, na dole jest dużo mobów.",
}, {
  "From the entrance down to the orc city. Highlord Omokk is optional.",
  "Through the trolls: Shadow Hunter Vosh'gajin, then War Master Voone.",
  "Then the spider tunnels (Mother Smolderweb) and past Quartermaster Zigris.",
  "Worg den: Halycon and Gizrul. Behind them Overlord Wyrmthalak, the last boss.",
  "Skip Urok (summoned). Watch the ledges, there are many mobs below.",
})
R("DME", {
  "Zabijamy Zevrima Thornhoofa, dopiero wtedy pomoże nam Old Ironbark.",
  "Gadamy z Ironbarkiem, rozbije drzwi do Alzzina.",
  "Za drzwiami Alzzin the Wildshaper, ostatni boss.",
  "Hydrospawn i Lethtendris są opcjonalni. Pusillina gonimy tylko po Crescent Key.",
}, {
  "Kill Zevrim Thornhoof, only then will Old Ironbark help us.",
  "Talk to Ironbark, he breaks the door to Alzzin.",
  "Behind the door is Alzzin the Wildshaper, the last boss.",
  "Hydrospawn and Lethtendris are optional. Chase Pusillin only for the Crescent Key.",
})
R("DMW", {
  "Musimy wyłączyć 5 pylonów: przy każdym zabijamy strażników. Tendris Warpwood jest po drodze.",
  "Pylony są na dolnym i górnym poziomie. Illyanna i Magister Kalendris stoją na górze.",
  "Gdy wszystkie 5 zgaśnie, schodzimy do Immol'thara i zabijamy go.",
  "Potem do biblioteki, gdzie po śmierci Immol'thara atakuje nas Prince Tortheldrin.",
}, {
  "We must shut down 5 pylons: kill the guardians at each one. Tendris Warpwood is on the way.",
  "The pylons are on the lower and upper level. Illyanna and Magister Kalendris are upstairs.",
  "When all 5 are off go down to Immol'thar and kill him.",
  "Then to the library, Prince Tortheldrin turns hostile once Immol'thar is dead.",
})
R("DMN", {
  "Dziedzińcem do środka i dalej prosto do sali króla. Klucz do drzwi dziedzińca: Fengus lub skrzynia.",
  "Tribute run: strażników nie zabijamy, omijamy Mol'dara, Fengusa, Slip'kika i Kreega.",
  "Captain Kromcrush stoi przed królem, w tribute run przekonujemy go w przebraniu ogra.",
  "Na końcu King Gordok i Cho'Rush the Observer. Im więcej żywych strażników, tym lepsza skrzynia.",
}, {
  "Through the courtyard, inside and straight to the king's hall. Courtyard door key: Fengus or the chest.",
  "Tribute run: do not kill the guards, sneak past Mol'dar, Fengus, Slip'kik and Kreeg.",
  "Captain Kromcrush stands before the king, in a tribute run talk to him in the ogre suit.",
  "King Gordok and Cho'Rush the Observer are last. More guards alive means a better chest.",
})
R("UBRS", {
  "Czyścimy boczne pokoje z runami, wtedy otwierają się drzwi do Pyroguarda Emberseera.",
  "Zabijamy strażników Emberseera, klikamy ołtarz i zabijamy bossa.",
  "W sali jaj nie dotykamy Father Flame (Solakar jest opcjonalny) i nie budzimy smocząt.",
  "Arena: fale smoków, potem Warchief Rend Blackhand i Gyth. Goraluka i Jeda pomijamy.",
  "Za areną The Beast i na końcu General Drakkisath, adds ciągnie osobny tank.",
}, {
  "Clear the side rooms with the runes, that opens the door to Pyroguard Emberseer.",
  "Kill Emberseer's guards, click the altar and kill him.",
  "In the egg room do not touch the Father Flame (Solakar is optional) or wake the whelps.",
  "Arena: dragon waves, then Warchief Rend Blackhand and Gyth. Skip Goraluk and Jed.",
  "Past the arena The Beast, then General Drakkisath, an off-tank takes his adds.",
})
R("SCHOLO", {
  "Celem jest Gandling. Kirtonosa, Jandice, Vectusa, Marduka i Rasa pomijamy.",
  "Schodzimy do Rattlegore'a, z niego wypada klucz do Viewing Room.",
  "Dalej do sali z 3 bocznymi pokojami na górze i 3 na dole, w każdym jest jeden boss.",
  "Bijemy szóstkę: Malicia, Krastinov, Polkelt, Ravenian, Alexei Barov, Illucia Barov.",
  "Po szóstym na środku pojawia się Darkmaster Gandling, ostatni boss.",
}, {
  "The goal is Gandling. Skip Kirtonos, Jandice, Vectus, Marduk and Ras.",
  "Go down to Rattlegore, he drops the key to the Viewing Room.",
  "Then to the hall with 3 side rooms upstairs and 3 downstairs, one boss in each.",
  "Kill all six: Malicia, Krastinov, Polkelt, Ravenian, Alexei Barov, Illucia Barov.",
  "After the sixth Darkmaster Gandling, the last boss, appears in the middle.",
})
R("STRAT", {
  "Dwie części. Główna brama to strona Scarlet Crusade, boczna brama (Service Entrance) to strona Barona.",
  "Scarlet: Timmy, Cannon Master Willey, Archivist Galford i na końcu Balnazzar. The Unforgiven opcjonalnie.",
  "Baron: 3 ziguraty (Nerub'enkan, Baroness Anastari, Maleki), w każdym zabijamy bossa i akolitów.",
  "Po 3 ziguratach otwiera się brama do Slaughterhouse: abominacje i Ramstein the Gorger.",
  "Na końcu Baron Rivendare. Baron run ma limit 45 minut.",
}, {
  "Two parts. The main gate is the Scarlet Crusade side, the Service Entrance is the Baron side.",
  "Scarlet: Timmy, Cannon Master Willey, Archivist Galford and finally Balnazzar. The Unforgiven is optional.",
  "Baron: 3 ziggurats (Nerub'enkan, Baroness Anastari, Maleki), kill the boss and the acolytes in each.",
  "After 3 ziggurats the Slaughterhouse gate opens: abominations and Ramstein the Gorger.",
  "Baron Rivendare is last. The Baron run has a 45 minute limit.",
})

---------------------------------------------------------------------------
-- Classic raids
---------------------------------------------------------------------------
R("MC", {
  "Lucifron i Magmadar po drodze, potem Gehennas i Garr.",
  "Dalej Shazzrah, Baron Geddon, Sulfuron Harbinger i Golemagg.",
  "Runy przy 7 bossach (wszyscy oprócz Lucifrona) gasimy Aqual Quintessence.",
  "Po zgaszeniu run pojawia się Majordomo Executus. Potem gadamy z nim przy Ragnarosie.",
}, {
  "Lucifron and Magmadar on the way, then Gehennas and Garr.",
  "Next Shazzrah, Baron Geddon, Sulfuron Harbinger and Golemagg.",
  "Douse the runes of 7 bosses (all except Lucifron) with Aqual Quintessence.",
  "Once the runes are out Majordomo Executus appears. Then talk to him at Ragnaros.",
})
R("BWL", {
  "Jedna droga, bez skrótów: Razorgore (najpierw niszczymy jaja), zaraz za nim Vaelastrasz.",
  "Suppression Room: łotrzyki rozbrajają urządzenia, reszta idzie razem prosto do Broodlorda.",
  "Trzy smoki: Firemaw, Ebonroc, Flamegor.",
  "Chromaggus, potem balkon i Nefarian.",
}, {
  "One way, no shortcuts: Razorgore (destroy the eggs first), Vaelastrasz right behind him.",
  "Suppression Room: rogues disarm the devices, the rest moves together straight to Broodlord.",
  "Three drakes: Firemaw, Ebonroc, Flamegor.",
  "Chromaggus, then the balcony and Nefarian.",
})
R("ZG", {
  "Celem jest Hakkar. Każdy zabity kapłan go osłabia, więc bijemy całą piątkę.",
  "Kapłani: Jeklik, Venoxis, Mar'li, Thekal i Arlokk.",
  "Mandokir, Jin'do, Edge of Madness i Gahz'ranka są opcjonalni, pomijamy.",
  "Na końcu wchodzimy na ołtarz w środku miasta, do Hakkara.",
}, {
  "The goal is Hakkar. Every dead priest weakens him, so we kill all five.",
  "Priests: Jeklik, Venoxis, Mar'li, Thekal and Arlokk.",
  "Mandokir, Jin'do, Edge of Madness and Gahz'ranka are optional, skip them.",
  "Finally go up the altar in the middle of the city to Hakkar.",
})
R("AQ20", {
  "Kurinnaxx zaraz na początku, potem fale z Generalem Rajaxxem.",
  "Najszybciej od razu do Ossiriana. Moam, Buru i Ayamiss są opcjonalni.",
  "Ossirian: kitujemy go od kryształu do kryształu, żeby zdejmować Strength of Ossirian.",
}, {
  "Kurinnaxx right at the start, then the waves with General Rajaxx.",
  "Fastest is straight to Ossirian. Moam, Buru and Ayamiss are optional.",
  "Ossirian: kite him from crystal to crystal to remove Strength of Ossirian.",
})
R("AQ40", {
  "The Prophet Skeram na schodach, potem Battleguard Sartura i Fankriss. Bug Trio opcjonalnie.",
  "Dalej Princess Huhuran. Viscidusa w bocznej sali pomijamy.",
  "Twin Emperors, potem prosto do C'Thuna. Ouro jest opcjonalny.",
  "Między bossami używamy wierzchowców z Ahn'Qiraj.",
}, {
  "The Prophet Skeram on the stairs, then Battleguard Sartura and Fankriss. Bug Trio is optional.",
  "Next Princess Huhuran. Skip Viscidus in the side room.",
  "Twin Emperors, then straight to C'Thun. Ouro is optional.",
  "Use the Ahn'Qiraj mounts between bosses.",
})

---------------------------------------------------------------------------
-- The Burning Crusade dungeons
---------------------------------------------------------------------------
R("RAMPS", {
  "Murami przez grupy orków do Watchkeepera Gargolmara, najpierw bijemy jego healerów.",
  "Omor the Unscarred stoi na bocznej platformie, opcjonalnie.",
  "Na ostatniej platformie zabijamy strażników, wtedy przylatują Vazruden i Nazan.",
}, {
  "Along the walls through the orc packs to Watchkeeper Gargolmar, kill his healers first.",
  "Omor the Unscarred stands on a side platform, optional.",
  "On the last platform kill the sentries, then Vazruden and Nazan fly in.",
})
R("BF", {
  "Jedna droga: korytarzami do The Maker.",
  "Przy Broggoku ciągniemy dźwignię i bijemy orków z 4 cel, potem bossa. Uciekamy z trucizny.",
  "Dalej do Keli'dan the Breaker: bijemy kanałujących kultystów, potem jego. Odbiegamy od Burning Nova.",
}, {
  "One way: follow the corridors to The Maker.",
  "At Broggok pull the lever and kill the orcs from 4 cells, then the boss. Move out of the poison.",
  "On to Keli'dan the Breaker: kill the channelers, then him. Run out of Burning Nova.",
})
R("SP", {
  "Główną drogą przez obozy Coilfang do Mennu the Betrayer, w walce niszczymy jego totemy.",
  "Dalej wzdłuż wody do Rokmara the Crackler, boczne grupy omijamy.",
  "Na końcu, za polem z grzybami i nagami, Quagmirran.",
}, {
  "Main path through the Coilfang camps to Mennu the Betrayer, destroy his totems in the fight.",
  "Then along the water to Rokmar the Crackler, avoid the side packs.",
  "Quagmirran is at the end, past the last bog lords and naga.",
})
R("UB", {
  "Przez grzybowe jaskinie do Hungarfena, odsuwamy się od wybuchających grzybów.",
  "Dalej na platformę Ghaz'ana i po nim skok do wody, to skrót.",
  "Swamplord Musel'ek i jego niedźwiedź Claw, potem prosto w głąb do The Black Stalker.",
}, {
  "Through the fungal caves to Hungarfen, move away from the exploding mushrooms.",
  "Then to Ghaz'an's platform and after him jump into the water, it is a shortcut.",
  "Swamplord Musel'ek and his bear Claw, then straight on to The Black Stalker.",
})
R("MT", {
  "Jedna droga przez krypty: najpierw Pandemonius, nie bijemy go podczas Dark Shell.",
  "Dalej Tavarok, za nim grupy Ethereal.",
  "Na końcu Nexus-Prince Shaffar, bijemy pojawiające się Beacony. Yor (heroic) jest opcjonalny.",
}, {
  "One way through the crypts: Pandemonius first, do not hit him during Dark Shell.",
  "Then Tavarok, behind him the Ethereal packs.",
  "Nexus-Prince Shaffar is last, kill the beacons he spawns. Yor (heroic) is optional.",
})
R("AC", {
  "Jedna droga: korytarzami do Shirraka the Dead Watcher. W walce odbiegamy od Focus Fire.",
  "Dalej przez mosty z duchami, bijemy tylko grupy na drodze.",
  "Na końcu Exarch Maladaar, przy małym HP woła avatara.",
}, {
  "One way: corridors to Shirrak the Dead Watcher. Move out of Focus Fire in the fight.",
  "Then over the bridges with the ghosts, kill only the packs in the way.",
  "Exarch Maladaar is last, at low health he summons an avatar.",
})
R("OHB", {
  "Bierzemy bomby od Eroziona i lecimy smokiem do Durnholde.",
  "Podpalamy 5 domów więziennych, wtedy przychodzi Lieutenant Drake.",
  "Uwalniamy Thralla z lochu i eskortujemy go. Po drodze Captain Skarloc.",
  "Jedziemy z Thrallem do Tarren Mill, tam fale i Epoch Hunter. Thrall musi przeżyć.",
}, {
  "Take the bombs from Erozion and fly the drake to Durnholde.",
  "Burn the 5 internment lodges, then Lieutenant Drake shows up.",
  "Free Thrall from the dungeon and escort him. Captain Skarloc comes on the way.",
  "Ride with Thrall to Tarren Mill, waves and Epoch Hunter there. Thrall must survive.",
})
R("SETH", {
  "Przez sale Arakkoa do Darkweavera Sytha, w walce bijemy jego żywiołaki.",
  "Dalej korytarzem, uważamy na totemy i healerów. Anzu (heroic) wymaga druida, pomijamy.",
  "Na końcu Talon King Ikiss: na Arcane Explosion chowamy się za filarem.",
}, {
  "Through the Arakkoa halls to Darkweaver Syth, kill his elementals in the fight.",
  "Then down the corridor, watch the totems and healers. Anzu (heroic) needs a druid, skip him.",
  "Talon King Ikiss is last: hide behind a pillar for Arcane Explosion.",
})
R("BM", {
  "Stoimy w Black Morass, bronimy Medivha przed 18 portalami.",
  "Przy każdym portalu najpierw strażnik (Rift Keeper lub Rift Lord), 1 osoba pilnuje Medivha.",
  "Bossowie: portal 6 Chrono Lord Deja, 12 Temporus, 18 Aeonus.",
  "Szybkie zabicie strażnika przyspiesza kolejny portal.",
}, {
  "We stay in the Black Morass and defend Medivh against 18 portals.",
  "At each portal kill the guardian first (Rift Keeper or Rift Lord), 1 person watches Medivh.",
  "Bosses: portal 6 Chrono Lord Deja, 12 Temporus, 18 Aeonus.",
  "Killing the guardian quickly makes the next portal come sooner.",
})
R("MECH", {
  "Gatewatcher Gyro-Kill i Iron-Hand po drodze, razem dają klucz do Cache of the Legion.",
  "Dalej Mechano-Lord Capacitus i windą na górę.",
  "Nethermancer Sepethrea (uciekamy od ognia) jest opcjonalna.",
  "Na moście fale mobów, na końcu Pathaleon the Calculator.",
}, {
  "Gatewatcher Gyro-Kill and Iron-Hand on the way, together they give the key to the Cache of the Legion.",
  "Then Mechano-Lord Capacitus and up the elevator.",
  "Nethermancer Sepethrea (run from the fires) is optional.",
  "Waves of mobs on the bridge, Pathaleon the Calculator is at the end.",
})
R("BOT", {
  "Droga prowadzi po kole przez szklarnie: Commander Sarannis, High Botanist Freywinn.",
  "Dalej Thorngrin the Tender, przerywamy lub leczymy Sacrifice.",
  "Laj, potem ostatnia sala: Warp Splinter i jego drzewka.",
  "Boczne grupy omijamy przy ścianach, uważamy na patrole.",
}, {
  "The route goes around through the greenhouses: Commander Sarannis, High Botanist Freywinn.",
  "Then Thorngrin the Tender, heal through Sacrifice.",
  "Laj, then the last room: Warp Splinter and his treants.",
  "Avoid side packs along the walls, watch the patrols.",
})
R("SV", {
  "Potrzebni są obaj boczni bossowie, dopiero potem otworzą się drzwi do ostatniego.",
  "Hydromancer Thespia, po niej klikamy panel przy jej sali.",
  "Mekgineer Steamrigger, po nim klikamy drugi panel.",
  "Wracamy do głównych drzwi i bijemy Warlorda Kalithresha, niszczymy jego Distillery.",
}, {
  "Both side bosses are required, only then does the door to the last one open.",
  "Hydromancer Thespia, then click the panel by her room.",
  "Mekgineer Steamrigger, then click the second panel.",
  "Return to the main door and kill Warlord Kalithresh, destroy his Distillers.",
})
R("SLABS", {
  "Na początku zabijamy grupy Cabal Ritualistów, wtedy uwalnia się Ambassador Hellmaw.",
  "Dalej Blackheart the Inciter, stoimy luźno, bo rzuca mind control na wszystkich.",
  "Grandmaster Vorpil: bijemy go daleko od portali.",
  "Na końcu Murmur. Na Sonic Boom wszyscy odbiegają.",
}, {
  "First kill the Cabal Ritualist groups, that frees Ambassador Hellmaw.",
  "Then Blackheart the Inciter, spread out, he mind controls everybody.",
  "Grandmaster Vorpil: fight him away from the portals.",
  "Murmur is last. Everybody runs out for Sonic Boom.",
})
R("SHH", {
  "Grand Warlock Nethekurse zaraz na początku, nie stoimy w Shadow Fissure.",
  "Korytarz z łucznikami i ogniem biegniemy szybko i razem. Na heroicu na końcu Blood Guard Porung.",
  "Warbringer O'mrogg, potem sale treningowe, uważamy na patrole.",
  "Na końcu Warchief Kargath Bladefist, adds bierze off-tank.",
}, {
  "Grand Warlock Nethekurse right at the start, do not stand in Shadow Fissure.",
  "Run the corridor with archers and fire fast and together. On heroic Blood Guard Porung is at the end.",
  "Warbringer O'mrogg, then the training halls, watch the patrols.",
  "Warchief Kargath Bladefist is last, an off-tank takes the adds.",
})
R("ARC", {
  "Zereketh the Unbound na początku, uciekamy z Void Zone.",
  "Dalej sala z dwoma bossami: Dalliah the Doomsayer i Wrath-Scryer Soccothrates, kolejność dowolna.",
  "Potem windą do ostatniej sali, uwolniony Millhouse Manastorm pomaga w falach.",
  "Cele otwierają się po kolei, na końcu Harbinger Skyriss.",
}, {
  "Zereketh the Unbound at the start, move out of the Void Zones.",
  "Then the room with two bosses: Dalliah the Doomsayer and Wrath-Scryer Soccothrates, any order.",
  "Take the elevator to the last room, the freed Millhouse Manastorm helps with the waves.",
  "The cells open one by one, Harbinger Skyriss is last.",
})
R("MGT", {
  "Jedna droga: Selin Fireheart, niszczymy kryształ, z którego ciągnie manę.",
  "Dalej Vexallus, bijemy jego Pure Energy.",
  "Priestess Delrissa z 4 pomocnikami: CC i najpierw Delrissa albo healerzy.",
  "Na końcu Kael'thas Sunstrider.",
}, {
  "One way: Selin Fireheart, destroy the crystal he drains mana from.",
  "Then Vexallus, kill his Pure Energy adds.",
  "Priestess Delrissa with 4 helpers: use CC, kill Delrissa or the healers first.",
  "Kael'thas Sunstrider is last.",
})

---------------------------------------------------------------------------
-- The Burning Crusade raids
---------------------------------------------------------------------------
R("KARA", {
  "Moroes w sali bankietowej, potem Opera. Attumen (stajnie) i Maiden of Virtue są opcjonalni.",
  "Za sceną tylnymi schodami na górę do The Curator.",
  "Dalej przez bibliotekę: Shade of Aran. Terestian Illhoof (ukryte przejście) jest opcjonalny.",
  "Chess Event, potem na szczyt do Prince Malchezaara.",
  "Netherspite i Nightbane (wymaga urny) są opcjonalni.",
}, {
  "Moroes in the banquet hall, then the Opera. Attumen (stables) and Maiden of Virtue are optional.",
  "Behind the stage take the back stairs up to The Curator.",
  "Then through the library: Shade of Aran. Terestian Illhoof (hidden passage) is optional.",
  "Chess Event, then up to the top to Prince Malchezaar.",
  "Netherspite and Nightbane (needs the urn) are optional.",
})
R("GRUUL", {
  "Czyścimy grupy ogrów do sali High Kinga Maulgara.",
  "Maulgar i 4 pomocników, każdy ma swojego tanka, healera bijemy pierwszego.",
  "Dalej krótkim korytarzem do Gruula. Przed walką ustawiamy się luźno.",
}, {
  "Clear the ogre packs to High King Maulgar's room.",
  "Maulgar and 4 helpers, each one has its own tank, kill the healer first.",
  "Then the short corridor to Gruul. Spread out before the pull.",
})
R("MAG", {
  "Kilka grup Hellfire Warderów po drodze i jesteśmy w sali Magtheridona.",
  "Bijemy 5 Hellfire Channelerów, po 2 minutach uwalnia się Magtheridon.",
  "5 osób klika Manticron Cubes naraz, gdy zaczyna Blast Nova. Ustalamy klikaczy przed walką.",
}, {
  "A few Hellfire Warder packs and we are in Magtheridon's room.",
  "Kill the 5 Hellfire Channelers, Magtheridon breaks free after 2 minutes.",
  "5 people click the Manticron Cubes together when he starts Blast Nova. Assign clickers first.",
})
R("SSC", {
  "Windą w dół. Do Lady Vashj potrzebujemy wszystkich 5 bossów.",
  "Hydross the Unstable, The Lurker Below (wędkujemy przy pompie), Leotheras the Blind.",
  "Dalej Fathom-Lord Karathress i Morogrim Tidewalker.",
  "Po każdym bossie klikamy konsolę mostu, po piątej wysuwa się most do Lady Vashj.",
}, {
  "Take the elevator down. We need all 5 bosses to reach Lady Vashj.",
  "Hydross the Unstable, The Lurker Below (fish at the pump), Leotheras the Blind.",
  "Then Fathom-Lord Karathress and Morogrim Tidewalker.",
  "Click the bridge console after each boss, the fifth extends the bridge to Lady Vashj.",
})
R("TK", {
  "Al'ar jest w pierwszej sali na wprost wejścia.",
  "Potem dwa skrzydła w dowolnej kolejności: Void Reaver i High Astromancer Solarian.",
  "Po śmierci całej trójki otwierają się drzwi do Kael'thasa Sunstridera.",
}, {
  "Al'ar is in the first room straight ahead of the entrance.",
  "Then two wings in any order: Void Reaver and High Astromancer Solarian.",
  "Once all three are dead the door to Kael'thas Sunstrider opens.",
})
R("HYJAL", {
  "Baza Alliance: gadamy z Jainą, 8 fal i Rage Winterchill, kolejne 8 fal i Anetheron.",
  "Baza Hordy: gadamy z Thrallem, 8 fal i Kaz'rogal, kolejne 8 fal i Azgalor.",
  "Potem do Tyrande w Night Elf Village i Archimonde. Łzy Tyrande chronią przed Air Burst.",
}, {
  "Alliance base: talk to Jaina, 8 waves and Rage Winterchill, 8 more waves and Anetheron.",
  "Horde base: talk to Thrall, 8 waves and Kaz'rogal, 8 more waves and Azgalor.",
  "Then to Tyrande in the Night Elf Village and Archimonde. Her tears protect from Air Burst.",
})
R("BT", {
  "High Warlord Naj'entus w kanałach, potem dziedziniec i Supremus.",
  "Shade of Akama otwiera dalszą część świątyni.",
  "Trzy skrzydła: Teron Gorefiend, Gurtogg Bloodboil, Reliquary of Souls. Musimy zrobić wszystkie.",
  "Mother Shahraz, Illidari Council, potem gadamy z Akamą i na dach do Illidana.",
}, {
  "High Warlord Naj'entus in the sewers, then the courtyard and Supremus.",
  "Shade of Akama opens the rest of the temple.",
  "Three wings: Teron Gorefiend, Gurtogg Bloodboil, Reliquary of Souls. All are required.",
  "Mother Shahraz, Illidari Council, then talk to Akama and go up to the roof to Illidan.",
})
R("ZA", {
  "Uderzamy w gong przy bramie, od tej chwili leci czas na zakładników.",
  "Zwykła kolejność: niedźwiedź Nalorakk, orzeł Akil'zon, smokojastrząb Jan'alai, ryś Halazzi.",
  "Boss i zakładnik przed końcem czasu to dodatkowa skrzynia. Zbędne grupy omijamy.",
  "Po całej czwórce Hex Lord Malacrass, potem Zul'jin.",
}, {
  "Hit the gong at the gate, that starts the timer for the hostages.",
  "Usual order: bear Nalorakk, eagle Akil'zon, dragonhawk Jan'alai, lynx Halazzi.",
  "Each boss killed in time saves a hostage and gives an extra chest. Avoid extra packs.",
  "After all four go to Hex Lord Malacrass, then Zul'jin.",
})
R("SWP", {
  "Jedna droga, wszyscy bossowie są wymagani: Kalecgos, Brutallus, zaraz po nim Felmyst.",
  "Dalej do środka: Eredar Twins, potem M'uru (faza 2: Entropius).",
  "Na końcu, przy Sunwell, Kil'jaeden.",
}, {
  "One way, every boss is required: Kalecgos, Brutallus, Felmyst right after him.",
  "Then inside: Eredar Twins, then M'uru (phase 2: Entropius).",
  "Kil'jaeden is last, at the Sunwell.",
})

---------------------------------------------------------------------------
-- Wrath of the Lich King dungeons
---------------------------------------------------------------------------
R("UK", {
  "Przez kuźnie i smoki do Prince Keleseth. Gdy zamrozi gracza, rozbijamy lód.",
  "Dalej schodami w górę do Skarvalda i Dalronna, najlepiej zabić ich blisko siebie w czasie.",
  "Na szczycie Ingvar the Plunderer, po śmierci wstaje na drugą fazę.",
}, {
  "Through the forges and drakes to Prince Keleseth. Break the ice when he freezes a player.",
  "Then up the stairs to Skarvald and Dalronn, best to kill them close together.",
  "Ingvar the Plunderer is at the top, he rises again for a second phase.",
})
R("NEX", {
  "Trzy skrzydła, trzech wymaganych bossów. Commander (heroic) stoi po drodze do Telestry.",
  "Grand Magus Telestra, potem Anomalus (bijemy szczeliny).",
  "Dalej Ormorok the Tree-Shaper. Po każdym z nich klikamy kulę przy Keristraszy.",
  "Po 3 kulach walczymy z Keristraszą na środku. Skaczemy, żeby zrzucić Intense Cold.",
}, {
  "Three wings, three required bosses. The Commander (heroic) stands on the way to Telestra.",
  "Grand Magus Telestra, then Anomalus (kill the rifts).",
  "Then Ormorok the Tree-Shaper. After each one click a sphere at Keristrasza.",
  "After 3 spheres fight Keristrasza in the middle. Jump to drop Intense Cold.",
})
R("AN", {
  "Trzy grupy strażników przed Krik'thirem, potem on sam. Czyścimy szybko, nie czekamy.",
  "Dalej w dół do Hadronoxa, zabijamy grupy nerubian i jego.",
  "Skaczemy w dziurę do wody na dole i idziemy prosto do Anub'araka.",
}, {
  "Three watcher packs before Krik'thir, then him. Clear them fast, no waiting.",
  "Then down to Hadronox, kill the nerubian packs and the boss.",
  "Jump down the hole into the water and go straight to Anub'arak.",
})
R("AK", {
  "Elder Nadox na początku, bijemy jego Ahn'kahar Guardiany.",
  "Klikamy 2 urządzenia po bokach, wtedy schodzi do nas Prince Taldaram.",
  "Jedoga Shadowseeker (boczna platforma) i Amanitar (heroic) są opcjonalni.",
  "Na końcu Herald Volazj. Na Insanity każdy walczy z kopiami drużyny.",
}, {
  "Elder Nadox at the start, kill his Ahn'kahar Guardians.",
  "Click the 2 devices on the sides, then Prince Taldaram comes down.",
  "Jedoga Shadowseeker (side platform) and Amanitar (heroic) are optional.",
  "Herald Volazj is last. During Insanity everybody fights copies of the party.",
})
R("DTK", {
  "Trollgore na początku, potem na górę do Novosa the Summoner.",
  "Przy Novosie bijemy schodzące moby, 4 Crystal Handlery zdejmują jego tarczę.",
  "King Dred (raptory) jest opcjonalny, omijamy go bokiem.",
  "Na szczycie The Prophet Tharon'ja.",
}, {
  "Trollgore first, then up to Novos the Summoner.",
  "At Novos kill the mobs coming down, 4 Crystal Handlers remove his shield.",
  "King Dred (raptors) is optional, walk around him.",
  "The Prophet Tharon'ja is at the top.",
})
R("VH", {
  "Zostajemy w głównej sali. Gadamy z Sinclari i zaczyna się 18 portali.",
  "Przy każdym portalu bijemy strażnika albo całą grupę, moby nie mogą rozbić drzwi.",
  "Portal 6 i 12 to losowy boss, przy 18 Cyanigosa.",
  "Awaryjnie klikamy Defense Control Crystal na ścianie.",
}, {
  "We stay in the main room. Talk to Sinclari and the 18 portals start.",
  "At each portal kill the keeper or the whole pack, the mobs must not break the door.",
  "Portals 6 and 12 bring a random boss, portal 18 is Cyanigosa.",
  "In an emergency click a Defense Control Crystal on the wall.",
})
R("GD", {
  "Trzej wymagani bossowie: Slad'ran, Drakkari Colossus i Moorabi.",
  "Po każdym z nich klikamy ołtarz, po trzecim otwiera się droga przez środek.",
  "Eck (heroic, przejście za Moorabim) jest opcjonalny.",
  "Przez most na środku do Gal'daraha, ostatniego bossa.",
}, {
  "Three required bosses: Slad'ran, Drakkari Colossus and Moorabi.",
  "Click the altar after each one, the third opens the way through the middle.",
  "Eck (heroic, passage behind Moorabi) is optional.",
  "Over the middle bridge to Gal'darah, the last boss.",
})
R("HOS", {
  "Najszybciej prosto do Branna. Krystallus i Maiden of Grief są opcjonalni.",
  "Tribunal of Ages: gadamy z Brannem i bronimy go przed falami, uciekamy z promieni.",
  "Potem Brann otwiera drzwi do Sjonnira the Ironshaper, ostatniego bossa.",
}, {
  "Fastest is straight to Brann. Krystallus and Maiden of Grief are optional.",
  "Tribunal of Ages: talk to Brann and defend him from the waves, move out of the beams.",
  "Then Brann opens the door to Sjonnir the Ironshaper, the last boss.",
})
R("HOL", {
  "General Bjarngrim chodzi po pierwszej sali. Bijemy go, gdy nie ma ładunku Temporary Electrical Charge.",
  "Volkhan w kuźni, jego golemy odciągamy lub bijemy przed rozbiciem.",
  "Korytarz z posągami biegniemy razem, dalej Ionar. Na Disperse odbiegamy od iskier.",
  "Na końcu Loken. Trzymamy się blisko niego, a od Lightning Nova odbiegamy.",
}, {
  "General Bjarngrim walks around the first hall. Pull him without Temporary Electrical Charge.",
  "Volkhan at the forge, control or kill his golems before he shatters them.",
  "Run the statue corridor together, then Ionar. Run from the sparks on Disperse.",
  "Loken is last. Stay close to him, but run out of Lightning Nova.",
})
R("OCU", {
  "Drakos the Interrogator na początku, potem bierzemy smoki od uwolnionych opiekunów.",
  "Zabijamy 10 Centrifuge Constructów na platformach, to zdejmuje tarczę Varosa.",
  "Varos Cloudstrider na środkowym pierścieniu.",
  "Lecimy wyżej do Mage-Lorda Uroma, robi 3 fale i walczymy z nim na środku.",
  "Na końcu Ley-Guardian Eregos, walka na smokach.",
}, {
  "Drakos the Interrogator first, then take drakes from the freed keepers.",
  "Kill 10 Centrifuge Constructs on the platforms to remove Varos' shield.",
  "Varos Cloudstrider is on the middle ring.",
  "Fly higher to Mage-Lord Urom, he sends 3 packs and then we fight him in the centre.",
  "Ley-Guardian Eregos is last, fought on drakes.",
})
R("UP", {
  "Svala Sorrowgrave, na Ritual of the Sword bijemy kanałujących.",
  "Gortok Palehoof: klikamy kulę, bijemy zwierzęta po kolei, potem jego.",
  "Skadi: biegniemy korytarzem, zbieramy harpuny i strzelamy z wyrzutni, gdy smok jest blisko.",
  "Na końcu King Ymiron.",
}, {
  "Svala Sorrowgrave, kill the channelers during Ritual of the Sword.",
  "Gortok Palehoof: click the orb, kill the beasts one by one, then him.",
  "Skadi: run up the corridor, collect harpoons and fire the launchers when the drake is close.",
  "King Ymiron is last.",
})
R("COS", {
  "Zaznaczamy 5 skrzyń z zarazą Arcane Disruptorem, potem gadamy z Arthasem.",
  "10 fal w mieście, idziemy po ikonach na mapie. Fala 5 to Meathook, 10 Salramm.",
  "Z Arthasem do ratusza, tam Chrono-Lord Epoch.",
  "Ukrytym przejściem przez płonące ulice. Na heroicu Infinite Corruptor, limit 25 minut.",
  "Na końcu Mal'Ganis.",
}, {
  "Mark the 5 plagued crates with the Arcane Disruptor, then talk to Arthas.",
  "10 waves in the city, follow the icons on the map. Wave 5 is Meathook, wave 10 Salramm.",
  "With Arthas to the town hall, Chrono-Lord Epoch is there.",
  "Secret passage to the burning streets. On heroic Infinite Corruptor, 25 minute limit.",
  "Mal'Ganis is last.",
})
R("TOC5", {
  "Wszystko dzieje się na jednej arenie. Bierzemy lance i wsiadamy na wierzchowce, potem gadamy z heroldem.",
  "Grand Champions: walka konna (3 stosy Defend), potem pieszo.",
  "Potem 3 grupy Argent i losowo Eadric the Pure lub Confessor Paletress.",
  "Na końcu The Black Knight, ma 3 fazy.",
}, {
  "Everything happens in one arena. Take lances and mount up, then talk to the herald.",
  "Grand Champions: mounted fight (keep 3 stacks of Defend), then on foot.",
  "Then 3 Argent packs and randomly Eadric the Pure or Confessor Paletress.",
  "The Black Knight is last, he has 3 phases.",
})
R("FOS", {
  "Jedna droga: mostami przez grupy do Bronjahma. Bijemy Soul Fragmenty, zanim do niego dolecą.",
  "W fazie burzy stoimy blisko Bronjahma.",
  "Dalej prosto do Devourer of Souls. Na Mirrored Soul przestajemy bić.",
}, {
  "One way: over the bridges through the packs to Bronjahm. Kill Soul Fragments before they reach him.",
  "Stand close to Bronjahm during the storm phase.",
  "Then straight to the Devourer of Souls. Stop attacking during Mirrored Soul.",
})
R("POS", {
  "Forgemaster Garfrost: chowamy się za kamieniami, żeby zrzucić Permafrost.",
  "Ick i Krick: uciekamy od Icka, gdy nas goni, i od wybuchających kul.",
  "Garfrost i Ick muszą zginąć, zanim wejdziemy na górę. Uwolnieni więźniowie idą za nami.",
  "Lodowy tunel biegniemy szybko i omijamy spadające sople.",
  "Na końcu Scourgelord Tyrannus.",
}, {
  "Forgemaster Garfrost: hide behind the boulders to drop Permafrost.",
  "Ick and Krick: run from Ick when he chases you and from the exploding orbs.",
  "Garfrost and Ick must both die before we go up. The freed prisoners follow us.",
  "Run the ice tunnel fast and dodge the falling icicles.",
  "Scourgelord Tyrannus is last.",
})
R("HOR", {
  "Zaczynamy rozmową z Jainą lub Sylvanas. Fale odpieramy w rogu sali.",
  "10 fal: po 5. Falric, po 10. Marwyn.",
  "Dalej korytarzem do Frostsworn Generala, potem do Lich Kinga.",
  "Ucieczka: bijemy moby przy 4 lodowych ścianach i biegniemy, zanim dojdzie Lich King.",
}, {
  "Start by talking to Jaina or Sylvanas. Hold the waves in a corner of the room.",
  "10 waves: Falric after the 5th, Marwyn after the 10th.",
  "Then down the corridor to the Frostsworn General and on to the Lich King.",
  "Escape: kill the mobs at 4 ice walls and run before the Lich King reaches us.",
})

---------------------------------------------------------------------------
-- Wrath of the Lich King raids
---------------------------------------------------------------------------
R("NAXX", {
  "4 skrzydła w dowolnej kolejności, po każdym wracamy portalem na środek.",
  "Spider: Anub'Rekhan, Faerlina, Maexxna. Plague: Noth, Heigan, Loatheb.",
  "Military: Razuvious, Gothik, Four Horsemen. Construct: Patchwerk, Grobbulus, Gluth, Thaddius.",
  "Po 4 skrzydłach portal na środku prowadzi do Sapphirona, za nim Kel'Thuzad.",
}, {
  "4 wings in any order, after each one take the portal back to the centre.",
  "Spider: Anub'Rekhan, Faerlina, Maexxna. Plague: Noth, Heigan, Loatheb.",
  "Military: Razuvious, Gothik, Four Horsemen. Construct: Patchwerk, Grobbulus, Gluth, Thaddius.",
  "After 4 wings the centre portal leads to Sapphiron, Kel'Thuzad is behind him.",
})
R("OS", {
  "Czyścimy trash wokół wyspy, idąc po okręgu.",
  "Najszybciej: zabijamy 3 smoki (Tenebron, Shadron, Vesperon), potem Sartharion sam.",
  "Na osiągnięcia zostawiamy smoki żywe i bijemy od razu Sarthariona.",
}, {
  "Clear the trash around the island in a circle.",
  "Easiest: kill the 3 drakes (Tenebron, Shadron, Vesperon), then Sartharion alone.",
  "For the achievements leave the drakes alive and pull Sartharion right away.",
})
R("EOE", {
  "Bez trashu, jeden boss. Zaczynamy kliknięciem Focusing Iris (potrzebny klucz).",
  "Faza 1: Malygos i iskry. Faza 2: bijemy moby na dyskach i stoimy w bańkach.",
  "Faza 3: walka na smokach.",
}, {
  "No trash, one boss. Start by clicking the Focusing Iris (key needed).",
  "Phase 1: Malygos and sparks. Phase 2: kill the mobs on discs and stay in the bubbles.",
  "Phase 3: fight on drakes.",
})
R("VOA", {
  "Prosto głównym korytarzem, każdy boss ma swoją boczną salę, kolejność dowolna.",
  "Archavon, Emalon, Koralon i Toravon. Przed każdym jest kilka grup trashu.",
  "Emalon: natychmiast bijemy naładowanego Tempest Miniona.",
}, {
  "Down the main corridor, each boss has its own room, any order.",
  "Archavon, Emalon, Koralon and Toravon. There are a few trash packs before each.",
  "Emalon: switch at once to the overcharged Tempest Minion.",
})
R("ONY", {
  "Krótki korytarz z Onyxian Warderami i jesteśmy w jaskini Onyxii.",
  "Trzymamy się z dala od jej przodu, ogona i jaj przy ścianach.",
  "Faza 2: bijemy whelpy i uciekamy z linii Deep Breath. Faza 3: uwaga na fear.",
}, {
  "A short corridor with Onyxian Warders and we are in Onyxia's cave.",
  "Stay away from her head, tail and the eggs by the walls.",
  "Phase 2: kill the whelps and get out of the Deep Breath line. Phase 3: watch the fear.",
})
R("ULD", {
  "Flame Leviathan w pojazdach, potem Razorscale i XT-002. Ignis jest opcjonalny.",
  "Kologarn, dalej Auriaya. Assembly of Iron jest opcjonalne.",
  "Czterech strażników w dowolnej kolejności: Hodir, Thorim, Freya, Mimiron (tramwajem).",
  "General Vezax, potem Yogg-Saron. Między sekcjami używamy teleportera.",
  "Algalon wymaga klucza i jest dostępny tylko przez godzinę od pierwszej próby.",
}, {
  "Flame Leviathan in vehicles, then Razorscale and XT-002. Ignis is optional.",
  "Kologarn, then Auriaya. The Assembly of Iron is optional.",
  "Four keepers in any order: Hodir, Thorim, Freya, Mimiron (by tram).",
  "General Vezax, then Yogg-Saron. Use the teleporter between sections.",
  "Algalon needs a key and is available for one hour after the first pull.",
})
R("TOC", {
  "Bez trashu, wszystko na arenie. Kolejną walkę zaczynamy rozmową z NPC przy wejściu.",
  "Northrend Beasts, Lord Jaraxxus, Faction Champions, Twin Val'kyr.",
  "Po Twin Val'kyr pęka podłoga i spadamy do Anub'araka.",
}, {
  "No trash, everything in the arena. Talk to the NPC at the entrance to start each fight.",
  "Northrend Beasts, Lord Jaraxxus, Faction Champions, Twin Val'kyr.",
  "After the Twin Val'kyr the floor breaks and we fall down to Anub'arak.",
})
R("ICC", {
  "Marrowgar, Lady Deathwhisper, Gunship Battle, Deathbringer Saurfang.",
  "Potem 3 skrzydła. Plague: Festergut, Rotface, Professor Putricide.",
  "Crimson: Blood Prince Council, Blood-Queen Lana'thel. Frost: Valithria (opcjonalna), Sindragosa.",
  "Po Putricide, Lana'thel i Sindragosie teleport na szczyt do Lich Kinga.",
}, {
  "Marrowgar, Lady Deathwhisper, Gunship Battle, Deathbringer Saurfang.",
  "Then 3 wings. Plague: Festergut, Rotface, Professor Putricide.",
  "Crimson: Blood Prince Council, Blood-Queen Lana'thel. Frost: Valithria (optional), Sindragosa.",
  "After Putricide, Lana'thel and Sindragosa teleport to the top to the Lich King.",
})
R("RS", {
  "Czyścimy trash i bijemy Baltharusa i Savianę w dowolnej kolejności.",
  "Po obu dostępny jest General Zarithrian przy środku.",
  "Po Zarithrianie pojawia się Halion. W fazie 2 połowa raidu wchodzi portalem do Twilight.",
}, {
  "Clear the trash and kill Baltharus and Saviana in any order.",
  "After both, General Zarithrian near the centre can be attacked.",
  "Halion appears after Zarithrian. In phase 2 part of the raid takes the portal to the Twilight realm.",
})
