-- RaidCompass: step by step way through every instance, posted on /p by the "Droga PL" and
-- "Route EN" buttons. Each step is one chat line: max 240 bytes, no "|" and no line breaks.
local RC = RaidCompass
RC.routes = {}
-- at (optional): { bossKey = step } when the first step naming a boss is not the one that leads to it
local function R(key, pl, en, at) RC.routes[key] = { pl = pl, en = en, at = at } end

---------------------------------------------------------------------------
-- Classic dungeons
---------------------------------------------------------------------------
R("RFC", {
  "Od wejścia schodzimy wąskim tunelem na południe, aż na samo dno, przez jaskinie troggów.",
  "Na dnie pierwsza odnoga w prawo prowadzi do ślepej komory: tam Oggleflint i ciało Maura Grimtotema. Opcjonalny, potem wracamy.",
  "Dalej większym tunelem, zawijamy na północ, potem na zachód do wielkiej jaskini z lawą. Na środku, na skrzyżowaniu kładek, Taragaman the Hungerer.",
  "Wychodzimy z lawy na zachód i korytarzem przy zewnętrznej ścianie na południe, do końca. W ostatniej komorze na górze Bazzalan.",
  "Od Bazzalana zeskakujemy z półki prosto do sali niżej, tam stoi Jergosh the Invoker. To koniec.",
}, {
  "From the entrance go down the narrow tunnel south, all the way to the bottom, through the trogg caves.",
  "At the bottom the first side path on the right leads to a dead-end chamber: Oggleflint and the body of Maur Grimtotem. Optional, then come back.",
  "Take the bigger tunnel, it bends north and then west into the big lava cave. Taragaman the Hungerer is in the middle, where the paths cross.",
  "Leave the lava to the west and follow the passage by the outer wall south to its end. Bazzalan is in the last chamber, up high.",
  "From Bazzalan drop off the ledge into the room right below, Jergosh the Invoker is there. That is the end.",
})
R("WC", {
  "Przy wejściu mijamy Disciple of Naralex, wrócimy do niego na końcu. Tunelem w dół do dużej jaskini z rzeką w wąwozie.",
  "Lady Anacondra stoi w jednym z 4 miejsc na górnych półkach po obu stronach rzeki, szukamy jej. Potem zeskakujemy do wody.",
  "Rzeką w lewo (zachód) do końca, do Pit of Fangs. Tam rampą po spirali cały czas w górę, na końcu Lord Cobrahn.",
  "Z półki Cobrahna skaczemy prosto w dół do rzeki i płyniemy na wschód. Po drodze pływa żółw Kresh, opcjonalny.",
  "Na wschodnim końcu rzeki tunelem na południe. Na jego końcu droga zawraca w górę na północ, a my bierzemy tunel na wschód. Drogę znaczą grzyby na ziemi.",
  "Lord Pythas jest w prawym górnym (północno-wschodnim) końcu tej części. W lewym górnym bywa rzadki Deviate Faerie Dragon.",
  "Od Pythasa na południe, aż do wody, tam Skum. Potem dolną ścieżką na zachód do wyrwy w drodze i skaczemy na drugą stronę. Kto spadnie, wraca z dołu.",
  "Za wyrwą zboczem na północ, cały czas w górę. Na górnej półce Lord Serpentis, zaraz obok Verdan the Everliving (opcjonalny).",
  "Za Verdanem skaczemy w dziurę do wody i rzeką na zachód, potem tunelem w górę do wejścia. Gadamy z Disciple of Naralex.",
  "Idziemy za nim do Dreamer's Rock, na północ od rzeki, i bronimy go przed falami. Na końcu wychodzi Mutanus the Devourer.",
}, {
  "At the entrance pass the Disciple of Naralex, we return to him at the end. Take the tunnel down to the big cave with a river in a ravine.",
  "Lady Anacondra is at one of 4 spots on the upper ledges on both sides of the river, look for her. Then drop into the water.",
  "Follow the river left (west) to its end, the Pit of Fangs. Take the spiral ramp up all the way, Lord Cobrahn is at the end.",
  "From Cobrahn's ledge jump straight down to the river and go east. The turtle Kresh swims on the way, optional.",
  "At the east end of the river take the tunnel south. At its end the path turns back up north, but we take the tunnel east. Mushrooms on the ground mark the way.",
  "Lord Pythas is at the upper right (north-east) end of this part. The rare Deviate Faerie Dragon can be at the upper left end.",
  "From Pythas go south down to the water, Skum is there. Then the lower path west to a gap in the path, jump across. If you fall, you walk back up.",
  "Past the gap go up the slope north, always up. Lord Serpentis is on the upper ledge, Verdan the Everliving (optional) right next to him.",
  "Behind Verdan jump into the hole, you land in water. Follow the river west, then the tunnel up to the entrance. Talk to the Disciple of Naralex.",
  "Follow him to Dreamer's Rock, north of the river, and protect him from the waves. Mutanus the Devourer comes at the end.",
})
R("DM", {
  "Od wejścia tunelem kopalni na południe, potem na południowy wschód do dużej komory. Tam Rhahk'Zor, po jego śmierci otwierają się drzwi za nim.",
  "Za drzwiami rozwidlenie: w lewo ślepy tunel, bywa tam rzadki Miner Johnson (opcjonalny). Główna droga w prawo, na południe.",
  "Dochodzimy do tartaku. Bijemy Sneed's Shredder, potem wyskakuje z niego Sneed. Gdy padnie, otwierają się drzwi na wschód.",
  "Tunelem na północ do okrągłej odlewni (Goblin Foundry). Rampą dookoła w dół, na dole Gilnid. Po nim otwierają się północne drzwi.",
  "Tunelem na wschód. We wnęce po lewej bierzemy Defias Gunpowder i strzelamy z armaty w żelazne drzwi. Od razu wybiegają piraci.",
  "Za drzwiami jaskinia ze statkiem. Drewnianym pomostem na plażę i po trapie na statek, przy trapie stoi Mr. Smite.",
  "Rampami wewnątrz statku na górny pokład. Tam Captain Greenskin, a w kajucie na środku tego samego pokładu Edwin VanCleef.",
  "Cookie jest opcjonalny: schodzimy rampami na niższy pokład, po drugiej stronie statku. Wyjście to tunel z tyłu jaskini.",
}, {
  "From the entrance follow the mine tunnel south, then south-east to a large chamber. Rhahk'Zor is there, the door behind him opens when he dies.",
  "Past the door is a junction: left is a dead-end tunnel where the rare Miner Johnson can be (optional). The main way is right, to the south.",
  "You reach the lumber mill. Kill Sneed's Shredder, then Sneed jumps out of it. When he dies, the east door opens.",
  "Take the tunnel north to the round Goblin Foundry. Go down the ramp around the room, Gilnid is at the bottom. The north door opens after him.",
  "Follow the tunnel east. In the alcove on the left loot the Defias Gunpowder, then fire the cannon at the iron door. Pirates rush out at once.",
  "Behind the door is the cave with the ship. Take the wooden walkway to the beach and the gangplank to the ship, Mr. Smite stands by it.",
  "Go up the ramps inside the ship to the top deck. Captain Greenskin is there, and Edwin VanCleef in the cabin in the middle of the same deck.",
  "Cookie is optional: go down the ramps to the lower deck on the far side of the ship. The exit is the tunnel at the back of the cave.",
})
R("SFK", {
  "Od wejścia do sali na północy, potem w lewo (zachód) i korytarzem z powrotem na południe. Na końcu korytarza skręcamy do cel, w głębi Rethilgore.",
  "Po nim gadamy z więźniem w celi: Alliance z Ashcrombe, Horde z Adamantem. On otwiera drzwi na dziedziniec.",
  "Przez dziedziniec na zachód, do budynku w północno-zachodnim rogu. W kuchni Razorclaw the Butcher, można go pominąć.",
  "Dalej przez jadalnię (Dining Hall) na jej drugi koniec, tam Baron Silverlaine, też opcjonalny.",
  "Z jadalni wychodzimy na południe i korytarzem dookoła na wschód. Na końcu długiej sali Commander Springvale.",
  "Południowymi drzwiami i kręconymi schodami na mury (Wall Walk). Murem na wschód do końca, tam Odo the Blindwatcher.",
  "Murami dalej, potem kręconymi schodami w górę do biblioteki. Tam Fenrus the Devourer. Po nim bijemy voidwalkery Arugala, wtedy otwierają się drzwi.",
  "Za drzwiami okrągłą rampą w górę. Na jej końcu, przed drzwiami Arugala, stoi Wolf Master Nandos z wilkami. Po jego śmierci drzwi się otwierają.",
  "Wchodzimy do sali na szczycie wieży, w głębi Archmage Arugal, ostatni boss.",
}, {
  "From the entrance go to the room to the north, then left (west) and down a corridor back south. At its end turn into the cells, Rethilgore is deep inside.",
  "Then talk to the prisoner in the cell: Ashcrombe for Alliance, Adamant for Horde. He opens the courtyard door.",
  "Cross the courtyard west to the building in the north-west corner. Razorclaw the Butcher is in the kitchen, you can skip him.",
  "Go through the Dining Hall to its other end, Baron Silverlaine is there, also optional.",
  "Leave the Dining Hall to the south and follow the corridor around to the east. Commander Springvale is at the far end of the long room.",
  "Take the south door and the spiral stairs to the Wall Walk. Follow the wall east to the end, Odo the Blindwatcher is there.",
  "Go on along the walls, then up the spiral stairs to the library with Fenrus the Devourer. Then kill Arugal's voidwalkers, that opens the door.",
  "Past the door go up the round ramp. At its end, before Arugal's door, is Wolf Master Nandos with his wolves. The door opens when he dies.",
  "Enter the room at the top of the tower, Archmage Arugal, the last boss, is deep inside.",
})
R("BFD", {
  "Od wejścia korytarzem na południe do sali zalanej wodą. Po filarach (albo wpław) na drugą stronę i wychodzimy na zachód, tunelem do dużego jeziora.",
  "To Pool of Ask'ar. Na wyspie z ruinami na środku siedzi żółw Ghamoo-ra, opcjonalny.",
  "Lady Sarevess (opcjonalna) jest w jaskini nag w północno-zachodnim rogu jeziora, z prawej strony. Trzeba tam dopłynąć, potem wracamy.",
  "Z jeziora na jego południowy koniec i tunelem na wschód, potem na północ przez murloki. W ślepej sali Gelihast, za nim ołtarz z buffem.",
  "Wracamy z sali Gelihasta i bierzemy tunel w dół na południe, do Moonshrine. Po drodze może stać Lorgus Jett (kilka możliwych miejsc, quest Hordy).",
  "Przy wodzie idziemy zachodnią stroną ruin. Baron Aquanis tylko dla questa Hordy: Fathom Stone leży pod wodą, kliknięcie go przywołuje.",
  "Mostem na południe i w lewo (wschód) do świątyni. W środku, przy posągu, Twilight Lord Kelris.",
  "Old Serra'kis jest opcjonalny: wracamy przed wejście do świątyni i nurkujemy, pływa głęboko w wodzie pod świątynią. Pilnujemy oddechu.",
  "U Kelrisa zapalamy 4 ognie, po jednym, każdy woła falę mobów. Po czwartej otwierają się wschodnie drzwi, za nimi prosto do jaskini, tam Aku'mai.",
}, {
  "From the entrance follow the corridor south to a flooded room. Cross on the pillars (or swim) and leave to the west, the tunnel leads to a big lake.",
  "This is the Pool of Ask'ar. The turtle Ghamoo-ra sits on the island with ruins in the middle, optional.",
  "Lady Sarevess (optional) is in the naga cave at the north-west corner of the lake, on the right side. You have to swim there, then come back.",
  "Go to the south end of the lake and take the tunnel east, then north through the murlocs. Gelihast is in the dead-end room, with a buff shrine behind him.",
  "Leave Gelihast's room and take the tunnel down south to the Moonshrine. Lorgus Jett can stand on the way (several possible spots, Horde quest).",
  "At the water keep to the west side of the ruins. Baron Aquanis is only for the Horde quest: click the Fathom Stone under water to summon him.",
  "Cross the bridge south and go left (east) into the temple. Twilight Lord Kelris is in the middle, by the statue.",
  "Old Serra'kis is optional: go back outside the temple entrance and dive, he swims deep in the water below the temple. Watch your breath.",
  "In Kelris's room light the 4 fires one at a time, each calls a wave. After the fourth the east door opens, go straight on to the cave with Aku'mai.",
})
R("STOCKS", {
  "Więzienie ma kształt litery T. Od wejścia prosto głównym korytarzem. Targorr the Dread jest w jednej z cel, przy tym korytarzu albo za skrzyżowaniem.",
  "Na skrzyżowaniu w prawo (wschód). Kam Deepfury siedzi w celi po lewej stronie tego korytarza.",
  "Na końcu prawego korytarza, w przejściu do okrągłej sali, stoi Hamhock.",
  "Za Hamhockiem są trzy cele, w jednej z nich Bazil Thredd, główny cel.",
  "Wracamy do skrzyżowania i idziemy prosto, w lewe skrzydło. Dextren Ward jest w jednej z trzech cel na jego końcu, opcjonalny.",
  "Bruegal Ironknuckle to rzadki mob, może siedzieć w celi w lewym lub prawym korytarzu, zaglądamy po drodze.",
}, {
  "The prison is shaped like a T. Go straight down the main hall. Targorr the Dread is in one of the cells, along this hall or just past the crossroads.",
  "At the crossroads turn right (east). Kam Deepfury is in a cell on the left side of this corridor.",
  "At the end of the right corridor, in the doorway to the round room, stands Hamhock.",
  "Behind Hamhock are three cells, Bazil Thredd, the main target, is in one of them.",
  "Go back to the crossroads and straight on into the left wing. Dextren Ward is in one of the three cells at its end, optional.",
  "Bruegal Ironknuckle is a rare spawn, he can be in a cell in the left or right corridor, check on the way.",
})
R("SMGY", {
  "Od wejścia korytarzem do sali tortur (Chamber of Atonement). Tam Interrogator Vishas, opcjonalny.",
  "Z sali tortur wychodzimy na zachód, korytarzem na zewnątrz, na cmentarz (Forlorn Cloister).",
  "Przez cmentarz prosto główną ścieżką na zachód. Może stać jeden z rzadkich: Ironspine, Azshir the Sleepless albo Fallen Champion, opcjonalnie.",
  "Na końcu ścieżki wchodzimy do grobowca Honor's Tomb. W głębi Bloodmage Thalnos, ostatni boss.",
  "Headless Horseman jest tylko w czasie Hallow's End, przywołuje się go na cmentarzu.",
}, {
  "From the entrance follow the corridor to the torture room (Chamber of Atonement). Interrogator Vishas is there, optional.",
  "Leave the torture room to the west, the corridor leads outside to the graveyard (Forlorn Cloister).",
  "Cross the graveyard straight along the main path west. One of the rares can be up: Ironspine, Azshir the Sleepless or Fallen Champion, optional.",
  "At the end of the path enter the tomb, Honor's Tomb. Bloodmage Thalnos, the last boss, is deep inside.",
  "Headless Horseman is only there during Hallow's End, he is summoned in the graveyard.",
})
R("GNOMER", {
  "Skrót: z Workshop Key (albo rogue z lockpickingiem) wchodzimy tylnymi drzwiami, na północy Train Depot, prosto do Engineering Labs. Wtedy od kroku 6.",
  "Od głównego wejścia rampą w dół na górną galerię Hall of Gears. Opcjonalnie Grubbis: galerią w lewo i tunelem na południowy wschód, gadamy z Emi.",
  "Galerią na drugą stronę sali, do południowo-zachodniego wyjścia. Tam Clean Zone i schodami w dół do Dormitory.",
  "Z Dormitory wychodzimy na północ, na dno Hall of Gears. Chodzi tu Viscous Fallout, opcjonalny. Dalej wyjściem na zachód.",
  "Korytarzem do okrągłego Launch Bay. Galerią w prawo, pół okrążenia, i zachodnim mostkiem na środek: Electrocutioner 6000 (daje Workshop Key).",
  "Mostkiem z powrotem i galerią przez południe do zejścia na południowym wschodzie, do Engineering Labs. Crowd Pummeler 9-60 stoi na górnej południowej półce.",
  "Z Engineering Labs wychodzimy na północ, na dolny poziom Launch Bay. Obchodzimy go i bierzemy południowo-zachodnie wyjście.",
  "To korytarz do Tinkers' Court, uwaga na miny. Bywa tu rzadki Dark Iron Ambassador. Na końcu okrągła sala: Mekgineer Thermaplugg.",
}, {
  "Shortcut: with a Workshop Key (or a rogue with lockpicking) use the back door, north side of the Train Depot, straight into Engineering Labs. Then start at step 6.",
  "From the main entrance go down the ramp to the upper walkway of the Hall of Gears. Optional Grubbis: walkway left, then the south-east tunnel, talk to Emi.",
  "Follow the walkway to the other side of the hall, to the south-west exit. There is the Clean Zone and stairs down to the Dormitory.",
  "Leave the Dormitory to the north onto the floor of the Hall of Gears. Viscous Fallout roams here, optional. Go on through the west exit.",
  "Follow the corridor to the round Launch Bay. Go right, half way around, and over the west bridge to the middle: Electrocutioner 6000 (drops the Workshop Key).",
  "Back over the bridge and around by the south to the way down in the south-east, to Engineering Labs. Crowd Pummeler 9-60 is on the upper south ledge.",
  "Leave Engineering Labs to the north, to the lower level of the Launch Bay. Go around it and take the south-west exit.",
  "This is the corridor to Tinkers' Court, watch out for mines. The rare Dark Iron Ambassador can be here. In the round room at the end: Mekgineer Thermaplugg.",
})
R("SMLIB", {
  "Od wejścia długim korytarzem na południe, aż na duży dziedziniec (Huntsman's Cloister).",
  "Houndmaster Loksey z psami jest w sali za południowym wyjściem z dziedzińca. Opcjonalny, potem wracamy na dziedziniec.",
  "Z dziedzińca wychodzimy na wschód i korytarzem na północ, przez Gallery of Treasures.",
  "Dalej długą salą z regałami na wschód, do jej końca, i skręcamy w prawo, na południe.",
  "Prosto po czerwonym dywanie do okrągłej sali na końcu. Tam Arcanist Doan, ostatni boss.",
  "W skrzyni za Doanem leży The Scarlet Key, otwiera Armory i Cathedral.",
}, {
  "From the entrance follow the long corridor south to the big courtyard (Huntsman's Cloister).",
  "Houndmaster Loksey and his dogs are in the room behind the south exit of the courtyard. Optional, then return to the courtyard.",
  "Leave the courtyard to the east and follow the corridor north, through the Gallery of Treasures.",
  "Then go along the long hall with bookshelves east to its end and turn right, to the south.",
  "Straight along the red carpet to the round room at the end. Arcanist Doan, the last boss, is there.",
  "The chest behind Doan holds The Scarlet Key, it opens the Armory and the Cathedral.",
})
R("RFK", {
  "Od wejścia rowem między cierniami do rozwidlenia w kształcie T. Główna droga w prawo (wschód).",
  "Roogug jest opcjonalny: na tym rozwidleniu w lewo i krętym tunelem do końca. Potem trzeba wrócić na rozwidlenie.",
  "Prawą drogą przez szeroką jaskinię w górę, do północnego rozwidlenia. Aggem Thorncurse (opcjonalny) jest w sali w dół na południowy wschód.",
  "Z północnego rozwidlenia na wschód, do końca, stoi Death Speaker Jargba, też opcjonalny. Główna droga idzie na zachód.",
  "Idziemy więc na zachód, do dużej sali, tam Overlord Ramtusk ze strażnikami.",
  "Od Ramtuska na południe i na zachód, przez drewniane mosty. Przy mostach bywa rzadki Earthcaller Halmgar. Uważamy na moby w stealthu.",
  "Za mostami jaskinia nietoperzy. Agathelos the Raging (opcjonalny) jest za barierą: bijemy dwóch Ward Keeperów przed nią i tunelem na południe do końca.",
  "Od bariery idziemy na północ przez jaskinię. W ślepej wnęce na północnym zachodzie bywa rzadki Blind Hunter.",
  "Z północnej części jaskini na wschód i w górę, do końca tunelu. Na platformie przy chacie Charlga Razorflank, ostatni boss.",
}, {
  "From the entrance follow the trench between the thorns to a T-junction. The main way is right (east).",
  "Roogug is optional: at this junction go left and follow the winding tunnel to its end. Then you have to come back to the junction.",
  "Take the right way up through the wide cave to the northern fork. Aggem Thorncurse (optional) is in the room down to the south-east.",
  "From the northern fork all the way east is Death Speaker Jargba, also optional. The main way goes west.",
  "So go west to the next big room, Overlord Ramtusk is there with his guards.",
  "From Ramtusk go south and then west over the wooden bridges. The rare Earthcaller Halmgar can be near the bridges. Watch for stealthed mobs.",
  "Past the bridges is the bat cave. Agathelos the Raging (optional) is behind a barrier: kill the two Ward Keepers in front of it, then the tunnel south to its end.",
  "From the barrier go north through the cave. The rare Blind Hunter can be in the dead-end nook in the north-west.",
  "From the north part of the cave go east and up to the end of the tunnel. Charlga Razorflank, the last boss, is on the platform by her hut.",
})
R("SMARM", {
  "Od wejścia krótkim korytarzem na plac ćwiczeń (Training Grounds). Przechodzimy cały plac i wychodzimy na północ.",
  "Korytarzem do pierwszych sal zbrojowni. Idziemy przez nie na północ i na ich końcu wychodzimy w prawo.",
  "Korytarzem do drugich sal. Przez nie znowu na północ i na ich końcu wychodzimy w lewo.",
  "Ostatni poprzeczny korytarz bierzemy w prawo, do końca. Za nim okrągła sala, tam Herod, jedyny boss.",
  "Gdy Herod padnie, od razu wbiega tłum Scarlet Trainee, więc zostajemy razem w sali.",
}, {
  "From the entrance take the short corridor to the Training Grounds. Cross the whole yard and leave to the north.",
  "The corridor leads to the first armory halls. Go through them north and leave on the right at their end.",
  "The corridor leads to the second set of halls. Again go north through them and leave on the left at their end.",
  "In the last crosswise corridor go right to its end. Behind it is the round hall with Herod, the only boss.",
  "When Herod dies, a crowd of Scarlet Trainees runs in at once, so stay together in the hall.",
})
R("SMCATH", {
  "Od wejścia korytarzem na zachód, na jego końcu w prawo do ogrodu z basenem (Chapel Gardens).",
  "Przez ogród prosto na północ, bokiem basenu, do drzwi katedry.",
  "W katedrze czyścimy nawę i boczne pokoje, dopiero potem idziemy pod ołtarz, bo boss woła wszystkich na pomoc.",
  "High Inquisitor Fairbanks (opcjonalny): na prawo od ołtarza, w małym pokoju klikamy pochodnię na ścianie, otwiera się ukryte przejście.",
  "Przed ołtarzem Scarlet Commander Mograine. Gdy padnie, z pokoju za ołtarzem wychodzi High Inquisitor Whitemane i go wskrzesza. Bijemy oboje, koniec.",
}, {
  "From the entrance take the corridor west, at its end turn right into the garden with the pool (Chapel Gardens).",
  "Go straight north through the garden, along the side of the pool, to the cathedral door.",
  "In the cathedral clear the nave and the side rooms first, only then go to the altar, because the boss calls everybody for help.",
  "High Inquisitor Fairbanks (optional): right of the altar, in the small room click the torch on the wall, a hidden passage opens.",
  "Scarlet Commander Mograine is at the altar. When he falls, High Inquisitor Whitemane comes from the room behind it and resurrects him. Kill both, done.",
})
R("RFD", {
  "Zaraz za wejściem rozwidlenie. W prawo jest skrót prosto do spirali (od razu krok 6), ale z bardzo trudnymi grupami. Normalnie idziemy w lewo.",
  "Krętym tunelem na wschód, przez salę z idolem i ogniskiem, do dużej komory z gongiem (Caller's Chamber).",
  "Tuten'kash jest opcjonalny: gong z tyłu komory uderzamy 3 razy, po każdym razie bijemy pająki, za trzecim wychodzi boss.",
  "Z komory wyjściem na południe i tunelem na wschód, do końca. Na stercie kości (Bone Pile) stoi Mordresh Fire Eye.",
  "Plaguemaw the Rotting tylko z eskorty: przed Bone Pile w lewo do Murder Pens, bierzemy Belnistrasza i bronimy go przy idolu z kroku 2.",
  "Od Mordresha wracamy i długim przejściem cały czas na zachód, do podnóża wielkiej spirali (Spiral of Thorns). Tam chodzi Glutton.",
  "Spiralą cały czas w górę. Na początku podejścia bywa rzadki Ragglesnout, opcjonalny.",
  "Na samym szczycie spirali Amnennar the Coldbringer, ostatni boss.",
}, {
  "Right after the entrance is a fork. Right is a shortcut straight to the spiral (go to step 6), but its packs are very hard. Normally go left.",
  "Follow the winding tunnel east, through the room with the idol and the fire, to the big chamber with a gong (Caller's Chamber).",
  "Tuten'kash is optional: ring the gong at the back of the chamber 3 times, kill the spiders after each ring, the boss comes on the third.",
  "Leave the chamber to the south and follow the tunnel east to its end. Mordresh Fire Eye stands on the Bone Pile.",
  "Plaguemaw the Rotting only comes with the escort: left before the Bone Pile to the Murder Pens, take Belnistrasz and protect him at the idol from step 2.",
  "From Mordresh go back and follow the long passage west all the way to the foot of the big spiral (Spiral of Thorns). Glutton patrols there.",
  "Go up the spiral all the way. The rare Ragglesnout can be where the climb begins, optional.",
  "At the very top of the spiral is Amnennar the Coldbringer, the last boss.",
})
R("ULDA", {
  "Od głównego wejścia czyścimy pierwszą część, w Hall of the Keepers bijemy trogga Revelosh, z niego bierzemy Shaft of Tsol.",
  "W sali ze stołem (Dig Two) siedzą The Lost Dwarves, wrodzy tylko dla Hordy. Ze skrzyni Baelog's Chest bierzemy Gni'kiv Medallion i łączymy go z Shaft of Tsol w Staff of Prehistoria.",
  "W Map Chamber (sala z makietą miasta) czyścimy rogi, bo są tam ukryte troggi. Kładziemy laskę na postumencie po lewej stronie makiety, otwierają się drzwi i wychodzi Ironaya.",
  "Dalej jaskinia Echomok Cavern. Obsidian Sentinel jest opcjonalny, pilnuje tylnych drzwi, czyli drugiego wejścia do Uldaman. Kto go nie potrzebuje, idzie dalej.",
  "Idziemy przez Temple Hall, salę pełną filarów i kamiennych krasnoludów. Na jej końcu stoi Ancient Stone Keeper.",
  "Potem Dig Three, wykopalisko krasnoludów Dark Iron, tam Galgann Firehammer. Za nim The Stone Vault z troggami i ich wodzem, Grimlok.",
  "Szukamy okrągłej sali z filarami i ołtarzem Altar of the Keepers na środku. Czyścimy ją i klikamy ołtarz razem, najlepiej w trzy osoby. Po zabiciu czterech Stone Keeperów otwierają się drzwi.",
  "Za drzwiami korytarzem i rampami w dół do okrągłej sali na samym dole. Czyścimy dojście, klikamy ołtarz i budzi się Archaedas, ostatni boss.",
}, {
  "From the main entrance clear the first part and kill the trogg Revelosh in the Hall of the Keepers, he drops the Shaft of Tsol.",
  "The room with a table (Dig Two) holds The Lost Dwarves, hostile to Horde only. Take the Gni'kiv Medallion from Baelog's Chest and combine it with the Shaft of Tsol into the Staff of Prehistoria.",
  "In the Map Chamber (room with a model city) clear the corners, stealthed troggs hide there. Use the staff on the pedestal on the left side of the model, the door opens and Ironaya comes out.",
  "Next is the Echomok Cavern. Obsidian Sentinel is optional, he guards the back door, the second entrance of Uldaman. If you do not need him, walk on.",
  "Go through the Temple Hall, full of pillars and stone dwarves. Ancient Stone Keeper stands at its end.",
  "Then Dig Three, the Dark Iron dwarf excavation, with Galgann Firehammer. After it The Stone Vault with troggs and their chieftain, Grimlok.",
  "Find the round pillared room with the Altar of the Keepers in the middle. Clear it and click the altar together, best with three people. Killing the four Stone Keepers opens the door.",
  "Behind the door follow the corridor and the ramps down to the round room at the very bottom. Clear the way, click the altar and Archaedas, the last boss, wakes up.",
})
R("ZF", {
  "Miasto pod gołym niebem, obchodzimy je dookoła. Od wejścia do ołtarza z kapłanami cienia, tam pierwszy skręt w lewo, na taras ze skarabeuszami. Tu chodzi Theka the Martyr.",
  "Opcjonalnie: na placu Theki po prawej jest szczelina w murze, prowadzi do jaskini bazyliszków. Tam Antu'sul. Potem wracamy na plac.",
  "Za placem Theki jest cmentarz. Nie otwieramy grobów, wychodzą z nich zombie. Na końcu cmentarza przy kotle stoi Witch Doctor Zum'rah.",
  "Dalej piramida. Najpierw czyścimy wszystko pod nią, potem schodami na szczyt. Zabijamy Sandfury Executioner i jego kluczem otwieramy klatki, startuje Pyramid Event (Sergeant Bly).",
  "Bronimy się na szczycie schodów. Gdy ekipa Bly'a zejdzie na dół, idziemy za nią. U stóp piramidy bijemy: Nekrum Gutchewer i Shadowpriest Sezz'ziz.",
  "Gadamy z goblinem Weegli Blastfuse, wysadzi drzwi do ostatniej części. Z Bly'em gadamy dopiero potem i tylko, gdy chcemy z nim walczyć.",
  "Za wysadzonymi drzwiami długim korytarzem pod górę. Na końcu czeka Chief Ukorz Sandscalp z Ruuzlu.",
  "Opcjonalnie: wracamy korytarzem w dół i w lewo na dziedziniec z basenem. Stoi tam Hydromancer Velratha, a gong na końcu basenu przyzywa Gahz'rilla.",
}, {
  "An open air city, we walk around it in a circle. From the entrance to the altar with shadowpriests, there the first left, to the terrace with scarabs. Theka the Martyr walks here.",
  "Optional: on Theka's terrace a gap in the wall on the right leads to the basilisk cave with Antu'sul. Then come back to the terrace.",
  "Past Theka's terrace is the graveyard. Do not open the graves, zombies come out. Witch Doctor Zum'rah stands by a cauldron at the back of the graveyard.",
  "Next the pyramid. Clear everything below it first, then up the stairs. Kill the Sandfury Executioner on top and open the cages with his key, this starts the Pyramid Event (Sergeant Bly).",
  "Hold the top of the stairs. When Bly's crew walks down, follow them. At the foot of the pyramid kill Nekrum Gutchewer and Shadowpriest Sezz'ziz.",
  "Talk to the goblin Weegli Blastfuse, he blows up the door to the last part. Talk to Bly only after that, and only if you want to fight him.",
  "Behind the blown door take the long corridor uphill. Chief Ukorz Sandscalp waits at the end with Ruuzlu.",
  "Optional: go back down the corridor and left to the courtyard with the pool. Hydromancer Velratha stands there, and the gong at the end of the pool summons Gahz'rilla.",
})
R("MARA", {
  "W jaskiniach przed instancją jest rozwidlenie: pomarańczowe kryształy w prawo, purpurowe w lewo. Zaczynamy od pomarańczowego portalu.",
  "Pomarańczowym skrzydłem idziemy w głąb przez szlamy i rośliny, tam Noxxion. Razorlash jest opcjonalny, stoi na końcu bocznej ścieżki.",
  "Drugie skrzydło jest purpurowe, ma osobny portal i łączy się z pomarańczowym u góry Poison Falls. Na jego końcu, w budynku satyrów, siedzi Lord Vyletongue.",
  "U góry Poison Falls w wodzie chodzi czasem rzadki Meshlok the Harvester. Potem zeskakujemy na dół i wzdłuż południowej ściany idziemy na zachód, tam Celebras the Cursed.",
  "Za Celebrasem skaczemy z wodospadu do jeziora. To Earth Song Falls, wewnętrzna część. Z Scepter of Celebras można się tu przenieść od razu z postumentu przed instancją.",
  "Opcjonalnie: nad jeziorem trzymamy się prawej i spiralną rampą w górę, na szczycie stoi Landslide. Potem wracamy na dół.",
  "Opcjonalnie: na dole tej rampy zaczyna się jaskinia z wężami Deep Borer, w niej goblin Tinkerer Gizlock.",
  "Znad jeziora w lewo, przez Zaetar's Grave i gigantów w dół, do platformy nad wodą. Tam stoi ostatni boss, Princess Theradras.",
  "Opcjonalnie: po niej skaczemy z platformy do wody. Najpierw patrzymy w dół, bo przy wodospadzie pływa krokodyl Rotgrip.",
}, {
  "In the caves before the instance there is a fork: orange crystals to the right, purple to the left. Start with the orange portal.",
  "Go deep into the orange wing past oozes and plants to Noxxion. Razorlash is optional, he stands at the end of a side path.",
  "The second wing is purple, it has its own portal and joins the orange one at the top of Poison Falls. At its end, in the satyr building, is Lord Vyletongue.",
  "The rare Meshlok the Harvester sometimes walks in the water at the top of Poison Falls. Then jump down and follow the southern wall west to Celebras the Cursed.",
  "Past Celebras jump down the waterfall into the lake. This is Earth Song Falls, the inner part. The Scepter of Celebras teleports you here straight from the pedestal outside.",
  "Optional: from the lake keep right and go up the spiral ramp, Landslide stands at the top. Then come back down.",
  "Optional: at the bottom of that ramp starts a cave with Deep Borer snakes, the goblin Tinkerer Gizlock is inside.",
  "From the lake go left, through Zaetar's Grave and past the giants down to the platform above the water. The last boss, Princess Theradras, stands there.",
  "Optional: after her jump from the platform into the water. Look down first, the crocolisk Rotgrip swims by the waterfall.",
})
R("ST", {
  "Za portalem jest skrzyżowanie z trzema drogami: w prawo i w dół do posągów, prosto na górny pierścień do sześciu trolli, w lewo do Jammal'ana.",
  "Opcjonalnie: w prawo, spiralnymi schodami w dół do basenu z sześcioma balkonami. Klikamy posągi: południe, północ, płd. zach., płd. wsch., płn. zach., płn. wsch. Na środku staje Atal'alarion.",
  "Wracamy na skrzyżowanie i idziemy na górny pierścień. Na balkonach stoi sześć trolli, Atal'ai Troll Minibosses. Do części schodzi się krótkimi schodami. Zabijamy wszystkie, kolejność dowolna.",
  "Szósty troll wyłącza barierę. Wracamy na skrzyżowanie i lewą drogą w dół do wielkiej okrągłej sali. Czyścimy w niej smokowce, bo inaczej pomogą ostatniemu bossowi.",
  "Z okrągłej sali korytarzem na wschód. Czyścimy całą salę trolli razem z bocznym przejściem, potem bijemy Jammal'an the Prophet i Ogom.",
  "Wracamy do okrągłej sali. Po śmierci Jammal'ana latają w niej dwa smoki, Dreamscythe and Weaver, bijemy je po kolei.",
  "Opcjonalnie: korytarz na zachód prowadzi do sali z kręgiem i czterema paleniskami. Tam przyzywa się Avatar of Hakkar, potrzebny Egg of Hakkar z zadania.",
  "Z okrągłej sali korytarzem na południe. Pilnuje go para smoków, Morphaz and Hazzas. Za nimi w ostatniej sali czeka sam Shade of Eranikus.",
}, {
  "Behind the portal is a junction with three ways: right and down to the statues, straight on to the upper ring with six trolls, left to Jammal'an.",
  "Optional: right, down the spiral stairs to the pool with six balconies. Click the statues: south, north, south-west, south-east, north-west, north-east. Atal'alarion appears in the centre.",
  "Back at the junction go to the upper ring. Six trolls, the Atal'ai Troll Minibosses, stand on its balconies, some down a short flight of stairs. Kill all six, in any order.",
  "The sixth troll drops the barrier. Return to the junction and take the left way down to the big round room. Clear its dragonkin, otherwise they help the last boss.",
  "From the round room take the corridor east. Clear the whole troll room including the side passage, then kill Jammal'an the Prophet and Ogom.",
  "Go back to the round room. After Jammal'an's death two drakes fly there, Dreamscythe and Weaver, kill them one by one.",
  "Optional: the corridor west leads to a room with a circle and four braziers. Avatar of Hakkar is summoned there, you need the Egg of Hakkar from a quest.",
  "From the round room take the corridor south, guarded by two drakes, Morphaz and Hazzas. Behind them the Shade of Eranikus waits alone in the last room.",
})
R("BRD", {
  "Od wejścia prosto przez łuk do więzienia, Detention Block. Brama po lewej wymaga Shadowforge Key. High Interrogator Gerstahn (opcjonalna, klucz do cel) jest w południowej pętli, na jej końcu.",
  "Północnym korytarzem więzienia, po którym chodzi Lord Roccor, schodzimy do najniższego punktu. Po wschodniej stronie jest brama na arenę Ring of Law. Stajemy na kracie na środku i bijemy fale.",
  "Bramy się otwierają. Opcjonalnie: schodami na trybuny i dookoła na drugą stronę (Pyromancer Loregrain), dalej na północ i pochylniami w dół. Tam Fineous Darkvire, z niego Ironfel.",
  "Z Ironfel do pomnika Franclorna na południe od areny po Shadowforge Key (wymaga questa Dark Iron Legacy). Opcjonalnie za bramą przy wejściu Dark Iron Highway: na zachodzie Bael'Gar, na wschodzie Lord Incendius.",
  "Za areną, w East Garrison, schodzimy schodami do wielkiego koła, Shadowforge Lock, i używamy klucza. Wracamy na górę, przejście do West Garrison jest już otwarte.",
  "W West Garrison są dwa zejścia. Lewe prowadzi do General Angerforge. Wracamy na górę i prawym do Manufactory, tam po przeciwnej stronie hali stoi Golem Lord Argelmach.",
  "Z Manufactory na wschód, przez most do karczmy The Grim Guzzler. Od Plugger Spazzring kupujemy piwo i dajemy je Private Rocknot, aż się upije. Wtedy Phalanx rozbija tylne drzwi, bijemy go.",
  "Tylnymi drzwiami na balkon i w drzwi po lewej, tam Ambassador Flamelash. Wychodzimy drugimi drzwiami po lewej, rampą w dół do grobowca. Gadamy z Doom'rel i bijemy The Seven po kolei.",
  "Skręt w prawo to Molten Core, idziemy prosto do The Lyceum. Moby szybko wracają, biegniemy razem przy ścianie. Z Shadowforge Flame Keeper bierzemy dwie pochodnie i palimy dwa znicze na końcu sali.",
  "Otwiera się The Iron Hall, korytarz z posągami, na końcu Magmus. Za nim sala tronowa i ostatni boss, Emperor Dagran Thaurissan.",
}, {
  "From the entrance go straight through the arch into the Detention Block. The gate on the left needs the Shadowforge Key. High Interrogator Gerstahn (optional, cell key) is at the end of the southern loop.",
  "Take the northern prison corridor, patrolled by Lord Roccor, to its lowest point. A gate on the east side leads to the arena, Ring of Law. Stand on the grate in the middle and kill the waves.",
  "The gates open. Optional: stairs up to the stands and round to the far side (Pyromancer Loregrain), then north and down the slopes to Fineous Darkvire, he drops Ironfel.",
  "Take Ironfel to Franclorn's monument south of the arena for the Shadowforge Key (needs the quest Dark Iron Legacy). Optional, behind the entrance gate, Dark Iron Highway: Bael'Gar in the west, Lord Incendius in the east.",
  "Past the arena, in the East Garrison, go down the stairs to the big wheel, the Shadowforge Lock, and use the key. Go back up, the way to the West Garrison is now open.",
  "The West Garrison has two stairways down. The left one leads to General Angerforge. Come back up and take the right one to the Manufactory, Golem Lord Argelmach is on the opposite side.",
  "From the Manufactory go east over the bridge to the tavern, The Grim Guzzler. Buy ale from Plugger Spazzring and give it to Private Rocknot until he is drunk. Phalanx then smashes the back door, kill him.",
  "Through the back door to the balcony and the door on the left, Ambassador Flamelash. Leave by the other door on the left, down the ramp to the tomb. Talk to Doom'rel and kill The Seven one by one.",
  "The right turn is Molten Core, go straight into The Lyceum. Mobs respawn fast, run together along the wall. Get two torches from Shadowforge Flame Keepers and light the two braziers at the back.",
  "This opens The Iron Hall, a corridor with statues, Magmus is at its end. Behind him is the throne room and the last boss, Emperor Dagran Thaurissan.",
})
R("LBRS", {
  "Schody w lewo to UBRS. My idziemy na most, przez łuk po prawej i zeskakujemy na półkę po prawej stronie mostu. Dalej sale z orkami i worgami.",
  "Za łukiem trzymamy się lewej ściany, rampą w dół, drewnianym mostem w lewo, potem następnym w prawo. Omijamy wielką szczelinę w podłodze i dochodzimy do rozwidlenia.",
  "Na rozwidleniu najpierw w lewo, łukiem z ogrami. Korytarzem i mostem do dużej sali, wzdłuż prawej ściany do końca, tam Highlord Omokk. Wracamy na rozwidlenie.",
  "Teraz w prawo, w dół zbocza do trolli. W dużej sali schody na środku przeciwnej ściany prowadzą w górę, tam Shadow Hunter Vosh'gajin (opcjonalna).",
  "Z sali trolli zboczami w dół, przez środkową platformę, aż do drzwi i małej sali. Tam War Master Voone. Potem wracamy na sam początek strefy trolli.",
  "Przy drzwiach do dużej sali trolli zeskakujemy w róg tuż pod nami, lądujemy w alei orków. Idziemy nią prosto, potem w jaskinie pająków, tam Mother Smolderweb.",
  "Trzymamy się prawej i rampą w górę na platformę ogrów ze stosem czaszek. Opcjonalnie przyzywa się tu Urok Doomhowl, potrzebna głowa Omokka i Roughshod Pike.",
  "Dalej schodami w górę i w prawo. Po lewej stronie schodów jest wejście do legowiska worgów, tam Halycon, a po jej śmierci wbiega Gizrul the Slavener.",
  "Po wyjściu z legowiska szerokie schody po prawej prowadzą do magazynu, tam Quartermaster Zigris (opcjonalny).",
  "Drugimi schodami do wielkiej sali ze szczelinami w podłodze. Przechodzimy do przeciwległych drzwi, dalej prawą stroną i w górę. Na końcu Overlord Wyrmthalak.",
}, {
  "The stairs on the left lead to UBRS. We go to the bridge, through the arch on the right, and jump down to the ledge on the right side of the bridge. Rooms with orcs and worgs follow.",
  "Past the arch hug the left wall, down the ramp, over the wooden bridge to the left, then the next one to the right. Walk around the big crack in the floor to the fork.",
  "At the fork go left first, through the arch with ogres. Corridor and bridge to a big room, along the right wall to the end, Highlord Omokk is there. Return to the fork.",
  "Now right, down the slope to the trolls. In the big room the stairs in the middle of the far wall lead up to Shadow Hunter Vosh'gajin (optional).",
  "From the troll room go down the slopes past the middle platform to a door and a small room with War Master Voone. Then return to the very start of the troll area.",
  "Next to the door of the big troll room jump down into the corner just below, you land in the orc alley. Follow it straight, then into the spider caves to Mother Smolderweb.",
  "Keep right and go up the ramp to the ogre platform with a pile of skulls. Optional: Urok Doomhowl is summoned here, you need Omokk's head and a Roughshod Pike.",
  "Go on up the stairs and right. On the left of the stairs is the entrance to the worg den: Halycon and Gizrul the Slavener, he runs in when she dies.",
  "Leaving the den, the wide stairs on the right lead up to the storeroom of Quartermaster Zigris (optional).",
  "Take the other stairs to the big hall with cracks in the floor. Cross to the opposite door, then keep right and go up. Overlord Wyrmthalak is at the end.",
})
R("DME", {
  "Wchodzimy głównym wejściem, z dziedzińca. Na pierwszym zakręcie stoi imp Pusillin. Zagadujemy go, ucieka, idziemy za nim i zagadujemy znowu.",
  "Gonimy go do końca Hidden Reach, uwaga na niewidzialne satyry. Na małej platformie w końcu walczy i daje Crescent Key. Bez potrzeby klucza można go pominąć.",
  "Wracamy do dużej sali, którą minęliśmy w Hidden Reach. Rampa z tyłu sali prowadzi w górę, tam Lethtendris (opcjonalna). Schodzimy z powrotem.",
  "Z dołu rampy łukowatą salą w dół do małego basenu, tam żywiołak wody Hydrospawn.",
  "Północnymi drzwiami z sali Hydrospawna idziemy na górę. Na platformie z ołtarzem stoi Zevrim Thornhoof. Jego śmierć uwalnia drzewca Old Ironbark, bez tego nie przejdziemy.",
  "Z platformy Zevrima zeskakujemy w południowo-zachodnim rogu, koło basenu. Południowo-zachodnimi drzwiami wychodzimy do ogrodu, Conservatory.",
  "W ogrodzie wzdłuż wschodniej ściany do północnych drzwi. Gadamy z Old Ironbark, rozbija je. Dalej rampą w dół, czyścimy Warpwood Crushery, na dole ostatni boss, Alzzin the Wildshaper.",
  "Po walce tunel za obozem Alzzina wyprowadza nas na zewnątrz, na środek Dire Maul.",
}, {
  "Use the main entrance from the courtyard. The imp Pusillin stands at the first corner. Talk to him, he runs away, follow him and talk again.",
  "Chase him to the end of the Hidden Reach, mind the invisible satyrs. On a small platform he finally fights and drops the Crescent Key. Skip him if you do not need the key.",
  "Go back to the big room we passed in the Hidden Reach. The ramp at its back leads up to Lethtendris (optional). Come back down.",
  "From the bottom of the ramp take the curved hall down to a small pool with the water elemental Hydrospawn.",
  "Leave Hydrospawn's room by the north door and go upstairs. Zevrim Thornhoof stands on a platform with an altar. His death frees the treant Old Ironbark, without that we cannot pass.",
  "From Zevrim's platform jump down at the south-west corner, near the pool. Take the south-west door to the garden, the Conservatory.",
  "In the garden hug the east wall to the north door. Talk to Old Ironbark, he smashes it. Then down the ramp, clear the Warpwood Crushers, the last boss Alzzin the Wildshaper is at the bottom.",
  "After the fight the tunnel behind Alzzin's camp takes us outside, to the middle of Dire Maul.",
})
R("DMW", {
  "Drzwi do zachodniego skrzydła otwiera Crescent Key (z Pusillina we wschodnim skrzydle) albo rogue. Cel: wyłączyć pięć pylonów, zabijając strażników przy każdym.",
  "Tuż za wejściem jest ogród. Pierwszy pylon stoi na środku, na wprost wejścia. Czyścimy drzewce w całym ogrodzie, zanim ruszymy bossa.",
  "Tendris Warpwood pilnuje drzwi, które prowadzą w stronę więzienia Immol'thara. Zabijamy go i idziemy dalej tymi drzwiami.",
  "Rampami na górę, do Court of the Highborne, nad ogrodem Tendrisa. Są tu dwa kolejne pylony i Illyanna Ravenoak.",
  "Opcjonalnie: na dole, wśród nieumarłych, chodzi Magister Kalendris. Potem wracamy na trasę do więzienia.",
  "Wchodzimy do więzienia Immol'thara. Ostatnie dwa pylony stoją po obu stronach wejścia. Gdy wszystkie pięć zgaśnie, bariera znika i bijemy: Immol'thar.",
  "Z więzienia małym tunelem do biblioteki, The Athenaeum. W jej południowo-zachodnim rogu stoi ostatni boss, Prince Tortheldrin.",
}, {
  "The door to the west wing opens with the Crescent Key (from Pusillin in the east wing) or a rogue. Goal: turn off five pylons by killing the guardians at each one.",
  "Right behind the entrance is a garden. The first pylon stands in the middle, straight ahead. Clear the ancients in the whole garden before pulling the boss.",
  "Tendris Warpwood guards the door that leads towards Immol'thar's prison. Kill him and go on through that door.",
  "Take the ramps up to the Court of the Highborne, above Tendris's garden. Two more pylons and Illyanna Ravenoak are here.",
  "Optional: Magister Kalendris is down below among the undead. Then return to the way to the prison.",
  "Enter Immol'thar's prison. The last two pylons stand on both sides of the doorway. When all five are off the barrier drops and we kill Immol'thar.",
  "From the prison take the small tunnel to the library, The Athenaeum. The last boss, Prince Tortheldrin, stands in its south-west corner.",
}, { immolthar = 6 })
R("DMN", {
  "Drzwi do północnego skrzydła otwiera Crescent Key (z Pusillina we wschodnim skrzydle) albo rogue. Jeśli robimy Tribute, omijamy strażników i na końcu bijemy tylko króla.",
  "Wchodzimy na górny poziom dużego dziedzińca. Idziemy na wschód ścieżką wzdłuż muru, po północnej stronie schodzimy na środek. Tu chodzi Guard Mol'dar, ma Gordok Inner Door Key.",
  "Na zachód od niego stoi Stomper Kreeg (opcjonalny). Idziemy dalej na zachód do rampy, potem wzdłuż północnej ściany do zamkniętych drzwi.",
  "Klucz do tych drzwi, Gordok Courtyard Key, leży w skrzyni na placu na południe od nich, gdzie patroluje Guard Fengus. Wracamy z kluczem i otwieramy.",
  "W środku, na parterze, od ściany do ściany chodzi Guard Slip'kik. Mijamy go i idziemy rampami na piętro.",
  "Na piętrze są drzwi Gordok Inner Door, otwiera je klucz Mol'dara albo rogue. Za nimi korytarz, w nim Captain Kromcrush. Z Gordok Ogre Suit da się go odesłać bez walki.",
  "Dalej ścieżką z psami do ostatniej sali. Tam King Gordok i jego pomocnik Cho'Rush. Przy Tribute Cho'Rush musi przeżyć.",
}, {
  "The door to the north wing opens with the Crescent Key (from Pusillin in the east wing) or a rogue. For a Tribute run avoid the guards and kill only the king at the end.",
  "We enter on the upper level of a big courtyard. Go east along the wall, on the north side go down to the centre. Guard Mol'dar patrols here, he has the Gordok Inner Door Key.",
  "West of him is Stomper Kreeg (optional). Go on west to the ramp, then follow the northern wall to a locked door.",
  "The key for it, the Gordok Courtyard Key, is in a chest in the yard south of the door, where Guard Fengus patrols. Come back with the key and open it.",
  "Inside, on the ground floor, Guard Slip'kik walks from wall to wall. Pass him and take the ramps up to the second floor.",
  "Upstairs is the Gordok Inner Door, opened by Mol'dar's key or a rogue. Behind it is a corridor with Captain Kromcrush. With a Gordok Ogre Suit you can send him away without a fight.",
  "Follow the path with dogs to the last room with King Gordok and his helper Cho'Rush. For a Tribute run Cho'Rush must stay alive.",
})
R("UBRS", {
  "Za portalem schodami po lewej w górę, do drzwi Upper Blackrock Spire. Jeśli są zamknięte, ktoś musi mieć Seal of Ascension. Prosto i na most to LBRS, tam nie idziemy.",
  "Pierwsza hala ma siedem bocznych komnat z runami. Czyścimy halę, potem każdą komnatę po kolei. Gdy zgaśnie siódma runa, otwierają się drzwi dalej.",
  "Schodami w górę do sali z ołtarzem. Wchodzimy wszyscy, klikamy ołtarz i zabijamy orków, wtedy uwalnia się Pyroguard Emberseer.",
  "Dalej The Rookery, sala z jajami. Idziemy prosto i rampą w górę, nie depczemy jaj. Opcjonalnie: po lewej mały czerwony obelisk Father Flame przyzywa bossa Solakar Flamewreath.",
  "U góry rampy brama po lewej to ślepa odnoga: Goraluk Anvilcrack i rzadki Jed Runewatcher, obaj opcjonalni. Główna droga idzie w prawo.",
  "W prawo i następnymi schodami w górę, wychodzimy nad arenę. Schodzimy na nią albo skaczemy, ale cała grupa naraz. Po falach wychodzi Gyth i Warchief Rend Blackhand.",
  "Otwiera się brama za areną. Przez dużą salę orków i smokowców do sali z kośćmi, na jej końcu leży The Beast.",
  "Za Bestią długim mostem do ostatniej hali. Stoi tam General Drakkisath z dwoma strażnikami, to koniec instancji.",
}, {
  "Behind the portal take the stairs on the left up to the door of Upper Blackrock Spire. If it is locked, somebody needs the Seal of Ascension. Straight on to the bridge is LBRS, do not go there.",
  "The first hall has seven side rooms with runes. Clear the hall, then every room one by one. When the seventh rune goes out, the door opens.",
  "Up the stairs to the room with an altar. Everyone gets in, click the altar and kill the orcs, then Pyroguard Emberseer breaks free.",
  "Next is The Rookery, a room full of eggs. Go straight and up the ramp, do not step on eggs. Optional: the small red obelisk on the left, Father Flame, summons Solakar Flamewreath.",
  "At the top of the ramp the gate on the left is a dead end with Goraluk Anvilcrack and the rare Jed Runewatcher, both optional. The main way goes right.",
  "Go right and up the next stairs, we come out above the arena. Walk down or jump, but the whole group at once. After the waves come Gyth and Warchief Rend Blackhand.",
  "The gate behind the arena opens. Through a big room of orcs and dragonkin to the room with bones, The Beast lies at its back.",
  "Past The Beast take the long bridge to the last hall. General Drakkisath stands there with two guards, this is the end.",
})
R("SCHOLO", {
  "Od wejścia przez most i pierwszą salę, The Reliquary, do Chamber of Summoning. Patrole przychodzą spod schodów, czyścimy powoli.",
  "Opcjonalnie: na balkonie przy Chamber of Summoning, po północnej stronie, stoi znicz. Przyzywa się tam Kirtonos the Herald, potrzebny Blood of Innocents z zadania.",
  "Dalej duża sala środkowa. Opcjonalnie: drogą po prawej schodzimy do piwnicy, tam Jandice Barov. Potem wracamy na górę.",
  "Z sali środkowej na południe do Great Ossuary, sali z małymi smokami. W środku w lewo i w dół do piwnicy, tam Rattlegore. Zabieramy z niego Viewing Room Key.",
  "Wracamy na górę, przez salę środkową na wschód, i kluczem otwieramy Viewing Room. Uczniowie nie atakują. Vectus and Marduk Blackpool walczą tylko przy zadaniu z Dawn's Gambit.",
  "Opcjonalnie: wyjście na południe z Viewing Room prowadzi do laboratorium, tam Ras Frostwhisper. Potem wracamy.",
  "Z Viewing Room na wschód, przez bramę i schodami w dół do hali Gandlinga. Wokół niej jest sześć komnat, trzy na górze i trzy na dole. Trzeba zabić wszystkich sześciu bossów.",
  "Komnaty na górze: po lewej Lorekeeper Polkelt, na środku Doctor Theolen Krastinov, po prawej Instructor Malicia.",
  "Komnaty na dole: po lewej Lady Illucia Barov, na środku Lord Alexei Barov, po prawej The Ravenian.",
  "Gdy padnie szósty boss, na środku hali pojawia się Darkmaster Gandling. Czyścimy komnaty do zera, bo w walce przenosi do nich graczy.",
}, {
  "From the entrance cross the bridge and the first room, The Reliquary, to the Chamber of Summoning. Patrols come from under the stairs, clear slowly.",
  "Optional: on the balcony on the north side of the Chamber of Summoning stands a brazier. Kirtonos the Herald is summoned there, you need the Blood of Innocents from a quest.",
  "Next is the big central room. Optional: the path on the right leads down to the basement with Jandice Barov. Then come back up.",
  "From the central room go south to the Great Ossuary, the room with whelps. Inside turn left and go down to the basement, Rattlegore is there. Loot the Viewing Room Key.",
  "Back up, through the central room to the east, and open the Viewing Room with the key. Students do not attack. Vectus and Marduk Blackpool fight only with the Dawn's Gambit quest.",
  "Optional: the south exit of the Viewing Room leads to the laboratory with Ras Frostwhisper. Then come back.",
  "From the Viewing Room go east, through the gate and down the stairs to Gandling's hall. Six rooms surround it, three upstairs and three downstairs. All six bosses must die.",
  "Upper rooms: Lorekeeper Polkelt on the left, Doctor Theolen Krastinov in the centre, Instructor Malicia on the right.",
  "Lower rooms: Lady Illucia Barov on the left, Lord Alexei Barov in the centre, The Ravenian on the right.",
  "When the sixth boss falls, Darkmaster Gandling appears in the middle of the hall. Clear the rooms fully, he teleports players into them.",
})
R("STRAT", {
  "Dwie strony: Scarlet od głównej bramy, Baron od Service Entrance (Key to the City albo rogue). Od głównej bramy wchodzimy na King's Square i na pierwszym rozwidleniu w lewo.",
  "Idziemy ulicą obok sklepu z tytoniem. W przejściu pod łukiem może wyjść The Unforgiven z duchami (opcjonalny). Za podwójną bramą, pułapką ze szczurami, znowu w lewo na Crusaders' Square.",
  "Czyścimy cały Crusaders' Square przed Scarlet Bastion, wtedy wybiega Timmy the Cruel. Do Bastionu wchodzimy ze Scarlet Key albo z roguem.",
  "W Bastionie idziemy korytarzami. Z trzeciego korytarza zamknięta brama prowadzi w dół do zbrojowni z armatami, The Hoard, tam Cannon Master Willey. Wracamy na korytarz.",
  "Na końcu ostatniego korytarza po lewej jest biblioteka, Archivist Galford. Po prawej sala tronowa z Grand Crusader Dathrohan, zmienia się w walce w Balnazzar. Koniec strony Scarlet.",
  "Strona Barona od głównej bramy: na rozwidleniu w prawo, Market Row, Festival Lane i wielka brama na Elders' Square. Stoi tam Magistrate Barthilas, daje Key to the City.",
  "Od Service Entrance Barthilas ucieka i czeka dopiero przy Slaughter House. Na północ od Elders' Square otwieramy bramę Gauntlet, rusza czas 45 minut do zadania na Barona.",
  "Za bramą są trzy zigguraty, przed każdym boss: Nerub'enkan, Baroness Anastari i Maleki the Pallid. Po każdym wchodzimy do środka i zabijamy wszystkich Thuzadin Acolyte.",
  "Po trzecim zigguracie otwiera się brama placu przed Slaughter House. Wchodzimy wszyscy, bo się zamyka. Bijemy abominacje, wychodzi Ramstein the Gorger, potem szkielety i Black Guards.",
  "Otwierają się drzwi do Slaughter House na końcu placu. W środku ostatni boss, Baron Rivendare.",
}, {
  "Two sides: Scarlet from the main gate, Baron from the Service Entrance (Key to the City or a rogue). From the main gate we enter King's Square, at the first fork go left.",
  "Follow the street past the tobacco shop. The Unforgiven may appear with ghosts in an archway passage (optional). Past the double gate, a rat trap, go left again to Crusaders' Square.",
  "Clear all of Crusaders' Square in front of the Scarlet Bastion, then Timmy the Cruel runs out. Enter the Bastion with the Scarlet Key or a rogue.",
  "Follow the corridors of the Bastion. From the third one a locked gate leads down to the armory with cannons, The Hoard, with Cannon Master Willey. Return to the corridor.",
  "At the end of the last corridor the library is on the left, Archivist Galford. On the right is the throne room with Grand Crusader Dathrohan, he turns into Balnazzar. End of the Scarlet side.",
  "Baron side from the main gate: right at the fork, Market Row, Festival Lane and the big gate to Elders' Square. Magistrate Barthilas stands there and drops the Key to the City.",
  "From the Service Entrance Barthilas runs off and waits by the Slaughter House. North of Elders' Square open the Gauntlet gate, this starts the 45 minute timer of the Baron quest.",
  "Behind the gate are three ziggurats, each with a boss in front: Nerub'enkan, Baroness Anastari and Maleki the Pallid. After each one go inside and kill all Thuzadin Acolytes.",
  "After the third ziggurat the gate to the yard of the Slaughter House opens. Everyone gets in, it closes. Kill the abominations, then Ramstein the Gorger, then skeletons and Black Guards.",
  "The door of the Slaughter House at the end of the yard opens. The last boss, Baron Rivendare, is inside.",
})

---------------------------------------------------------------------------
-- Classic raids
---------------------------------------------------------------------------
R("MC", {
  "Od wejścia idziemy przez jaskinię mostami nad lawą, trzymając się lewej strony. Tunel po prawej na razie mijamy, wrócimy do niego.",
  "Za ostatnimi mostami wchodzimy do bocznej jaskini i bijemy Lucifrona. Dalej tunelem do samego końca, tam stoi Magmadar. To ślepy zaułek.",
  "Wracamy przez mosty do tunelu, który minęliśmy na początku, i schodzimy nim w dół do dużej jaskini. Tam jest Gehennas.",
  "Z jaskini Gehennasa rampą w dół na południe do sali, w której stoi Garr.",
  "Z sali Garra korytarzem na wschód do następnej groty. Chodzi po niej Baron Geddon, a w głębi stoi Shazzrah. Obu ściągamy do sali Garra.",
  "Przejściem za Shazzrahem do wielkiej jaskini. Najpierw w głębi Sulfuron Harbinger, potem ścieżką w lewo Golemagg the Incinerator.",
  "Runy przy siedmiu bossach (wszyscy bez Lucifrona) gasimy Aqual Quintessence. Wtedy w wielkiej jaskini, ścieżką pod górę, pojawia się Majordomo Executus.",
  "Po Majordomo wracamy do jaskini Gehennasa i bocznym przejściem na wschód schodzimy do jeziora lawy w środku. Gadamy z Majordomo i wychodzi Ragnaros.",
}, {
  "From the entrance cross the cave over the lava bridges, keeping to the left side. Pass the tunnel on the right for now, we come back to it.",
  "Behind the last bridges enter the side cave and kill Lucifron. Follow the tunnel to its very end for Magmadar. It is a dead end.",
  "Go back over the bridges to the tunnel we passed at the start and take it down into a big cave. Gehennas is there.",
  "From the cave of Gehennas take the ramp down to the south, into the room where Garr stands.",
  "From Garr's room take the passage east to the next cave. Baron Geddon patrols it, Shazzrah stands at the back. Pull both to Garr's room.",
  "Take the passage behind Shazzrah into the huge cave. First Sulfuron Harbinger at the far end, then the path on the left to Golemagg the Incinerator.",
  "Douse the runes of seven bosses (all but Lucifron) with Aqual Quintessence. Majordomo Executus then appears in the huge cave, up the winding path.",
  "After Majordomo return to the cave of Gehennas and take the side passage east down to the lava lake in the middle. Talk to Majordomo to call Ragnaros.",
})
R("BWL", {
  "Wchodzimy prosto do sali z jajami: Razorgore the Untamed. Przejmujemy go kulą na podwyższeniu i niszczymy wszystkie jaja, dopiero potem go bijemy.",
  "Po Razorgore otwiera się krata do następnej sali, tam czeka Vaelastrasz the Corrupt.",
  "Za Vaelastraszem krata prowadzi do dwóch sal z urządzeniami spowalniającymi. Łotrzyki je rozbrajają, idziemy razem w górę, na końcu Broodlord Lashlayer.",
  "Po Broodlordzie otwiera się krata, za nią stoi Firemaw. Dalej w górę do sal, gdzie są Ebonroc i Flamegor.",
  "Za smokami szukamy dźwigni na ścianie. Otwiera ona kratę, za którą siedzi Chromaggus.",
  "Po Chromaggusie otwiera się krata za nim. Idziemy na wielki balkon na szczycie, gadamy z Lordem Victorem Nefariusem i zaczyna się Nefarian.",
}, {
  "We walk straight into the egg room: Razorgore the Untamed. Control him with the orb on the platform, destroy all eggs, only then kill him.",
  "After Razorgore the gate to the next room opens, Vaelastrasz the Corrupt waits there.",
  "Behind Vaelastrasz a gate leads to two rooms with suppression devices. Rogues disarm them, we move up together, Broodlord Lashlayer is at the end.",
  "After Broodlord a gate opens and Firemaw stands behind it. Then go up to the halls of Ebonroc and Flamegor.",
  "Past the drakes look for a lever on the wall. It opens the gate that holds Chromaggus.",
  "After Chromaggus the gate behind him opens. Walk to the big balcony at the top, talk to Lord Victor Nefarius and Nefarian starts.",
})
R("ZG", {
  "Od wejścia prosto na wschód i przez pierwszy most. Za mostem w prawo i pod górę, na szczycie jest High Priestess Jeklik (nietoperz).",
  "Schodzimy tą samą drogą i dalej na wschód przez wodę. Po prawej, tuż za przejściem, plac z wężami: High Priest Venoxis.",
  "Od Venoxisa w prawo i na wschód do dużego skrzyżowania. Tu drogą na południowy zachód, pod górę do pająków: High Priestess Mar'li.",
  "Opcjonalnie z tego skrzyżowania drogą na południe i w górę: Bloodlord Mandokir na wschodnim wzgórzu. Wracamy na skrzyżowanie.",
  "Ze skrzyżowania na północ wzdłuż jeziora. Mijamy po prawej ruiny, to Edge of Madness (opcjonalne, wymaga alchemika do przywołania).",
  "Dalej na północ, po prawej świątynia tygrysa: High Priest Thekal. Naprzeciwko, w wodzie, można wyłowić opcjonalnego bossa: Gahz'ranka.",
  "Droga skręca na zachód wzdłuż północnego brzegu. Po prawej duża świątynia z gongiem, klikamy gong i wychodzi High Priestess Arlokk.",
  "Opcjonalnie tą samą drogą dalej na zachód, do samego końca: Jin'do the Hexxer. Potem wracamy.",
  "Na zachód od świątyni Arlokk schodzimy na południe, na wyspę w środku jeziora. Obchodzimy piramidę i schodami na szczyt: Hakkar.",
}, {
  "From the entrance go straight east over the first bridge. Behind it turn right and uphill, High Priestess Jeklik (bat) is at the top.",
  "Go back down and continue east across the water. On the right, just past the crossing, is the snake court: High Priest Venoxis.",
  "From Venoxis go right and east to a big crossroads. There take the road southwest and uphill to the spiders: High Priestess Mar'li.",
  "Optional from the same crossroads: the road south and up, Bloodlord Mandokir on the eastern hill. Return to the crossroads.",
  "From the crossroads go north along the lake. The ruins we pass on the right are Edge of Madness (optional, an alchemist has to summon the boss).",
  "Further north the tiger temple is on the right: High Priest Thekal. Opposite, in the water, Gahz'ranka can be fished up (optional).",
  "The road turns west along the northern shore. The big temple with a gong is on the right, click the gong and High Priestess Arlokk appears.",
  "Optional: follow the same road further west to its very end for Jin'do the Hexxer. Then come back.",
  "West of Arlokk's temple go south to the island in the middle of the lake. Walk around the pyramid and take the stairs to the top: Hakkar.",
})
R("AQ20", {
  "Od wejścia jedna droga na południe przez dziedziniec. Na jego końcu Kurinnaxx.",
  "Dalej tą samą drogą na następny plac. Przychodzą fale owadów, a z ostatnią General Rajaxx.",
  "Z placu Rajaxxa w prawo, na zachód, lewym brzegiem zbiornika z wodą. Na końcu skręcamy w lewo w schody w górę: Ossirian the Unscarred.",
  "Opcjonalny Moam stoi na zachodnim końcu tego samego zbiornika, po drugiej stronie wody.",
  "Opcjonalnie z placu Rajaxxa w lewo, na wschód: Buru the Gorger w wylęgarni, a za nim na południe Ayamiss the Hunter.",
  "Od Ayamiss schody na zachód też prowadzą do Ossiriana, więc przy czyszczeniu całości nie trzeba wracać.",
}, {
  "From the entrance there is one way south across the courtyard. Kurinnaxx is at its end.",
  "Follow the same road to the next square. Waves of bugs come at us and General Rajaxx comes with the last one.",
  "From Rajaxx's square go right, west, along the left bank of the reservoir. At its end turn left up the stairs: Ossirian the Unscarred.",
  "The optional Moam stands at the western end of the same reservoir, on the other side of the water.",
  "Optional from Rajaxx's square to the left, east: Buru the Gorger in the hatchery, and south of him Ayamiss the Hunter.",
  "From Ayamiss the stairs to the west also lead to Ossirian, so on a full clear there is no need to walk back.",
})
R("AQ40", {
  "Od wejścia prosto do pierwszej dużej sali, na podwyższeniu stoi The Prophet Skeram. Po nim otwierają się drzwi i schodzimy długo w dół.",
  "Na dole, zaraz obok zejścia, w bocznej sali na zachód jest opcjonalne Bug Trio.",
  "Idziemy tunelem na północ i dalej na wschód do pierwszej sali na trasie: Battleguard Sartura.",
  "Z sali Sartury wyjściem na północ, długim tunelem, który zakręca w prawo i schodzi w dół: Fankriss the Unyielding.",
  "Od Fankrissa krętym tunelem na wschód jest opcjonalny Viscidus (ślepy zaułek). Główna droga to wyjście na południe.",
  "Tunelem na południe i na zachód do sali, w której jest Princess Huhuran. Jej śmierć otwiera drzwi do bliźniaków.",
  "Od Huhuran tunelem na południowy wschód do wielkiej trójkątnej sali: Twin Emperors. Po walce otwiera się wyjście po drugiej stronie.",
  "Za bliźniakami tunelem na zachód do rozwidlenia. W lewo jest opcjonalny Ouro, w prawo, na północ i w górę, jest C'Thun.",
}, {
  "From the entrance go straight to the first big hall, The Prophet Skeram stands on the platform. His death opens the door and we go a long way down.",
  "At the bottom, right next to the way down, the side room to the west holds the optional Bug Trio.",
  "Follow the tunnel north and then east to the first room on the way: Battleguard Sartura.",
  "Leave Sartura's room by the northern exit, a long tunnel that bends right and goes down: Fankriss the Unyielding.",
  "A winding tunnel east of Fankriss leads to the optional Viscidus (dead end). The main way is the southern exit.",
  "Take the tunnel south and then west to the room of Princess Huhuran. Her death opens the door to the twins.",
  "From Huhuran take the tunnel southeast to the huge triangular hall: Twin Emperors. After the fight the exit on the other side opens.",
  "Behind the twins take the tunnel west to a fork. Left is the optional Ouro, right, north and up, is the way to C'Thun.",
})

---------------------------------------------------------------------------
-- The Burning Crusade dungeons
---------------------------------------------------------------------------
R("RAMPS", {
  "Od wejścia przez mostek (2 orków na straży) i dalej jedyną drogą przez obóz orków wzdłuż murów, mijając namioty, ogniska i kowadło.",
  "Droga zawija i na jej końcu, przed klatką schodową, stoi Watchkeeper Gargolmar z 2 healerami. Bijemy go.",
  "Za Gargolmarem wchodzimy schodami na górny poziom murów i idziemy dalej przez grupy orków z psami.",
  "Na górze odnoga w prawo: na końcu platformy Omor the Unscarred, opcjonalny. Uwaga na krawędź, spadek wyrzuca z instancji.",
  "Wracamy z odnogi i idziemy drugą drogą (od schodów w lewo) do rampy z 2 strażnikami. Ich śmierć ściąga ostatnich: Vazruden & Nazan.",
}, {
  "From the entrance over the small bridge (2 orc guards), then the only way along the walls through the orc camp, past tents, fires and an anvil.",
  "The path curls round, and at its end, in front of the staircase, stands Watchkeeper Gargolmar with 2 healers. Kill him.",
  "Behind Gargolmar take the stairs to the upper level of the walls and go on through the packs of orcs and dogs.",
  "Up there a branch goes right: Omor the Unscarred at the end of the platform, optional. Mind the edge, a fall puts you out of the instance.",
  "Leave the branch and take the other way (left, coming from the stairs) to a ramp with 2 guards. Killing them brings the last ones: Vazruden & Nazan.",
})
R("BF", {
  "Od wejścia skręcamy w lewo i wchodzimy długimi schodami na górę. Na schodach stoją mobki w stealthu.",
  "U góry dalej korytarzem, potem w lewo do laboratorium z celami po bokach. Tam The Maker, po jego śmierci otwierają się drzwi za nim.",
  "Za drzwiami korytarz zawija dwa razy w prawo i prowadzi do dużej sali z 4 celami. Czyścimy salę.",
  "Dźwignia jest na drugim końcu sali, przy zamkniętych drzwiach. Po jej pociągnięciu cele otwierają się po kolei, na końcu wychodzi Broggok.",
  "Po Broggoku otwierają się drzwi obok dźwigni. Idziemy nimi, skręcamy w prawo i schodzimy w dół do okrągłej komnaty.",
  "W komnacie bijemy 5 warlocków stojących w kręgu, wtedy rusza Keli'dan the Breaker, ostatni boss. Po nim otwiera się wyjście.",
}, {
  "From the entrance turn left and climb the long stairs. Stealthed mobs stand on the stairs.",
  "At the top follow the corridor, then left into the laboratory with cells on the sides. The Maker is there, his death opens the door behind him.",
  "Past the door the corridor turns right twice and leads to a big hall with 4 cells. Clear the hall.",
  "The lever is at the far end of the hall, by the closed door. Pull it and the cells open one after another, Broggok comes out last.",
  "After Broggok the door next to the lever opens. Go through it, turn right and head down to the round chamber.",
  "In the chamber kill the 5 warlocks standing in a circle, then Keli'dan the Breaker, the last boss, starts. The exit opens after him.",
})
R("SP", {
  "Od wejścia obchodzimy sadzawkę z krabami bokiem, przy klatkach, i wchodzimy w tunel z patrolem nag.",
  "Za tunelem duża jaskinia z niewolnikami. Idziemy brzegiem wody do następnego tunelu, którego pilnuje 2 Coilfang Defenderów.",
  "Przechodzimy tunelem i pod mostem, potem rampą w górę na platformę. Tam stoi Mennu the Betrayer.",
  "Od Mennu dalej rampą w górę na most. Z boku mostu zeskakujemy na większy most poniżej (trochę boli) i idziemy nim do kraba.",
  "Ten krab to Rokmar the Crackler, można go pominąć. Dalej drogą nad wodą i pod górę przez kolejne grupy nag.",
  "Na końcu drogi tunel do ostatniej jaskini. Idziemy prawą ścianą, bez wchodzenia do wody, na sam koniec. W sadzawce stoi Quagmirran.",
}, {
  "From the entrance go round the pool with the crabs on the side with the cages, and enter the tunnel with the naga patrol.",
  "Past the tunnel is a big cave with slaves. Follow the water's edge to the next tunnel, guarded by 2 Coilfang Defenders.",
  "Go through the tunnel and under the bridge, then up the ramp to the platform. Mennu the Betrayer stands there.",
  "From Mennu go on up the ramp to the bridge. Drop off its side to the larger bridge below (some fall damage) and follow it to the crab.",
  "That crab is Rokmar the Crackler, he can be skipped. Go on along the water and uphill through more naga packs.",
  "At the end a tunnel leads to the last cave. Follow the right wall, stay out of the water, to the very back. Quagmirran is in the pool.",
})
R("UB", {
  "Od wejścia idziemy jaskinią wzdłuż wody, ale nie wchodzimy do niej, bo ryby gryzą. Potem rampą w górę między 2 bog giantami.",
  "Na górze wśród grzybów stoi Hungarfen, pierwszy boss.",
  "Obok Hungarfena jest most. Przechodzimy nim i kolejnym mostem pod górę, do budowli nag z 2 strażnikami w wejściu.",
  "W środku jest wielki zbiornik z wodą i okrągła platforma. Na niej bijemy Ghaz'ana. Nie dajemy się zrzucić, w wodzie są ryby.",
  "Tą samą drogą dalej nie przejdziemy. Po śmierci Ghaz'ana wskakujemy do wody i płyniemy do szczeliny w ścianie zbiornika, naprzeciwko platformy.",
  "Tunel wychodzi w długą jaskinię. Idziemy nią do końca, tam stoi Swamplord Musel'ek z niedźwiedziem.",
  "Za Musel'ekiem skręcamy w lewo, 2 grupy dalej jest jaskinia, w której stoi The Black Stalker, ostatni boss. W głębi jaskini jest wyjście.",
}, {
  "From the entrance follow the cave along the water, but stay out of it, the fish bite. Then up the ramp between 2 bog giants.",
  "At the top, among the mushrooms, stands Hungarfen, the first boss.",
  "Next to Hungarfen is a bridge. Cross it and the next bridge going up, to the naga building with 2 guards at the entrance.",
  "Inside is a huge water tank with a round platform. Kill Ghaz'an on it. Do not get knocked off, there are fish in the water.",
  "There is no other way on. With Ghaz'an dead, jump into the water and swim to the gap in the tank wall, across from the platform.",
  "The tunnel comes out in a long cave. Follow it to the end, Swamplord Musel'ek stands there with his bear.",
  "Past Musel'ek turn left, 2 packs further is the cave of The Black Stalker, the last boss. The exit is at the back of that cave.",
})
R("MT", {
  "Od wejścia idziemy prosto, potem korytarz skręca w lewo do dużej krypty z filarami. Chodzi tam Pandemonius, najpierw czyścimy salę.",
  "Wychodzimy po drugiej stronie sali i na końcu skręcamy w prawo, w długi łukowaty korytarz pełen grup Ethereal.",
  "Na końcu łuku, w jaskini, stoi kamienny olbrzym Tavarok.",
  "Od Tavaroka w prawo, długą salą z grupami Ethereal, na jej końcu znów w prawo i pod górę na wyższy poziom.",
  "To ostatnia sala. Czyścimy ją całą, bo Nexus-Prince Shaffar na jej końcu woła wszystkie grupy.",
  "Yor jest opcjonalny, tylko heroic: siedzi w fioletowej kuli przy prawej ścianie sali Shaffara, otwiera ją osoba z kluczem z questa.",
}, {
  "From the entrance go straight, then the corridor turns left into a big crypt. Pandemonius walks there, clear the room first.",
  "Leave on the far side of the room and at the end turn right into the long curved corridor full of Ethereal packs.",
  "At the end of the curve, in a cave, stands the stone giant Tavarok.",
  "From Tavarok go right through the long hall with Ethereal packs, at its end right again and up to the higher level.",
  "This is the last hall. Clear all of it, because Nexus-Prince Shaffar at its end calls every pack.",
  "Yor is optional, heroic only: he sits in the purple sphere by the right wall of Shaffar's hall, a player with the quest key opens it.",
})
R("AC", {
  "Od wejścia prosto korytarzem przez krypty Auchenai do ostatniej sali, tam skręcamy w prawo i wchodzimy wyżej.",
  "Dalej znów w prawo, przez kolejne sale, aż do długiego mostu nad przepaścią.",
  "Na moście pojawiają się duchy, które wybuchają i zrzucają w dół, trzymamy się środka. Za mostem stoi Shirrak the Dead Watcher.",
  "Za Shirrakiem prosto, potem w lewo przez salę pełną szkieletów.",
  "Za szkieletami jeszcze raz w lewo do wielkiej jaskini. Idziemy środkiem obok trumny, na końcu czeka Exarch Maladaar.",
}, {
  "From the entrance straight down the corridor through the Auchenai crypts to the last room, turn right there and go up.",
  "Then right again, through more rooms, until the long bridge over the chasm.",
  "Ghosts appear on the bridge, they explode and throw you off, keep to the middle. Behind the bridge stands Shirrak the Dead Watcher.",
  "Past Shirrak go straight, then left through the room full of skeletons.",
  "After the skeletons left once more into the big cavern. Go down the middle past the coffin, Exarch Maladaar waits at the end.",
})
R("OHB", {
  "Przy wejściu bierzemy bomby od NPC Erozion i gadamy ze smokiem obok, zawiezie nas pod Durnholde Keep.",
  "Pod twierdzą nie idziemy od razu do środka. Trzymamy się prawej i schodzimy w dół do obozu z barakami, pod mostem.",
  "W 5 barakach podpalamy beczki. Po piątym przy schodach prowadzących z obozu do góry pojawia się Lieutenant Drake.",
  "Po Drake'u tymi schodami w górę do twierdzy. W wejściu skręcamy w prawo, a przy schodach idziemy w DÓŁ do lochu, tam siedzi Thrall.",
  "Rozmawiamy z Thrallem i idziemy za nim: zbrojownia, potem wyjście z twierdzy. Po drodze 4 grupy strażników, Thrall musi przeżyć.",
  "Za główną bramą podjeżdża konno Captain Skarloc. Po nim gadamy z Thrallem i jedziemy za nim drogą do Tarren Mill.",
  "W Tarren Mill znów gadamy z Thrallem i idziemy za nim: stodoła, kościół, potem karczma i schodami na piętro. Wszędzie grupa strażników.",
  "Na piętrze gadamy z Tarethą i wychodzimy przed karczmę. Po 3 falach smoków ląduje Epoch Hunter. Dobić go musi Thrall.",
}, {
  "At the entrance take the bombs from the NPC Erozion and talk to the drake next to him, it flies us to Durnholde Keep.",
  "Do not go straight into the keep. Stay to the right and head down to the camp with the lodges, below the bridge.",
  "Set fire to the barrels in the 5 lodges. After the fifth, Lieutenant Drake appears by the stairs leading up from the camp.",
  "After Drake go up those stairs to the keep. Turn right inside the entrance, and at the stairs go DOWN to the dungeon, Thrall is there.",
  "Talk to Thrall and follow him: the armory, then out of the keep. 4 groups of guards come on the way, Thrall must survive.",
  "Outside the main gate Captain Skarloc rides up. After him talk to Thrall and ride behind him along the road to Tarren Mill.",
  "In Tarren Mill talk to Thrall again and follow him: barn, church, then the inn and up its stairs. Guards attack in each of them.",
  "Upstairs talk to Taretha and go out in front of the inn. After 3 dragonkin waves Epoch Hunter lands. Thrall must land the killing blow.",
})
R("SETH", {
  "Od wejścia prosto, potem w lewo do pierwszej dużej sali. Zamknięte drzwi naprzeciwko to skrót powrotny, na razie skręcamy w lewo.",
  "Korytarzem do następnej sali, stamtąd w prawo i zaraz w lewo do komnaty z klatką. Tam Darkweaver Syth.",
  "Za Sythem idziemy dalej prosto, przez następną salę, i na jej końcu schodami na piętro.",
  "Na piętrze prosto, potem korytarz skręca w prawo i prowadzi do długiej sali z posągami ptaków.",
  "W tej sali druid z questem może na heroicu przywołać Anzu. Jest opcjonalny, bez druida tylko czyścimy salę.",
  "Prosto za tą salą jest komnata z filarami, tam Talon King Ikiss. Po nim otwierają się drzwi za nim, krótka droga do wyjścia.",
}, {
  "From the entrance straight, then left into the first big room. The closed door opposite is the shortcut back, for now turn left.",
  "Down the corridor to the next room, then right and at once left into the chamber with a cage. Darkweaver Syth is there.",
  "Past Syth go straight on through the next room and take the stairs up at its end.",
  "Upstairs go straight, then the corridor turns right and leads to the long hall with bird statues.",
  "In this hall a druid with the quest can summon Anzu on heroic. He is optional, without a druid just clear the hall.",
  "Straight past this hall is the chamber with pillars and Talon King Ikiss. His death opens the door behind him, a short way to the exit.",
})
R("BM", {
  "Przy wejściu gadamy z NPC Sa'at i bierzemy Chrono-Beacon. Potem drogą przez bagno do Medivha przy Dark Portalu.",
  "Podejście do Medivha uruchamia event: 18 portali po kolei, w różnych miejscach dookoła niego. Dalej już nie ma trasy.",
  "Biegniemy do każdego nowego portalu i bijemy jego strażnika, wtedy portal się zamyka. 1 osoba zostaje przy Medivhu i zbiera moby.",
  "Z portalu 6 wychodzi Chrono Lord Deja, z portalu 12 Temporus, z ostatniego, 18, Aeonus.",
  "Osłona Medivha nie może spaść do 0%. Po bossach 6 i 12 od razu wracamy bronić Medivha, potem do następnego portalu.",
}, {
  "At the entrance talk to the NPC Sa'at and take a Chrono-Beacon. Then follow the road through the swamp to Medivh by the Dark Portal.",
  "Getting close to Medivh starts the event: 18 portals one after another, at different spots around him. There is no further route.",
  "Run to each new portal and kill its guardian, that closes the portal. 1 player stays by Medivh and picks up the mobs.",
  "Portal 6 brings Chrono Lord Deja, portal 12 Temporus, and the last one, 18, Aeonus.",
  "Medivh's shield must not drop to 0%. After bosses 6 and 12 go back at once to defend Medivh, then on to the next portal.",
})
R("MECH", {
  "Od wejścia prosto do pierwszej sali i lewą stroną pod górę na podwyższenie. Tam Gatewatcher Gyro-Kill.",
  "Schodzimy z podwyższenia dalej lewą stroną do dużej sali ze szklaną podłogą. Na środku chodzi Mechano-Lord Capacitus, opcjonalny.",
  "Po prawej stronie tej sali stoi Gatewatcher Iron-Hand. Bez obu Gatewatcherów nie otworzy się droga do windy.",
  "Wracamy na lewą stronę, przez otwarte drzwi, obok Cache of the Legion, i windą na górę.",
  "Na górze jest sala, w której stoi Nethermancer Sepethrea, opcjonalna. Wyjście z jej sali prowadzi na most.",
  "Na moście co kawałek przychodzą fale mobów, idziemy powoli i bijemy każdą. Na końcu skręt w prawo i Pathaleon the Calculator.",
}, {
  "From the entrance straight into the first room and up the left side to the raised level. Gatewatcher Gyro-Kill is there.",
  "Go down on the left side to the big hall with a glass floor. Mechano-Lord Capacitus walks in the middle, optional.",
  "On the right side of this hall stands Gatewatcher Iron-Hand. Without both Gatewatchers the way to the elevator stays shut.",
  "Back to the left side, through the opened doors, past the Cache of the Legion, and take the elevator up.",
  "Upstairs is the room of Nethermancer Sepethrea, she is optional. The way out of her room leads to the bridge.",
  "Waves of mobs come along the bridge, move slowly and kill each one. At the end it turns right to Pathaleon the Calculator.",
})
R("BOT", {
  "Od wejścia prosto długą salą do skrzyżowania. Skręcamy w prawo na most, po którym chodzi Commander Sarannis.",
  "Za mostem w lewo, do sal ze stołami i roślinami. Trzymamy się lewej ściany, żeby ominąć część grup. Na końcu High Botanist Freywinn.",
  "Od Freywinna dalej do końca, potem w lewo do sali z czerwono świecącymi demonami. Bijemy je, gdy przestają świecić.",
  "W tej sali po prawej rampa w dół, na końcu na podwyższeniu Thorngrin the Tender, opcjonalny. Uwaga na satyry w stealthu.",
  "Z dołu, sprzed Thorngrina, idziemy w lewo (licząc w stronę bossa) do następnej sali, a z niej znów w lewo do wielkiej sali roślin.",
  "Po prawej na końcu tej sali stoi Laj, wielka roślina, opcjonalna.",
  "Naprzeciwko Laja schodzimy w dół, bijemy drzewka po obu stronach i przez mostek wchodzimy do ostatniej sali. Tam Warp Splinter.",
}, {
  "From the entrance straight through the long hall to the crossing. Turn right onto the bridge where Commander Sarannis walks.",
  "Past the bridge go left into the rooms with tables and plants. Keep to the left wall to skip some packs. High Botanist Freywinn is at the end.",
  "From Freywinn go on to the end, then left into the room with demons glowing red. Fight them when they stop glowing.",
  "In this room a ramp goes down on the right, to Thorngrin the Tender on a stage at the end, optional. Watch for stealthed satyrs.",
  "At the bottom, facing Thorngrin, go left to the next room, and from there left again to the big plant hall.",
  "On the right at the end of this hall stands Laj, a giant plant, optional.",
  "Opposite Laj go down, kill the tree packs on both sides and cross the small bridge into the last room. Warp Splinter is there.",
})
R("SV", {
  "Od wejścia schodzimy w prawo do dużej jaskini z basenami. Po jej prawej stronie mijamy dużą rampę w górę, wrócimy do niej później.",
  "Idziemy tą jaskinią do samego końca i tam rampą w górę na platformę. Stoi na niej Hydromancer Thespia z 2 żywiołakami.",
  "Po Thespii klikamy panel (wygląda jak organy) za miejscem, gdzie stała. To pierwszy z dwóch.",
  "Wracamy tą samą drogą do dużej rampy, teraz jest po lewej, i wchodzimy nią do głównej sali. Wielkie zamknięte drzwi to ostatni boss.",
  "Z głównej sali idziemy w prawo, pomostem i długim krętym tunelem aż do końca, do sali z gnomami. Tam Mekgineer Steamrigger.",
  "Za Steamriggerem klikamy drugi panel. Bez obu paneli drzwi się nie otworzą.",
  "Wracamy tunelem do głównej sali i skręcamy w prawo do otwartych już drzwi. W środku Warlord Kalithresh, od razu niszczymy jego zbiorniki.",
}, {
  "From the entrance go down to the right into the big cave with pools. On its right side we pass a large ramp going up, we come back to it later.",
  "Follow this cave to its very end and go up the ramp to the platform. Hydromancer Thespia stands there with 2 elementals.",
  "After Thespia click the panel (it looks like an organ) behind the spot where she stood. It is the first of two.",
  "Go back the same way to the large ramp, now on the left, and up into the main hall. The huge closed door there is the last boss.",
  "From the main hall go right, along the catwalk and the long winding tunnel to its end, the room with gnomes. Mekgineer Steamrigger is there.",
  "Behind Steamrigger click the second panel. Without both panels the door stays shut.",
  "Back through the tunnel to the main hall and turn right to the door, now open. Inside is Warlord Kalithresh, destroy his tanks at once.",
})
R("SLABS", {
  "Od wejścia prosto przez pierwszą salę, na jej drugim końcu wyżej do następnej, z filarami. Tam uwięziony jest Ambassador Hellmaw.",
  "Żeby uwolnić Hellmawa, bijemy wszystkie grupy Cabal Ritualistów, które go trzymają. Potem on sam rusza i go zabijamy.",
  "Za salą Hellmawa dalej prosto do jadalni pełnej grup. Czyścimy ją całą, na końcu stoi ogr Blackheart the Inciter.",
  "Śmierć Blackhearta otwiera drzwi za nim. Wchodzimy, skręcamy w lewo i idziemy korytarzem do końca.",
  "Na końcu znów w lewo do dużej sali ze szkieletami i kultystami. Na jej drugim końcu, na podwyższeniu, Grandmaster Vorpil.",
  "Po Vorpilu otwierają się drzwi do Screaming Hall: idziemy za jego podwyższenie i w prawo.",
  "Prosto długim korytarzem przez wszystkie grupy aż do okrągłej sali na końcu. Tam stoi Murmur, ostatni boss.",
}, {
  "From the entrance straight through the first room, at its far end up into the next one with pillars. Ambassador Hellmaw is imprisoned there.",
  "To free Hellmaw, kill all the Cabal Ritualist groups holding him. Then he starts moving by himself and we kill him.",
  "Past Hellmaw's room go straight on into the refectory full of packs. Clear all of it, the ogre Blackheart the Inciter is at the end.",
  "Blackheart's death opens the door behind him. Go through, turn left and follow the corridor to its end.",
  "At the end left again into the big hall with skeletons and cultists. At its far end, on a platform, is Grandmaster Vorpil.",
  "After Vorpil the door to the Screaming Hall opens: go behind his platform and to the right.",
  "Straight down the long corridor through all the packs to the round room at the end. Murmur, the last boss, is there.",
})
R("SHH", {
  "Od wejścia w długą salę i prosto przez wszystkie grupy orków aż do jej końca, tam skręcamy w prawo do zamkniętych drzwi.",
  "Drzwi otwiera rogue lub ładunek inżyniera. Bez nich zeskakujemy do kanału przed drzwiami i idziemy nim do końca, wychodzi z boku za drzwiami.",
  "Za drzwiami jest sala, w której stoi Grand Warlock Nethekurse. Po jego śmierci otwierają się drzwi po obu stronach sali.",
  "Drzwiami po drugiej stronie prosto w długi korytarz. Z końca strzelają łucznicy, ogień na podłodze omijamy i biegniemy razem do przodu.",
  "Na końcu korytarza na heroicu czeka Blood Guard Porung, na normalu go nie ma. Skręcamy tam w prawo do sali treningowej.",
  "Przez salę treningową prosto do końca, potem w prawo do areny, na której stoi dwugłowy ogr Warbringer O'mrogg.",
  "Od O'mrogga w lewo, potem w prawo długim korytarzem. Czają się tam assassini w stealthu, tank idzie pierwszy.",
  "Na końcu korytarza schodami do sali, w której czeka Warchief Kargath Bladefist. W walce nie schodzimy ze schodów, tam stoją dodatkowe moby.",
}, {
  "From the entrance into the long hall and straight through all the orc packs to its end, there turn right to the locked door.",
  "A rogue or an engineer's charge opens it. Without them drop into the sewer before the door and follow it to its end, it comes out past the door.",
  "Past the door is the room of Grand Warlock Nethekurse. His death opens the doors on both sides of the room.",
  "Take the far door straight into the long corridor. Archers shoot from its end, avoid the fire on the floor and run forward together.",
  "At the end of the corridor Blood Guard Porung waits on heroic, on normal he is not there. Turn right there into the sparring hall.",
  "Straight through the sparring hall to its end, then right to the ring where the two-headed ogre Warbringer O'mrogg stands.",
  "From O'mrogg go left, then right down the long corridor. Stealthed assassins lurk there, the tank goes first.",
  "At its end take the stairs into the room of Warchief Kargath Bladefist. In the fight stay off the stairs, extra mobs stand there.",
})
R("ARC", {
  "Od wejścia prosto przez salę strażników do końca, potem w prawo do bloku więziennego.",
  "Idziemy przez blok i na końcu w lewo do dużej sali. Tam Zereketh the Unbound.",
  "Za Zerekethem przezroczystą rampą na piętro. Leżące roboty Arcatraz Sentinel przy przejściach wstają, gdy podejdziemy.",
  "Na piętrze prosto przez wszystkie grupy, na końcu w lewo do sali z dwoma bossami naraz.",
  "Po lewej stoi Dalliah the Doomsayer, po prawej Wrath-Scryer Soccothrates. Bijemy najpierw Dalliah. Oboje muszą zginąć.",
  "Ich śmierć wyłącza 2 pola siłowe w bocznym przejściu tej sali, po stronie Dalliah. Idziemy nim na trzecie piętro.",
  "Na trzecim piętrze prosto przez grupy, potem w prawo do okrągłej sali. W środku stoi Warden Mellichar.",
  "Mellichar otwiera cele po kolei. Z drugiej wychodzi Millhouse Manastorm i nam pomaga, z ostatniej Harbinger Skyriss, ostatni boss.",
}, {
  "From the entrance straight through the guard room to its end, then right into the prison block.",
  "Go through the block and at its end left into the big room. Zereketh the Unbound is there.",
  "Past Zereketh take the transparent ramp to the upper floor. The Arcatraz Sentinel robots lying by the passages get up when you come near.",
  "On the upper floor go straight through all the packs, at the end left into the room with two bosses at once.",
  "Dalliah the Doomsayer stands on the left, Wrath-Scryer Soccothrates on the right. Kill Dalliah first. Both must die.",
  "Their deaths switch off 2 force fields in the side passage of this room, on Dalliah's side. Take it up to the third floor.",
  "On the third floor straight through the packs, then right into the round room. Warden Mellichar stands in the middle.",
  "Mellichar opens the cells one by one. Millhouse Manastorm comes out of the second and helps us, Harbinger Skyriss, the last boss, out of the last.",
})
R("MGT", {
  "Od wejścia prosto przez most nad dziedzińcem do sali na wprost. Tam Selin Fireheart. Wchodzimy wszyscy, bo drzwi zamykają się na czas walki.",
  "Po Selinie otwierają się drzwi po prawej stronie sali. Idziemy nimi do długiej sali z arkanowymi wężami, bijemy je po jednej grupie.",
  "Na końcu tej sali jest Vexallus. Po nim otwierają się drzwi za nim, na taras z kulą Scrying Orb.",
  "Z tarasu w prawo i w dół, potem znów w prawo przez salę z grupami krwawych elfów do ogrodu.",
  "Prosto przez ogród na dziedziniec pod mostem z początku. Tam Priestess Delrissa z 4 pomocnikami.",
  "Drzwi za Delrissą otwierają się po walce. Ciasnym korytarzem przez ostatnie grupy i schodami do sali, w której czeka Kael'thas Sunstrider.",
}, {
  "From the entrance straight over the bridge above the courtyard to the room ahead, Selin Fireheart. Everybody goes in, the door shuts for the fight.",
  "After Selin the door on the right side of the room opens. Take it to the long hall with arcane wyrms, kill them one group at a time.",
  "Vexallus is at the end of this hall. After him the door behind him opens, to the terrace with the Scrying Orb.",
  "From the terrace go right and down, then right again through the hall with blood elf packs to the garden.",
  "Straight through the garden to the courtyard below the first bridge. Priestess Delrissa is there with 4 helpers.",
  "The door behind Delrissa opens after the fight. Down the cramped corridor through the last packs, stairs lead to Kael'thas Sunstrider.",
})

---------------------------------------------------------------------------
-- The Burning Crusade raids
---------------------------------------------------------------------------
R("KARA", {
  "Od wejścia głównego w prawo schodami w górę do domu. Opcjonalnie najpierw w lewo do stajni: Attumen the Huntsman.",
  "Na szczycie dużych schodów drzwi po lewej prowadzą do sali bankietowej: Moroes.",
  "Wracamy na schody, wyżej i na zachód przez salę z gośćmi. Drzwi po prawej to korytarz z sypialniami, na jego końcu opcjonalna Maiden of Virtue.",
  "Przez salę z gośćmi prosto na zachód do teatru. Bokiem widowni na scenę, gadamy z Barnesem i zaczyna się Opera Event.",
  "Po Operze wychodzimy drzwiami za kulisami, patrząc na scenę po lewej. Schodami na balkon nad widownią i dookoła, na drugą stronę.",
  "Dalej Broken Stair, zniszczone schody w górę. Z nich zejście na taras Master's Terrace: opcjonalny Nightbane, wymaga urny.",
  "Schodami do samej góry i długą salą, tam chodzi The Curator. Za nim w dół do biblioteki, potem po spirali w górę.",
  "Za biblioteką druga okrągła salka: w lewo za sekretnym regałem opcjonalny Terestian Illhoof. W prawo dalej, drzwi po lewej to Shade of Aran (opcjonalny).",
  "Mijamy drzwi Arana, dalej schodami w górę do rozwidlenia. Prosto za wielkimi drzwiami opcjonalny Netherspite, w prawo i w dół Chess Event.",
  "Po szachach otwierają się drzwi po drugiej stronie sali. Kręconymi schodami na sam szczyt: Prince Malchezaar.",
}, {
  "From the main entrance go right, up the stairs into the house. Optional first: left to the stables for Attumen the Huntsman.",
  "At the top of the grand staircase the door on the left leads to the banquet hall: Moroes.",
  "Back to the stairs, higher and west through the guest hall. The door on the right is the bedroom corridor, the optional Maiden of Virtue is at its end.",
  "Go straight west through the guest hall to the theatre. Along the side of the audience to the stage, talk to Barnes to start the Opera Event.",
  "After the Opera leave by the backstage door, on the left when facing the stage. Stairs up to the balcony over the audience and around to the other side.",
  "Next is the Broken Stair, ruined stairs going up. A way off them leads to the Master's Terrace: the optional Nightbane, needs the urn.",
  "Up the stairs to the top and into the long hall where The Curator patrols. Behind him go down to the library, then up the spiral.",
  "Second round room past the library: left, behind a secret bookcase, the optional Terestian Illhoof. Right and on, the left door is Shade of Aran (optional).",
  "Pass Aran's door and go up the stairs to a fork. Straight on behind the massive door is the optional Netherspite, right and down is the Chess Event.",
  "After the chess the door on the far side of the room opens. Take the winding stairs to the very top: Prince Malchezaar.",
})
R("GRUUL", {
  "Od wejścia jaskinią prosto, przez grupy ogrów, do pierwszej dużej sali: High King Maulgar z czterema pomocnikami.",
  "Po Maulgarze otwiera się brama po drugiej stronie sali. Idziemy korytarzem, czyścimy ogry, na końcu skręca on w prawo.",
  "Za drugą bramą jest sala, w której stoi Gruul the Dragonkiller. Wchodzimy wszyscy, bo brama zamyka się na czas walki.",
}, {
  "From the entrance go straight through the cave and the ogre packs to the first big room: High King Maulgar with four helpers.",
  "After Maulgar the gate on the other side of the room opens. Follow the corridor, clear the ogres, it turns right at the end.",
  "Behind the second gate is the room of Gruul the Dragonkiller. Everybody goes in, the gate closes during the fight.",
})
R("MAG", {
  "Od wejścia jest tylko jeden korytarz. Schodzimy nim w dół dookoła sali i bijemy grupy Hellfire Warderów.",
  "Na samym dole duże drzwi prowadzą do okrągłej sali. Pośrodku stoi uwięziony Magtheridon, wokół pięciu Hellfire Channelerów.",
  "Wchodzimy wszyscy, bo drzwi zamykają się na czas walki. Zaczynamy od Channelerów, a przed walką ustalamy, kto klika kostki.",
}, {
  "There is only one corridor from the entrance. Follow it down around the chamber and kill the Hellfire Warder packs.",
  "At the bottom a large door leads into the round chamber. The chained Magtheridon is in the middle with five Hellfire Channelers around him.",
  "Everybody goes in, the door closes during the fight. Start with the Channelers and decide before the pull who clicks the cubes.",
})
R("SSC", {
  "Od wejścia zjeżdżamy windą na dół do wielkiej jaskini z wodą. Chodzimy mostami i platformami, w wodzie atakują ryby.",
  "Z dołu windy w prawo, na południową stronę jaskini. Na dużej platformie z dwoma promieniami stoi Hydross the Unstable.",
  "Od Hydrossa mostem na okrągłe platformy w środku jaskini. Czyścimy je wszystkie i wyławiamy bossa wędką: The Lurker Below.",
  "Ze środka mostem na północną stronę, w tunel w lewej części ściany i pod górę: Leotheras the Blind.",
  "Za Leotherasem przejściem dalej na północ do następnej sali: Fathom-Lord Karathress.",
  "Z sali Karathressa wyjściem na wschód i korytarzem w dół na południe: Morogrim Tidewalker. Tunel za nim wraca do głównej jaskini.",
  "Przy każdym zabitym bossie klikamy konsolę. Gdy wszystkie są kliknięte, ta przy wschodnim końcu jaskini wysuwa most: Lady Vashj.",
}, {
  "From the entrance take the lift down into the huge water cave. Walk on the bridges and platforms, fish attack in the water.",
  "From the bottom of the lift go right, to the southern side of the cave. Hydross the Unstable stands on the big platform with two beams.",
  "From Hydross take the bridge to the round platforms in the middle of the cave. Clear them all and fish up the boss: The Lurker Below.",
  "From the middle take the bridge to the northern side, into the tunnel in the left part of the wall and up: Leotheras the Blind.",
  "Behind Leotheras follow the passage further north to the next room: Fathom-Lord Karathress.",
  "Leave Karathress's room east and take the corridor down to the south: Morogrim Tidewalker. The tunnel behind him returns to the main cave.",
  "Click the console near every dead boss. Once all are clicked, the one at the eastern end of the cave extends the bridge to Lady Vashj.",
})
R("TK", {
  "Od wejścia prosto jednym korytarzem do wielkiej okrągłej sali: Al'ar.",
  "Z sali Al'ara na wprost są dwa korytarze. Lewym, na rozwidleniu znowu w lewo, dochodzimy do sali, gdzie jest Void Reaver.",
  "Wracamy do sali Al'ara i idziemy prawym korytarzem, na rozwidleniu w prawo: High Astromancer Solarian.",
  "Po śmierci całej trójki otwierają się drzwi do ostatniej sali. Wracamy do rozwidlenia i idziemy drugą odnogą: Kael'thas Sunstrider.",
}, {
  "From the entrance go straight along the only corridor to the huge round hall: Al'ar.",
  "On the far side of Al'ar's hall there are two corridors. Take the left one and left again at the fork to reach Void Reaver.",
  "Return to Al'ar's hall and take the right corridor, then right at the fork: High Astromancer Solarian.",
  "Once all three are dead the door to the last hall opens. Go back to the fork and take the other branch: Kael'thas Sunstrider.",
})
R("HYJAL", {
  "Zaczynamy obok bazy Alliance. Gadamy z Jainą Proudmoore i bronimy bazy: 8 fal i Rage Winterchill, potem kolejne 8 fal i Anetheron.",
  "Dalej drogą pod górę do bazy Hordy. Można też wyjść z instancji i wejść drugim portalem w Caverns of Time.",
  "Gadamy z Thrallem i bronimy bazy: 8 fal i Kaz'rogal, potem kolejne 8 fal i Azgalor.",
  "Znowu drogą pod górę do wioski nocnych elfów, albo trzecim portalem. Gadamy z Tyrande Whisperwind i bierzemy od niej łzy.",
  "Od Tyrande idziemy w stronę Drzewa Świata, na otwartym terenie stoi Archimonde.",
}, {
  "We start next to the Alliance base. Talk to Jaina Proudmoore and defend the base: 8 waves and Rage Winterchill, 8 more waves and Anetheron.",
  "Then follow the road uphill to the Horde base. You can also leave the instance and use the second portal in the Caverns of Time.",
  "Talk to Thrall and defend the base: 8 waves and Kaz'rogal, then 8 more waves and Azgalor.",
  "Again follow the road uphill to the night elf village, or use the third portal. Talk to Tyrande Whisperwind and take the tears from her.",
  "From Tyrande walk towards the World Tree, Archimonde stands on the open ground.",
})
R("BT", {
  "Od wejścia kanałami, cały czas w górę, do sali z wodą: High Warlord Naj'entus. Jego śmierć otwiera bramę na dziedziniec.",
  "Wychodzimy na wielki dziedziniec i czyścimy drogę do schodów świątyni. Chodzi tam Supremus, jego śmierć otwiera główne drzwi.",
  "Schodami do wielkiej sali. Po prawej, licząc od wejścia, są drzwi do sali, gdzie na końcu stoi Shade of Akama. Gadamy z Akamą i zaczynamy.",
  "Wracamy do wielkiej sali i idziemy na jej drugi koniec. Bocznymi schodami w górę przez grupy Shadowmoon na taras: Teron Gorefiend.",
  "Wracamy na dół. Drzwi w głębi wielkiej sali, naprzeciwko wejścia, prowadzą do korytarza orków. W lewo i w dół na arenę: Gurtogg Bloodboil.",
  "Od Gurtogga wracamy do korytarza i idziemy w drugą stronę, przez hale pełne dusz i w dół: Reliquary of Souls.",
  "Wracamy do wielkiej sali. Drzwi po lewej od wejścia są już otwarte. Przez komnaty konkubin i schodami w górę do Mother Shahraz.",
  "Za Mother Shahraz drzwiami po prawej na długi taras pod górę. Obchodzimy nim świątynię, na końcu komnata, w niej Illidari Council.",
  "Za radą schodami w górę do Akamy. Gadamy z nim, otwiera drzwi na dach i tam czeka Illidan Stormrage.",
}, {
  "From the entrance go through the sewers, always upwards, to the room with water: High Warlord Naj'entus. His death opens the gate to the yard.",
  "Walk out into the huge courtyard and clear the way to the temple stairs. Supremus patrols there, his death opens the main doors.",
  "Up the stairs into the great hall. On the right, seen from the entrance, is the door to the room of Shade of Akama. Talk to Akama to start.",
  "Back to the great hall and on to its far end. Take the side stairs up through the Shadowmoon packs to the terrace: Teron Gorefiend.",
  "Go back down. The door at the far end of the great hall, opposite the entrance, leads to the orc corridor. Left and down to the arena: Gurtogg Bloodboil.",
  "From Gurtogg return to the corridor and go the other way, through the halls full of souls and down: Reliquary of Souls.",
  "Return to the great hall. The door on the left of the entrance is open now. Go through the concubine chambers and up the stairs to Mother Shahraz.",
  "Behind Mother Shahraz take the door on the right to the long rising terrace. Follow it around the temple to the chamber of the Illidari Council.",
  "Behind the council take the stairs up to Akama. Talk to him, he opens the door to the roof, where Illidan Stormrage waits.",
})
R("ZA", {
  "Od wejścia prosto do wielkiej bramy i uderzamy w gong. Brama się otwiera i rusza czas na uwolnienie zakładników.",
  "Za bramą w prawo i pod górę przez niedźwiedzie: Nalorakk. Sam schodzi do nas po każdej grupie, więc idziemy za nim.",
  "Wracamy za bramę i idziemy w lewo, schodami w górę. Orły nadlatują bez przerwy, więc nie stajemy. Na szczycie Akil'zon.",
  "Schodzimy i idziemy na prawą stronę miasta, w głąb, przez obóz smokojastrzębi na platformę: Jan'alai.",
  "Od Jan'alaia przez środek miasta na lewą stronę, przez rysie do świątyni: Halazzi.",
  "Po całej czwórce otwierają się drzwi świątyni w środku, na osi wejścia: Hex Lord Malacrass. Za nim wyjście i prosto do końca: Zul'jin.",
}, {
  "From the entrance go straight to the great gate and hit the gong. The gate opens and the timer for the hostages starts.",
  "Behind the gate go right and uphill through the bears: Nalorakk. He comes at us and retreats after each group, so follow him.",
  "Return to the gate and go left, up the stairs. Eagles keep coming, so do not stop. Akil'zon is at the top.",
  "Go down and to the right side of the city, further in, through the dragonhawk camp to the platform: Jan'alai.",
  "From Jan'alai cross the middle of the city to the left side, through the lynxes to the temple: Halazzi.",
  "After all four the temple door in the middle, in line with the entrance, opens: Hex Lord Malacrass. Leave behind him, straight on to Zul'jin.",
})
R("SWP", {
  "Od wejścia prosto na dziedziniec. W jego środku, na podwyższonej platformie, jest Kalecgos.",
  "Za platformą Kalecgosa dwie grupy i dalej na południe na otwarty plac: Brutallus. Zaraz po jego śmierci w tym samym miejscu wstaje Felmyst.",
  "Z placu do wnętrza budynku i jedyną drogą przez grupy Shadowsword do sali bliźniaczek: Eredar Twins.",
  "Za bliźniaczkami przez grupy demonów i na wyższe piętro. M'uru wisi w sali dokładnie nad salą bliźniaczek.",
  "Po M'uru otwiera się następna brama. Schodzimy do studni Sunwell w środku budynku: Kil'jaeden.",
}, {
  "From the entrance go straight to the courtyard. Kalecgos is on the raised platform in its middle.",
  "Behind the platform of Kalecgos kill two packs and go south to the open field: Brutallus. Right after his death Felmyst rises in the same place.",
  "From the field go inside the building and follow the only way through the Shadowsword packs to the hall of the Eredar Twins.",
  "Behind the twins go through the demon packs and to the upper floor. M'uru floats in the hall right above the hall of the twins.",
  "After M'uru the next gate opens. Go down to the Sunwell in the middle of the building: Kil'jaeden.",
})

---------------------------------------------------------------------------
-- Wrath of the Lich King dungeons
---------------------------------------------------------------------------
R("UK", {
  "Od wejścia schodami i długim korytarzem prosto do okrągłej sali z wielką kuźnią. Bijemy grupy przy kuźni, wtedy gasną ściany ognia.",
  "Wyjście z kuźni jest po zachodniej stronie sali (patrz mapa). Za drzwiami są zagrody proto-smoków, trzymamy się prawej ściany aż do drzwi na końcu.",
  "Za drzwiami okrągła sala, tu bijemy Prince Keleseth.",
  "Następnymi drzwiami dalej, korytarzem z ghoulami i dwoma ciągami schodów w górę. Na szczycie przez drzwi do Skarvalda i Dalronna.",
  "Z ich sali schodami na samą górę, wychodzimy na zewnątrz na mury i idziemy przejściem do końca. Tam stoi Ingvar the Plunderer, ostatni boss.",
}, {
  "From the entrance up the stairs and down the long hallway to a round room with a big forge. Kill the packs at the forge to lower the walls of fire.",
  "The way out of the forge is on the west side of the room (see the map). Next are the proto-drake pens, hug the right wall to the door at the far end.",
  "Behind that door is a round room, kill Prince Keleseth here.",
  "Take the next door, a corridor with ghouls and two flights of stairs up. At the top go through the door to Skarvald and Dalronn.",
  "From their room up the stairs to the very top, out onto the ramparts and along the outside passage to its end. Ingvar the Plunderer, the last boss, is there.",
})
R("NEX", {
  "Za wejściem droga się dzieli, idziemy w lewo. W lewym rogu skręcamy w korytarz pełen zamrożonych wojowników.",
  "Na heroicu w tym korytarzu stoi po drodze Commander Kolurg albo Stoutbeard.",
  "Rampą w górę, na szczycie w prawo do okrągłej sali. Tu Grand Magus Telestra.",
  "Wychodzimy z sali i prosto korytarzem, potem rampami na platformy w The Rift. Z drugiej platformy zeskakujemy prosto przed siebie na ziemię.",
  "Na dole w lewo i rampą w górę na ostatnią platformę do Anomalusa.",
  "Wracamy w dół, zeskakujemy z platformy na wprost i w lewo do korytarza. W nim znowu w lewo, przez ogród kryształów i rampą do Ormoroka.",
  "Od Ormoroka w prawo przez dziurę w ścianie, na końcu zeskok i w lewo, prosto do środkowej sali.",
  "W środkowej sali klikamy 3 kule wokół smoczycy (po jednej za każdego bossa), to uwalnia Keristraszę, ostatniego bossa.",
}, {
  "The path splits behind the entrance, go left. In the left corner turn into the hallway full of frozen soldiers.",
  "On heroic Commander Kolurg or Commander Stoutbeard stands in this hallway, right on the path.",
  "Up the ramp, at the top turn right into the round room. Grand Magus Telestra is here.",
  "Leave the room and go straight down the hallway, then up the ramps onto the platforms of The Rift. From the second platform drop straight ahead to the ground.",
  "At the bottom go left and up the ramp to the last platform, to Anomalus.",
  "Go back down, drop off the platform straight ahead and turn left into the hallway. Left again inside it, through the crystal garden and up the ramp to Ormorok the Tree-Shaper.",
  "From Ormorok go right through the hole in the wall, drop down at the end and turn left, straight into the middle room.",
  "In the middle room click the 3 orbs around the dragon (one per dead boss), this frees Keristrasza, the last boss.",
})
R("AN", {
  "Od wejścia ścieżką w dół do sali Krik'thira. Najpierw 3 grupy strażników po kolei, potem Krik'thir the Gatewatcher.",
  "Drzwiami za miejscem, gdzie stał boss, dalej ścieżką w dół na pajęczyny. Hadronox sam przychodzi do nas tunelem z dołu.",
  "Po Hadronoxie schodzimy tunelem, którym przyszedł, i skaczemy w dziurę w podłodze. Na dole jest woda, więc nic się nie stanie.",
  "Z wody ścieżką w górę przez drzwi na platformę, tam Anub'arak, ostatni boss.",
}, {
  "From the entrance follow the path down to Krik'thir's room. Kill the 3 watcher packs one by one, then Krik'thir the Gatewatcher.",
  "Take the door behind the spot where the boss stood and follow the path down onto the webs. Hadronox walks up the tunnel from below to us.",
  "After Hadronox go down the tunnel it came from and jump into the hole in the floor. There is water at the bottom, so it is safe.",
  "From the water take the path up through the door to the platform, Anub'arak, the last boss, is there.",
})
R("AK", {
  "Od wejścia rampą w dół. Są dwie drogi, bierzemy lewą i trzymamy się lewej ściany aż do schodów w dół, potem prawej ściany.",
  "Tak dochodzimy do Elder Nadoxa, stoi w sali pełnej jaj. Jest opcjonalny, ale prawie po drodze.",
  "Dalej na zachód do dużej sali, po której chodzą dwa giganty. Obok niej są dwie platformy, na każdej klikamy Ancient Nerubian Device.",
  "To uwalnia Prince Taldarama, stoi na okrągłym tarasie przy tej samej sali. Musi zginąć, żeby iść dalej.",
  "Za Taldaramem wychodzimy do kolejnej dużej sali. Jedoga Shadowseeker jest na ołtarzu w jej południowej części, opcjonalna.",
  "Amanitar (tylko heroic, opcjonalny) jest na bagnie z grzybami, na lewo od sali Jedogi.",
  "Do końca idziemy z tej sali na zachód (patrz mapa), do wielkiej świątyni. W jej środku Herald Volazj, ostatni boss.",
}, {
  "From the entrance go down the ramp. There are two ways, take the left one and hug the left wall until the stairs down, then hug the right wall.",
  "This leads to Elder Nadox in the room full of eggs. He is optional, but almost on the way.",
  "Go on west to the big room where two giants walk around. Next to it are two platforms, click the Ancient Nerubian Device on each.",
  "This frees Prince Taldaram on the round terrace by the same room. He has to die to open the way.",
  "Past Taldaram we come out into the next big room. Jedoga Shadowseeker is on the altar in its southern part, optional.",
  "Amanitar (heroic only, optional) is in the mushroom bog to the left of Jedoga's room.",
  "To finish go west from this room (see the map) to the huge temple. Herald Volazj, the last boss, is in the middle of it.",
})
R("DTK", {
  "Od wejścia długim korytarzem do rozwidlenia ze schodami, wchodzimy prawymi. W okrągłej sali na górze czyścimy moby i bijemy Trollgore'a.",
  "Drzwiami na prawo od Trollgore'a, przez salę z pająkami i dalej korytarzem do Novosa the Summoner.",
  "Novos ma tarczę. Czekamy w jego sali i zabijamy 4 Crystal Handlery, wtedy można go bić.",
  "Następnymi drzwiami do kolejnej sali, w niej w lewo do zagród raptorów. Chodzi tam King Dred, opcjonalny, można go obejść przy ścianie.",
  "Z zagród raptorów wielkimi schodami w górę, dalej tarasem i kolejnymi schodami na sam szczyt.",
  "Na szczycie The Prophet Tharon'ja, ostatni boss.",
}, {
  "From the entrance down the long hallway to the fork with stairs, take the right staircase. Clear the round room at the top and kill Trollgore.",
  "Take the door to the right of Trollgore, through the spider room and down the hallway to Novos the Summoner.",
  "Novos has a shield. Stay in his room and kill 4 Crystal Handlers, then he can be attacked.",
  "Through the next door into another room, turn left there to the raptor pens. King Dred walks around here, he is optional, sneak past him along the wall.",
  "From the raptor pens up the massive staircase, then along the terrace and up more stairs to the very top.",
  "The Prophet Tharon'ja, the last boss, is at the top.",
})
R("VH", {
  "Jest tylko jedna sala, nigdzie nie idziemy. Czyścimy ją i gadamy z Lieutenant Sinclari przy drzwiach, wtedy zaczynają się portale.",
  "Portali jest 18, otwierają się w różnych miejscach sali. Biegniemy do każdego i zabijamy moby, zanim rozbiją drzwi wejściowe.",
  "Przy portalu 6 i 12 otwiera się cela z losowym bossem: Erekem, Moragg, Ichoron, Xevozz, Lavanthor albo Zuramat.",
  "Gdy moby nas zalewają, klikamy kryształ na ścianie, zabija wszystko w sali.",
  "Z portalu 18 wychodzi Cyanigosa, ostatni boss.",
}, {
  "There is only one room, we do not go anywhere. Clear it and talk to Lieutenant Sinclari at the door, then the portals start.",
  "There are 18 portals, opening in different spots of the room. Run to each one and kill the mobs before they break the entrance door.",
  "At portals 6 and 12 a cell opens with a random boss: Erekem, Moragg, Ichoron, Xevozz, Lavanthor or Zuramat.",
  "If the mobs overrun us, click a crystal on the wall, it kills everything in the room.",
  "Cyanigosa, the last boss, comes out of portal 18.",
})
R("GD", {
  "Są dwa wejścia. Z południowego pierwszy jest Moorabi, z północnego Slad'ran. Opis jest od Moorabiego, od Slad'rana bijemy w odwrotnej kolejności.",
  "Skaczemy w dziurę na środku do wody i przez drzwi do sali Moorabiego. Po walce klikamy ołtarz obok niego.",
  "Opcjonalnie na heroicu Eck: tunelem naprzeciw Moorabiego, w sali trzymamy się lewej ściany i schodami w dół. Potem wodą przez kraty wypływamy przy drodze do Colossusa.",
  "Bez Ecka idziemy od Moorabiego schodami w górę i dookoła wody. Drakkari Colossus stoi na platformie między Moorabim a Slad'ranem.",
  "Klikamy ołtarz Colossusa i drzwiami w prawo do Slad'rana. Po walce klikamy jego ołtarz.",
  "Trzy ołtarze ustawiają most na środku. Wracamy na platformę Colossusa i schodami w dół na most.",
  "Przez most i schodami w górę, bijemy jeźdźców na nosorożcach po kolei. Na końcu Gal'darah, ostatni boss.",
}, {
  "There are two entrances. The south one starts at Moorabi, the north one at Slad'ran. These steps start at Moorabi, from Slad'ran go in reverse order.",
  "Jump down the middle hole into the water and go through the door to Moorabi's room. After the fight click the altar next to him.",
  "Optional on heroic, Eck the Ferocious: tunnel opposite Moorabi, hug the left wall in the room, stairs down. Then swim through the grates to the path to the Colossus.",
  "Without Eck go from Moorabi up the stairs and around the water. Drakkari Colossus stands on the platform between Moorabi and Slad'ran.",
  "Click the altar of the Colossus and take the door on the right to Slad'ran. After the fight click his altar.",
  "The three altars turn the bridge in the middle. Go back to the Colossus platform and down the stairs to the bridge.",
  "Over the bridge and up the stairs, kill the rhino riders one by one. Gal'darah, the last boss, is at the end.",
}, { moorabi = 2, sladran = 5 })
R("HOS", {
  "Od wejścia do okrągłej sali, tam w prawo i korytarzem do skrzyżowania. Drzwi na lewo od okrągłej sali prowadzą do ostatniego bossa, na razie zamknięte.",
  "Na skrzyżowaniu w lewo jest Brann, najszybciej idziemy od razu do niego.",
  "Opcjonalnie: ze skrzyżowania w prawo do jaskini, tam Krystallus. Prosto, schodami, jest Maiden of Grief.",
  "Czyścimy moby przy Brannie i gadamy z nim. Idziemy za nim korytarzem do sali z trzema głowami, tam Tribunal of Ages.",
  "Bronimy Branna u szczytu schodów, aż skończą się fale. Potem gadamy z nim jeszcze raz, żeby otworzył ostatnie drzwi.",
  "Wracamy do skrzyżowania, w prawo do okrągłej sali i prosto przez drzwi, które otwiera Brann. Tam Sjonnir the Ironshaper, ostatni boss.",
}, {
  "From the entrance to the round room, turn right there and follow the corridor to the crossroads. The door left of the round room leads to the last boss, closed for now.",
  "At the crossroads Brann is to the left, the fastest way is straight to him.",
  "Optional: from the crossroads right into the cave for Krystallus. Straight on, by the stairs, is Maiden of Grief.",
  "Clear the mobs around Brann and talk to him. Follow him down the corridor to the room with three heads for the Tribunal of Ages.",
  "Defend Brann at the top of the stairs until the waves end. Then talk to him again so that he opens the last door.",
  "Go back to the crossroads, right to the round room and straight on through the door Brann opens. Sjonnir the Ironshaper, the last boss, is there.",
})
R("HOL", {
  "Od wejścia prosto do dużej sali z pięcioma okrągłymi podestami połączonymi ścieżkami. Chodzi po nich General Bjarngrim.",
  "Najpierw bijemy grupy na podestach. Bjarngrima bierzemy wtedy, gdy nie ma na sobie ładunku elektrycznego.",
  "Wyjście jest po drugiej stronie sali, naprzeciw wejścia. Tam The Iron Crucible, idziemy przy ścianie i na końcu schodami w górę.",
  "Na górze przy kowadle stoi Volkhan. Po walce wychodzimy korytarzem z boku sali, stojąc twarzą do kowadła jest po lewej.",
  "Korytarzem z posągami, na końcu w lewo, potem sala skręca w prawo i schodzi w dół do Ionara. Posągi ożywają, biegniemy razem.",
  "Od Ionara korytarzem w prawo do dużej sali, trzymamy się jednej strony i bijemy tylko tę stronę.",
  "Dalej prosto do ostatniej sali, w niej w prawo, zabijamy giganty na środku. Na końcu Loken, ostatni boss.",
}, {
  "From the entrance straight into the big room with five round platforms joined by paths. General Bjarngrim walks around on them.",
  "Kill the packs on the platforms first. Pull Bjarngrim when he does not have the electrical charge on him.",
  "The exit is on the far side of the room, opposite the entrance. It leads to The Iron Crucible, stay along the wall and go up the stairs at the end.",
  "Volkhan stands at the anvil upstairs. After the fight leave by the corridor at the side of the room, on the left when you face the anvil.",
  "Down the statue corridor, left at its end, then the way bends right and goes down to Ionar. The statues come alive, so run together.",
  "From Ionar take the corridor on the right to a big room, stick to one side and kill only that side.",
  "Straight on to the last room, turn right in it and kill the giants in the middle. Loken, the last boss, is at the end.",
})
R("OCU", {
  "Od wejścia ścieżką do końca i klikamy portal, przenosi na platformę z Drakos the Interrogator.",
  "Po Drakosie z klatek wychodzą trzy smoki w ludzkiej postaci. Gadamy z nimi i bierzemy smoki: tank Ruby, healer Emerald, DPS Amber.",
  "Używamy przedmiotu, żeby wsiąść, i lecimy na dwie platformy wokół pierścieni. Na każdej zsiadamy i bijemy 3 Centrifuge Constructy.",
  "Ostatnie 4 Constructy są na wewnętrznym pierścieniu. Gdy padnie wszystkie 10, znika tarcza Varosa.",
  "Varos Cloudstrider stoi w środku tego samego poziomu, lecimy do niego i zsiadamy.",
  "Wsiadamy i lecimy poziom wyżej, na trzy platformy. Mage-Lord Urom zostawia grupę mobów i ucieka na następną, tak 3 razy.",
  "Po trzeciej grupie Urom czeka na środkowej platformie, lecimy tam i go zabijamy.",
  "Wsiadamy na smoki i lecimy na samą górę. Ley-Guardian Eregos to ostatni boss, całą walkę siedzimy na smokach.",
}, {
  "From the entrance follow the path to its end and click the portal, it takes us to the platform with Drakos the Interrogator.",
  "After Drakos three dragons in human form leave the cages. Talk to them to get a drake: tank Ruby, healer Emerald, DPS Amber.",
  "Use the item to mount and fly to the two platforms around the rings. Dismount on each and kill 3 Centrifuge Constructs.",
  "The last 4 Constructs are on the inner ring. When all 10 are dead, the shield of Varos drops.",
  "Varos Cloudstrider is in the centre of the same level, fly to him and dismount.",
  "Mount up and fly one level higher, to three platforms. Mage-Lord Urom leaves a pack of mobs and flees to the next one, 3 times.",
  "After the third pack Urom waits on the middle platform, fly there and kill him.",
  "Mount the drakes and fly to the very top. Ley-Guardian Eregos is the last boss, stay on the drakes for the whole fight.",
}, { urom = 7 })
R("UP", {
  "Od wejścia do pierwszej sali i rampą w dół. Szkielety po bokach można zostawić, bijemy dwie grupy na dole.",
  "Na dole wyjściem po prawej, dalej ścieżką na zewnątrz do końca i do środka. Tam Svala Sorrowgrave.",
  "Drzwiami obok ołtarza Svali i schodami w górę do sali z trofeami, czyli wielkimi zwierzętami.",
  "Klikamy kulę na końcu sali. Zwierzęta ożywają po kolei, po nich schodzi Gortok Palehoof.",
  "Z sali trofeów wychodzimy na zewnątrz na długi taras. Skadi the Ruthless lata nad nim na smoku, biegniemy do końca i omijamy lodowy oddech.",
  "Po drodze zbieramy harpuny z mobów, na końcu tarasu strzelamy nimi z wyrzutni, gdy smok jest blisko. Potem zabijamy Skadiego.",
  "Drzwiami za Skadim i schodami w dół, przez następną salę i schodami w górę. Na szczycie King Ymiron, ostatni boss.",
}, {
  "From the entrance into the first room and down the ramp. Leave the skeletons at the sides, kill the two packs at the bottom.",
  "At the bottom take the exit on the right, follow the outside path to its end and go in. Svala Sorrowgrave is there.",
  "Take the door next to Svala's altar and the stairs up to the trophy hall, the one with huge beasts.",
  "Click the orb at the end of the hall. The beasts wake up one after another, then Gortok Palehoof comes.",
  "Leave the trophy hall onto the long outside walkway. Skadi the Ruthless flies above it on a drake, run to the end and dodge the frost breath.",
  "Collect harpoons from the mobs on the way, at the end fire them from the launchers when the drake is close. Then kill Skadi.",
  "Through the door behind Skadi and down the stairs, across the next room and up the stairs. King Ymiron, the last boss, is at the top.",
}, { skadi = 6 })
R("COS", {
  "Od wejścia rampami w górę do Chromie, bierzemy Arcane Disruptor. Wychodzimy z karczmy i idziemy drogą, używając go na 5 skrzyniach.",
  "Drogą dalej do bram miasta. Czekamy na rozmowę Arthasa z Utherem i idziemy za Arthasem do środka.",
  "10 fal na ulicach przy bramie. Szukamy ikony na mapie i tam biegniemy. Po fali 5 jest Meathook, po fali 10 Salramm the Fleshcrafter.",
  "Potem główną ulicą do ratusza, Arthas czeka przed wejściem. Gadamy z nim i idziemy razem przez pokoje na górę do Chrono-Lord Epoch.",
  "Po Epochu gadamy z Arthasem, otwiera przejście za regałem z książkami. Wychodzimy na płonącą ulicę i idziemy nią do końca przez grupy.",
  "Tylko heroic, 25 minut, opcjonalnie: na końcu ulicy nie gadamy z Arthasem, skręcamy w lewo i znów w lewo. Tam Infinite Corruptor.",
  "Wracamy do Arthasa i gadamy z nim, prowadzi nas przez bramę na plac. Tam Mal'Ganis, ostatni boss.",
}, {
  "From the entrance up the ramps to Chromie, take the Arcane Disruptor. Leave the inn and follow the road, using it on 5 crates.",
  "Follow the road to the city gates. Wait for the talk between Arthas and Uther and go in after Arthas.",
  "10 waves in the streets by the gate. Find the icon on the map and run there. Meathook comes after wave 5, Salramm the Fleshcrafter after wave 10.",
  "Then down the main street to the town hall, Arthas waits outside. Talk to him and go together through the rooms and up to Chrono-Lord Epoch.",
  "After Epoch talk to Arthas, he opens the passage behind the bookcase. It leads to the burning street, follow it to the end through the packs.",
  "Heroic only, 25 minutes, optional: at the end of the street do not talk to Arthas, turn left and left again. Infinite Corruptor is there.",
  "Go back to Arthas and talk to him, he leads us through the gate to the square. Mal'Ganis, the last boss, is there.",
})
R("TOC5", {
  "Jest tylko jedna arena, wszyscy bossowie przychodzą na nią sami. Bierzemy lance ze stojaków przy ścianie i wsiadamy na wierzchowce.",
  "Gadamy z heroldem na środku areny i zaczyna się walka konna z Grand Champions. Potem bijemy ich jeszcze raz pieszo.",
  "Gadamy z heroldem znowu. Wchodzą 3 grupy Argent, po nich losowo Eadric the Pure albo Argent Confessor Paletress.",
  "Gadamy z heroldem trzeci raz i przylatuje The Black Knight, ostatni boss. Wstaje dwa razy po śmierci.",
}, {
  "There is only one arena and all bosses come to it. Take lances from the racks by the wall and mount up.",
  "Talk to the herald in the middle of the arena to start the mounted fight with the Grand Champions. Then we fight them again on foot.",
  "Talk to the herald again. 3 Argent packs enter, then randomly Eadric the Pure or Argent Confessor Paletress.",
  "Talk to the herald a third time and The Black Knight, the last boss, flies in. He rises twice after dying.",
})
R("FOS", {
  "Jedna kręta droga, nie da się zgubić. Od wejścia idziemy nią prosto przez grupy do okrągłej platformy, tam Bronjahm.",
  "Za Bronjahmem dalej tą samą drogą przez kolejne grupy i na końcu schodami w górę. Tam Devourer of Souls, ostatni boss.",
  "Za Devourerem jest przejście prosto do Pit of Saron.",
}, {
  "One winding path, you cannot get lost. Follow it from the entrance through the packs to the round platform with Bronjahm.",
  "Past Bronjahm keep to the same path through more packs and go up the stairs at the end. Devourer of Souls, the last boss, is there.",
  "Behind the Devourer is the way straight to the Pit of Saron.",
})
R("POS", {
  "Od wejścia ścieżką w prawo, brzegiem wielkiego dołu. Po drodze można uwolnić więźniów do questa, klikając ich kule z łańcuchem.",
  "Schodami w górę do kuźni, tam Forgemaster Garfrost.",
  "Dalej dookoła dołu do Ick i Krick. Trzeba ich zabić, inaczej tunel na górę się nie otworzy.",
  "Drogą pod górę do lodowego tunelu. Biegniemy przez niego, bijemy moby i uciekamy z niebieskich kręgów na ziemi, tam spadają sople.",
  "Za tunelem platforma, tam Scourgelord Tyrannus na smoku Rimefang, ostatni boss. Za nim jest przejście do Halls of Reflection.",
}, {
  "From the entrance take the path to the right, along the edge of the big pit. On the way you can free prisoners for the quest by clicking their ball and chain.",
  "Up the stairs to the forge, Forgemaster Garfrost is there.",
  "Go on around the pit to Ick & Krick. They have to die, or the tunnel at the top stays closed.",
  "Up the hill to the ice tunnel. Run through it, kill the mobs and leave the blue circles on the ground, icicles fall there.",
  "Past the tunnel is a platform with Scourgelord Tyrannus and his drake Rimefang, the last boss. Behind him is the way to the Halls of Reflection.",
})
R("HOR", {
  "Zaraz za wejściem, w pierwszej sali, gadamy z Jainą (Przymierze) lub Sylvanas (Horda). Po rozmowie wychodzą fale duchów.",
  "Chowamy się w małej wnęce po lewej stronie sali, w rogu obok przejścia, żeby moby biegły do nas. Po 4 falach walczy Falric.",
  "Zostajemy w tej samej sali na kolejne 4 fale, po nich Marwyn. Potem otwierają się drzwi dalej.",
  "Korytarzem dalej, po drodze stoi Frostsworn General. Za nim sala z Lich Kingiem, jego nie zabijamy.",
  "Biegniemy za Jainą lub Sylvanas do drugiego wyjścia i gadamy z nią, zaczyna się Escape from the Lich King.",
  "Lodowym tunelem przed siebie. Drogę blokują po kolei 4 lodowe ściany, przy każdej zabijamy moby i od razu biegniemy dalej, na końcu czeka statek.",
}, {
  "Right behind the entrance, in the first room, talk to Jaina (Alliance) or Sylvanas (Horde). After the talk waves of ghosts come out.",
  "Hide in the small alcove on the left side of the room, in the corner next to its doorway, so the mobs run to us. Falric fights after 4 waves.",
  "Stay in the same room for 4 more waves, then Marwyn. After him the door further on opens.",
  "Down the corridor, the Frostsworn General stands on the way. Behind him is the room with the Lich King, we do not kill him.",
  "Run after Jaina or Sylvanas to the other exit and talk to her, the Escape from the Lich King starts.",
  "On through the ice tunnel. 4 ice walls block the way one after another, kill the mobs at each and run on at once, the gunship waits at the end.",
}, { escape = 6 })

---------------------------------------------------------------------------
-- Wrath of the Lich King raids
---------------------------------------------------------------------------
R("NAXX", {
  "Zaczynamy w okrągłej sali w środku. Cztery wyjścia to cztery skrzydła, kolejność dowolna. Patrzymy na minimapę, strony świata podane niżej.",
  "Północny wschód, Arachnid: na rozwidleniu w lewo Anub'Rekhan. Wracamy i w prawo Grand Widow Faerlina, dalej korytarzem Maexxna.",
  "Południowy wschód, Plague: jedna droga. Noth the Plaguebringer, potem Heigan the Unclean, za nim długi tunel i Loatheb.",
  "Południowy zachód, Military: jedna droga. Instructor Razuvious, balkonem i dalej Gothik the Harvester, na końcu The Four Horsemen.",
  "Północny zachód, Construct: przez hale ze szlamem Patchwerk, potem wyżej w bocznej sali Grobbulus.",
  "Od Grobbulusa biegniemy rurą pełną trujących oparów, uwaga na dziury. Na jej końcu skok w dół: Gluth. Dalej korytarzem do końca: Thaddius.",
  "Za ostatnim bossem skrzydła stoi portal, wraca on do okrągłej sali w środku.",
  "Po czterech skrzydłach wchodzimy w portal na samym środku okrągłej sali. Za portalem czeka Sapphiron, a korytarzem za nim Kel'Thuzad.",
}, {
  "We start in the round room in the middle. Its four exits are the four wings, any order. Use the minimap, compass directions are given below.",
  "Northeast, Arachnid: left at the fork for Anub'Rekhan. Go back and take the right for Grand Widow Faerlina, then along the corridor to Maexxna.",
  "Southeast, Plague: one way. Noth the Plaguebringer, then Heigan the Unclean, behind him a long tunnel and Loatheb.",
  "Southwest, Military: one way. Instructor Razuvious, along the balcony to Gothik the Harvester, The Four Horsemen at the end.",
  "Northwest, Construct: through the slime halls to Patchwerk, then higher up in the side room Grobbulus.",
  "From Grobbulus run through the pipe full of toxic fumes, mind the holes. Jump down at its end: Gluth. Then along the corridor to the end: Thaddius.",
  "Behind the last boss of a wing there is a portal, it returns to the round room in the middle.",
  "After all four wings step into the portal in the very middle of the round room. It leads to Sapphiron, and the corridor behind him to Kel'Thuzad.",
})
R("OS", {
  "Jedna duża jaskinia. Na wprost wejścia, na wyspie wśród lawy, stoi Sartharion. Najpierw obchodzimy go dookoła i czyścimy trash.",
  "Na obwodzie są trzy smoki: po lewej Vesperon, po prawej Shadron, naprzeciwko wejścia za wyspą Tenebron. Najłatwiej zabić je po kolei.",
  "Potem wchodzimy na wyspę i bijemy Sarthariona. Smoki zostawione przy życiu dołączą do walki, to trudniejsza wersja za lepszy łup.",
}, {
  "One big cave. Straight ahead of the entrance, on the island in the lava, stands Sartharion. First go around him and clear the trash.",
  "Three drakes are on the outer ring: Vesperon on the left, Shadron on the right, Tenebron behind the island opposite the entrance. Kill them one by one.",
  "Then step onto the island and kill Sartharion. Drakes left alive join the fight, that is the harder version with better loot.",
})
R("EOE", {
  "Portal wrzuca nas od razu na okrągłą platformę. Nie ma trashu ani żadnej drogi do szukania, Malygos krąży nad nami.",
  "Na środku platformy jest Focusing Iris. Osoba z kluczem klika go, gdy wszyscy są gotowi, i zaczyna się walka.",
  "W ostatniej fazie platforma pęka i spadamy. To normalne, łapią nas czerwone smoki i Malygosa dobijamy z ich grzbietów.",
}, {
  "The portal drops us right onto a round platform. There is no trash and no way to look for, Malygos circles above us.",
  "The Focusing Iris is in the middle of the platform. The person with the key clicks it when everybody is ready and the fight starts.",
  "In the last phase the platform breaks and we fall. That is normal, red dragons catch us and we finish Malygos from their backs.",
})
R("VOA", {
  "Od wejścia prosto głównym korytarzem. Na pierwszym skrzyżowaniu w prawo Emalon the Storm Watcher, w lewo Koralon the Flame Watcher.",
  "Dalej prosto korytarzem, następna sala po prawej to Toravon the Ice Watcher.",
  "Na samym końcu korytarza, na wprost, stoi Archavon the Stone Watcher. Każdy boss jest niezależny, kolejność dowolna.",
}, {
  "From the entrance go straight along the main corridor. At the first crossing Emalon the Storm Watcher is right, Koralon the Flame Watcher left.",
  "Continue straight along the corridor, the next room on the right is Toravon the Ice Watcher.",
  "At the very end of the corridor, straight ahead, stands Archavon the Stone Watcher. Every boss is independent, any order.",
})
R("ONY", {
  "Od wejścia jest tylko jeden tunel. Schodzimy nim w dół i po drodze bijemy pojedynczych Onyxian Warderów.",
  "Na końcu tunel otwiera się na wielką jaskinię, w głębi śpi Onyxia. Zatrzymujemy się przed wejściem i czekamy na wszystkich.",
  "Wchodzimy razem. Nie podchodzimy do dołów z jajami po bokach jaskini, bo wyklują się whelpy.",
}, {
  "There is only one tunnel from the entrance. Follow it down and kill the single Onyxian Warders on the way.",
  "At the end the tunnel opens into a huge cave, Onyxia sleeps at the back. Stop before the opening and wait for everybody.",
  "Go in together. Stay away from the egg pits at the sides of the cave, or whelps will hatch.",
})
R("ULD", {
  "Od wejścia prosto po schodach do obozu. Gadamy z NPC, wsiadamy do pojazdów i jedziemy prosto aż do bramy: Flame Leviathan.",
  "Dalej pieszo prosto na plac. Po prawej Razorscale, po lewej w kuźni Ignis the Furnace Master. Obaj opcjonalni.",
  "Z placu prosto do końca, na złomowisko: XT-002 Deconstructor. Za nim teleporter i wejście do budynku.",
  "W budynku prosto do rozdwojonych schodów. W lewo opcjonalnie The Assembly of Iron, w prawo za drzwiami na klucz opcjonalny Algalon the Observer.",
  "Schodami w górę i prosto na zniszczony most: Kologarn. Po śmierci jego ciało tworzy most, przechodzimy po nim.",
  "Za mostem duża okrągła sala z ogrodem, wokół niej chodzi Auriaya z kotami. Stąd rozchodzą się drogi do czterech strażników.",
  "Licząc od mostu: Hodir pierwszym przejściem po prawej, Thorim następnym po prawej, Freya prosto przed nami w ogrodzie.",
  "Mimiron: przejściem w głębi po lewej do stacji i tramwajem do końca. Wracamy teleporterem.",
  "Po czterech strażnikach otwiera się wielka brama po lewej stronie okrągłej sali. Za nią długo w dół: General Vezax.",
  "Za Vezaxem otwierają się drzwi. Schodzimy na dół do okrągłej sali, tam jest Yogg-Saron.",
}, {
  "From the entrance go straight down the steps to the camp. Talk to the NPC, get into the vehicles and drive straight on to the gate: Flame Leviathan.",
  "Continue on foot straight to the square. Razorscale is on the right, Ignis the Furnace Master in the forge on the left. Both are optional.",
  "From the square go straight to the end, the scrapyard: XT-002 Deconstructor. Behind him are a teleporter and the way into the building.",
  "Inside go straight to the split stairs. Left is the optional The Assembly of Iron, right behind a locked door (key) the optional Algalon the Observer.",
  "Up the stairs and straight to the broken bridge: Kologarn. When he dies his body forms a bridge, walk across it.",
  "Behind the bridge is a big round hall with a garden, Auriaya walks around it with her cats. The ways to the four keepers start here.",
  "Seen from the bridge: Hodir through the first passage on the right, Thorim through the next one on the right, Freya straight ahead in the garden.",
  "Mimiron: the passage at the back on the left to the station, then take the tram to its end. Return by teleporter.",
  "After all four keepers the great gate on the left side of the round hall opens. Behind it a long way down: General Vezax.",
  "Behind Vezax a door opens. Go down into the round chamber, Yogg-Saron is there.",
})
R("TOC", {
  "Od wejścia prosto na arenę, trashu nie ma. Gadamy z NPC przy wejściu i zaczynają się Northrend Beasts.",
  "Wszystko dzieje się w tym samym miejscu. Każdą walkę zaczynamy rozmową z tym NPC: Lord Jaraxxus, Faction Champions, Twin Val'kyr.",
  "Po Twin Val'kyr gadamy jeszcze raz. Lich King rozbija podłogę i spadamy do jaskini pod areną, tam czeka Anub'arak.",
}, {
  "From the entrance go straight into the arena, there is no trash. Talk to the NPC at the entrance and the Northrend Beasts begin.",
  "Everything happens in the same place. Start every fight by talking to that NPC: Lord Jaraxxus, Faction Champions, Twin Val'kyr.",
  "After Twin Val'kyr talk once more. The Lich King breaks the floor and we fall into the cave below the arena, Anub'arak waits there.",
})
R("ICC", {
  "Od wejścia prosto przez dwie duże sale, uwaga na pułapki na podłodze. W okrągłej sali na końcu Lord Marrowgar.",
  "Po nim znikają lodowe ściany po bokach. Obchodzimy salę bokiem i wchodzimy do następnej: Lady Deathwhisper. Za nią winda w górę.",
  "Na górze taras. Alliance idzie w lewo, Horda w prawo, na swój statek. Gadamy z dowódcą i zaczyna się Icecrown Gunship Battle.",
  "Statek dowozi nas na taras wyżej: Deathbringer Saurfang. Po nim otwierają się drzwi, idziemy prosto do okrągłej sali z trzema skrzydłami.",
  "W lewo Plagueworks. W głębi po lewej Festergut, po prawej Rotface. Po obu otwierają się drzwi na wprost: Professor Putricide.",
  "Prosto Crimson Hall: na końcu Blood Prince Council. Potem drzwiami z boku i schodami w górę, wracając nad salą: Blood-Queen Lana'thel.",
  "W prawo Frostwing Halls: przez korytarz do Sister Svalny, potem w prawo Valithria Dreamwalker. Trzeba ją wyleczyć, żeby przejść dalej.",
  "Za Valithrią windą w dół, lodowym korytarzem przez pająki do dużej sali: Sindragosa.",
  "Po Putricide, Lana'thel i Sindragosie wracamy do okrągłej sali. Teleporter na jej środku przenosi na szczyt: The Lich King.",
}, {
  "From the entrance go straight through two big halls, watch the floor traps. In the round room at the end: Lord Marrowgar.",
  "After him the ice walls at the sides vanish. Go around the room by the side into the next hall: Lady Deathwhisper. Behind her is a lift up.",
  "At the top is a terrace. Alliance goes left, Horde right, to their own ship. Talk to the commander to start the Icecrown Gunship Battle.",
  "The ship takes us to a higher terrace: Deathbringer Saurfang. A door opens after him, go straight to the round hall with three wings.",
  "Left is the Plagueworks. At the back Festergut is left and Rotface right. After both the door straight ahead opens: Professor Putricide.",
  "Straight on is the Crimson Hall: Blood Prince Council at the end. Then a side door and stairs up, back above the hall: Blood-Queen Lana'thel.",
  "Right are the Frostwing Halls: along the corridor to Sister Svalna, then right to Valithria Dreamwalker. She must be healed for us to go on.",
  "Behind Valithria take the lift down and the ice corridor through the spiders to the big hall: Sindragosa.",
  "After Putricide, Lana'thel and Sindragosa return to the round hall. The teleporter in its middle takes us to the top: The Lich King.",
})
R("RS", {
  "Od wejścia schodzimy do dużej jaskini. Skręcamy w lewo i czyścimy drogę pod górę: Baltharus the Warborn.",
  "Potem na drugą, prawą stronę jaskini: Saviana Ragefire. Kolejność tych dwojga jest dowolna.",
  "Po obu znika ściana ognia na wprost wejścia, w głębi jaskini. Stoi tam General Zarithrian.",
  "Po Zarithrianie wracamy na środek jaskini. Halion pojawia się tam sam.",
}, {
  "From the entrance go down into the big cave. Turn left and clear the way uphill: Baltharus the Warborn.",
  "Then to the other, right side of the cave: Saviana Ragefire. These two can be done in any order.",
  "After both the wall of fire at the back of the cave, opposite the entrance, vanishes. General Zarithrian stands there.",
  "After Zarithrian go back to the middle of the cave. Halion appears there on his own.",
})
