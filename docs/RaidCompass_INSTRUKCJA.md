# RaidCompass – instrukcja

Pomocnik lidera raidów i lochów do WoW 3.3.5a. Zawiera mini mapę instancji, taktyki bossów po polsku
i angielsku, narzędzia raidowe i ciekawostki o instancjach. Obejmuje wszystkie instancje z gry,
od Ragefire Chasm do Icecrown Citadel, więc przydaje się przez całe levelowanie.

---

## 1. Instalacja

1. W folderze repo uruchom:
   ```bash
   ./deploy.sh RaidCompass
   ```
   Skrypt najpierw sprawdza dane, a potem kopiuje addon do gry w launcherze (`WoW.app`) i do folderu
   `/Users/Pawel/Projects/wow`. W launcherze nie trzeba nic ładować ręcznie.
2. W grze, na ekranie wyboru postaci, kliknij **AddOns** i sprawdź, czy RaidCompass jest włączony.
   Jeśli addon jest oznaczony jako „Out of date”, zaznacz „Load out of date AddOns”.
3. Po zalogowaniu na czacie pojawi się komunikat `RaidCompass: v1.0.0 załadowany...`.

Jeśli gra była już włączona, zmiany w plikach `.lua` wczytasz komendą `/reload`.
Nowe pliki (np. dodany raid w `.toc`) wymagają pełnego restartu gry.

---

## 2. Szybki start

| Co | Jak |
|---|---|
| Przewodnik raidowy | `/rc` lub lewy klik na ikonie mapy przy minimapie |
| Mini mapa | `/rc map` lub prawy klik na ikonie |
| Opcje | `/rc options`, środkowy klik na ikonie albo Interface → AddOns → RaidCompass |
| Zmiana języka | `/rc lang pl` / `/rc lang en` albo przycisk **PL/EN** w przewodniku |
| Lista komend | `/rc help` |

Po wejściu do obsługiwanego raidu addon sam wybiera instancję i pierwszego niezabitego bossa
i otwiera mini mapę (można to wyłączyć w opcjach).

**Obsługiwane instancje (80 instancji, 448 bossów):**

| Kategoria | Instancje |
|---|---|
| Lochy Classic (13-60) | Ragefire Chasm, Wailing Caverns, Deadmines, Shadowfang Keep, Blackfathom Deeps, Stockade, Scarlet Monastery (4 skrzydła), Gnomeregan, Razorfen Kraul, Razorfen Downs, Uldaman, Zul'Farrak, Maraudon, Sunken Temple, Blackrock Depths, Lower/Upper Blackrock Spire, Dire Maul (3 skrzydła), Scholomance, Stratholme |
| Raidy Classic (60) | Molten Core, Blackwing Lair, Zul'Gurub, Ruins of Ahn'Qiraj, Temple of Ahn'Qiraj |
| Lochy TBC (60-70) | Hellfire Ramparts, Blood Furnace, Shattered Halls, Slave Pens, Underbog, Steamvault, Mana-Tombs, Auchenai Crypts, Sethekk Halls, Shadow Labyrinth, Old Hillsbrad, Black Morass, Mechanar, Botanica, Arcatraz, Magisters' Terrace |
| Raidy TBC (70) | Karazhan, Gruul's Lair, Magtheridon's Lair, Serpentshrine Cavern, Tempest Keep, Hyjal Summit, Black Temple, Zul'Aman, Sunwell Plateau |
| Lochy WotLK (69-80) | Utgarde Keep, Nexus, Azjol-Nerub, Ahn'kahet, Drak'Tharon Keep, Violet Hold, Gundrak, Halls of Stone, Halls of Lightning, Oculus, Utgarde Pinnacle, Culling of Stratholme, Trial of the Champion, Forge of Souls, Pit of Saron, Halls of Reflection |
| Raidy WotLK (80) | Naxxramas, Obsidian Sanctum, Eye of Eternity, Vault of Archavon, Onyxia's Lair, Ulduar, Trial of the Crusader, Icecrown Citadel, Ruby Sanctum |

W lochach addon też sam wybiera instancję i bossa, ale mapy domyślnie nie otwiera (opcja
„Otwieraj mini mapę w lochach 5-osobowych”).

**Schematy map Classic i TBC.** Klient 3.3.5a nie ma map lochów i raidów z Classic i TBC i nie podaje
w nich pozycji gracza. Dla tych 55 instancji addon rysuje własny schemat. Od wersji 1.6.0 powstaje
on z prawdziwych współrzędnych bossów, mobów i wejść (dane serwera AzerothCore 3.3.5a), więc układ sal i korytarzy
odpowiada instancji, ale ściany są przybliżone, a piętra rysowane jedno na drugim. Widać na nim korytarze, wejście
(zielone kółko), bossów z numerami i nazwami (zabici na szaro, wybrany ze złotą czaszką) i kropkowaną drogę.
**Odcinek do wybranego bossa jest żółty.** Na schemacie nie ma strzałki
gracza, ale działają pinezki, zoom, kliknięcie bossa i udostępnianie mapy grupie. W środku instancji
schemat pokazuje tę, w której jesteś. Wyjątek to skrzydła z jedną nazwą strefy (Scarlet Monastery,
Dire Maul, Blackrock Spire): skrzydło wybierzesz w przewodniku. Poza instancją schemat pokazuje
instancję wybraną w przewodniku. Pozycję bossa poprawisz prawym klikiem („ustaw pozycję bossa tutaj”).

---

## 3. Mini mapa

```
┌────────────────────────────────────────────┐
│ 3/12 Gunship Battle   0:42  < >  K ! ? x   │  ← nagłówek
│ ┌────────────────────────────────────────┐ │
│ │   mapa instancji (aktualne piętro)     │ │
│ │   ▲ Ty   • raid   ☠ wybrany boss       │ │
│ │   ● 1,2,3 inni bossowie   ★ pinezki    │ │
│ └────────────────────────────────────────┘ │
│ • kluczowe punkty / notatki roli           │  ← podpowiedzi
└────────────────────────────────────────────┘
```

**Nagłówek**
- `3/12 Nazwa` – numer i nazwa wybranego bossa (✓ = zabity w tym ID).
- Czas na czerwono to czas trwania walki, na zielono odliczanie do pulla.
- `<` `>` – poprzedni / następny boss.
- `K` – tryb podpowiedzi pod mapą: **K** kluczowe punkty → **T** tank → **H** healer → **D** DPS → **L** lider
  (prawy klik cofa).
- `!` – wyślij kluczowe punkty na czat (prawy klik: pierwszy punkt jako raid warning).
- `?` – otwórz przewodnik, `x` – zamknij mapę.
- Przeciągnij nagłówek, żeby przesunąć okno. Prawy klik na nagłówku otwiera menu.

**Mapa**
| Akcja | Efekt |
|---|---|
| Kółko myszy | zoom 1×–4× (mapa podąża za Tobą) |
| Najechanie kursorem | podpowiedź: gracz / boss / pinezka |
| Klik na znaczniku bossa | wybiera tego bossa |
| **Shift + klik** | dodaje pinezkę z notatką (np. „heal stack”) |
| **Ctrl + klik** | usuwa najbliższą pinezkę |
| Prawy klik | menu (pozycja bossa, ikona pinezki, udostępnij mapę, blokada, zoom, pomoc) |
| Uchwyt w prawym dolnym rogu | zmiana rozmiaru |

**Obracanie schematu** (od wersji 1.3.1, domyślnie włączone). Dotyczy tylko
schematów starych instancji (Classic i TBC), w których klient nie podaje pozycji gracza. Zwykłe mapy
z gry (np. WotLK) się nie obracają.
- Kierunek, w którym patrzy postać przy wejściu do instancji, to **kierunek zero**: schemat wygląda wtedy normalnie.
- Gdy postać się obraca, schemat obraca się razem z nią.
- Przy obracaniu okno jest kwadratowe, żeby cały schemat mieścił się pod każdym kątem.
- Kierunek wejścia jest zapisany w schemacie, więc `/reload` ani obrót przy wchodzeniu niczego nie psują.
- Zero ustawisz też ręcznie: menu pod prawym klikiem → „Ustaw obecny kierunek jako zero” albo `/rc north`.
- Wyłączysz obracanie w menu pod prawym klikiem albo w opcjach.

**Droga po instancji** (od wersji 1.4.0). Przyciski **Droga PL** i **Route EN** w lewym dolnym rogu mapy
wysyłają drużynie najszybszą drogę po instancji, po polsku albo po angielsku. Te same przyciski są na dole
przewodnika, w menu pod prawym klikiem i jako komendy `/rc route pl` oraz `/rc route en`.
- Droga idzie zawsze na `/p`, niezależnie od ustawionego kanału. W raidzie widzi ją tylko Twoja podgrupa.
- W instancji wysyłana jest droga po tej instancji, a poza nią po instancji wybranej w przewodniku.
- Bez drużyny drogę widzisz tylko Ty. Tę samą drogę wyślesz ponownie po 10 sekundach.
- Treść przeczytasz wcześniej w przewodniku, w przeglądzie instancji.
- Od wersji 1.5.0 trasa prowadzi krok po kroku: którym korytarzem iść, po czym poznać drogę i którego bossa tam zabić.
- Po wybraniu bossa jego **Dojście** widać w przewodniku (zakładka z taktyką) i pod mapką.

**Znaczniki bossów** zapisują się same. Addon zapamiętuje Twoją pozycję, gdy zaczynasz walkę
z bossem, i poprawia ją po zabiciu. Przy pierwszym wejściu do raidu mapa jest więc pusta i
wypełnia się po kolejnych bossach. Ręcznie ustawisz pozycję z menu pod prawym klikiem:
„Ustaw tutaj pozycję” albo „na mojej pozycji”. Ręcznie ustawionych pozycji addon już nie nadpisuje.

---

## 4. Przewodnik

Po lewej jest lista bossów wybranej instancji. Instancję zmienisz przyciskiem nad listą: menu jest
podzielone na kategorie (lochy / raidy z Classic, TBC i WotLK), obok nazwy widać zakres poziomów,
a zielona gwiazdka oznacza instancję, w której jesteś. Długą listę bossów przewiniesz kółkiem myszy.
W lochach zakładka Role pokazuje notatki tylko tam, gdzie boss ich naprawdę wymaga.
- Lewy klik na bossie go wybiera, prawy przełącza oznaczenie „zabity / żywy”.
- **Przegląd instancji** (na górze listy) pokazuje opis raidu, rady dla lidera, ciekawostki i statystyki wszystkich bossów.

**Zakładki**
| Zakładka | Zawartość |
|---|---|
| Taktyka | kluczowe punkty, heroic / hard mode, rady dla lidera |
| Role | osobno tank, healer, DPS |
| Lider | przydziały i ustawienie, aktualny skład grupy (klasy, martwi, offline), ogólne rady |
| Ciekawostki | fakty o bossie i instancji (lore, osiągnięcia, historia) |
| Statystyki | zabicia, wipe'y, rekord i ostatni czas, zgony z ostatniej walki |

**Pasek narzędzi (dół okna)**
| Przycisk | Lewy klik | Prawy klik |
|---|---|---|
| Ogłoś taktykę | kluczowe punkty na czat | raid warning (w zakładce Role: notatki tank/heal/dps) |
| Raid Warning | najważniejszy punkt jako /rw | – |
| Ciekawostka | losowa ciekawostka na czat | – |
| Kanał | zmiana kanału ogłoszeń | wstecz |
| Pull 10s | odliczanie: /rw „Pull za 10 sek!”, potem 5…1 na raid i „PULL!” | anuluj |
| Ready check | ready check (lider/assist) | – |
| Buffy | lista brakujących buffów u Ciebie | raport na czat raidu |
| Zgony | pierwsze zgony z ostatniej walki | raport na czat raidu |
| Ikony ☠ ✖ ■ … | ikona raidowa na Twój target (X usuwa) | – |

**Kanał „Auto”** wysyła na raid, a gdy go nie ma, na party. Poza grupą wiadomość widzisz tylko Ty.
Raid warning wymaga lidera albo assista, inaczej wiadomość idzie zwykłym czatem raidu.

**Sprawdzanie buffów** obejmuje tylko buffy, które ktoś w raidzie może dać: Fortitude (kapłan),
Mark of the Wild (druid), Kings (paladyn), Intellect (mag). Do tego flask i jedzenie (Well Fed).
Nazwy biorą się z ID czarów, więc działa to na każdym języku klienta.

---

## 5. Automatyka i statystyki

- **Wykrywanie instancji:** po nazwie strefy, a gdy jej nie ma na liście, po pliku mapy (np. `IcecrownCitadel`).
  Kilka instancji ma wspólną nazwę strefy: skrzydła Scarlet Monastery, Dire Maul oraz Lower/Upper
  Blackrock Spire. Wtedy addon zostawia skrzydło wybrane ręcznie, a po zaznaczeniu bossa z innego
  skrzydła sam się przełącza.
- **Wykrywanie bossa:** po targecie, ramkach bossów i combat logu (ID NPC), także gdy targetuje go ktoś inny.
- **Walka:** start, gdy boss pojawi się w walce. Kill, gdy boss zginie (przy radach, np. Four Horsemen,
  muszą zginąć wszyscy). Wipe, gdy cały raid wyjdzie z walki, a boss żyje.
- **Bossowie, którzy się poddają** (Hodir, Thorim, Freya, Mimiron, Algalon, Valithria, Gunship,
  Faction Champions): addon liczy kill, jeśli po walce żyje co najmniej połowa raidu. W razie pomyłki
  popraw to prawym klikiem na liście bossów.
- **Log zgonów:** kto zginął, kiedy i od czego (ostatni otrzymany cios).
- **Oznaczenia zabitych** dotyczą postaci. W raidach znikają same po 7 dniach. W lochach (bez cotygodniowego
  ID) addon zaczyna nowy przebieg, gdy wejdziesz ponownie po ponad godzinie od ostatniego zabicia albo
  gdy wszystkie bossy były już zabite. Ręcznie wyczyścisz je przez `/rc reset`.
- Statystyki (zabicia, wipe'y, rekordy) są wspólne dla wszystkich Twoich postaci.

---

## 6. Synchronizacja z raidem

Gracze, którzy też mają RaidCompass, dostają od lidera lub assista:
- **wybór bossa** – gdy lider kliknie bossa, wszystkim przełącza się mapa i podpowiedzi;
- **pinezki** – dodane przez lidera/assista pojawiają się u wszystkich;
- **całą mapę** – opcja „Udostępnij mapę raidowi” wysyła pinezki i pozycje bossów z aktualnego piętra.

Polecenia od zwykłych członków raidu są ignorowane. Obie strony synchronizacji można wyłączyć w opcjach.

---

## 7. Jak prowadzić raid z RaidCompass (przykład)

1. Przed raidem: `/rc`, wybierz raid i przeczytaj **Przegląd instancji** (kolejność, trash, rady).
2. Przed bossem:
   - zakładka **Lider**: przydziel tanki i healerów i sprawdź skład;
   - **Buffy** prawym klikiem wyślą raidowi listę braków;
   - **Ogłoś taktykę** wyśle kluczowe punkty na czat raidu;
   - Shift+klik na mapie: postaw pinezki („tanki tu”, „rangedzi tu”) i **Udostępnij mapę**.
3. **Ready check**, potem **Pull 10s**.
4. W trakcie walki trzymaj otwartą mini mapę: widać czas walki, ustawienie raidu i podpowiedzi.
5. Po wipe: **Zgony** prawym klikiem pokażą raidowi, kto padł pierwszy i od czego.
6. Po killu addon pokaże czas (i ewentualny rekord), a po 3 sekundach sam przełączy się na następnego bossa.

---

## 8. Opcje

| Opcja | Domyślnie |
|---|---|
| Automatyczny wybór raidu i bossa | wł. |
| Otwieraj mini mapę po wejściu do raidu | wł. |
| Otwieraj mini mapę w lochach 5-osobowych | wył. |
| Podążaj za wyborem lidera / wysyłaj mój wybór | wł. / wł. |
| Prefiks `[RaidCompass]` w ogłoszeniach | wł. |
| Usuń polskie znaki | wył. |
| Blokada mapy, raid na mapie, podpowiedzi pod mapą | wył. / wł. / wł. |
| Obracaj schematy (stare instancje) z postacią | wł. |
| Szerokość, skala i przezroczystość mapy | 280 / 1.0 / 1.0 |
| Czas pulla | 10 s |

---

## 9. Problemy i rozwiązania

| Problem | Rozwiązanie |
|---|---|
| Zamiast polskich liter są puste miejsca | Opcje → „Usuń polskie znaki” |
| Mapa pokazuje „Brak mapy” | ta strefa nie ma ani mapy w kliencie, ani schematu w addonie |
| Schemat nie zgadza się z instancją | schematy są przybliżone. Przesuń bossa prawym klikiem i daj znać, co poprawić |
| Addon wybrał złe skrzydło (SM, Dire Maul, BRS) | wybierz skrzydło w menu albo zaznacz bossa z tego skrzydła |
| W instancji widać mapę miasta, z którego się teleportowałeś | poprawione w 1.3.2. Jeśli wróci, wyślij zrzut |
| Mapa skacze albo pokazuje złe piętro | inny addon (np. Carbonite) zmienia mapę świata. Zamknij i otwórz dużą mapę (M) |
| Schemat jest obrócony „krzywo” | zero to kierunek z wejścia. Stań przodem tam, gdzie chcesz mieć górę schematu, i wpisz `/rc north` |
| Zły boss oznaczony jako zabity | prawy klik na bossie w przewodniku albo `/rc reset` |
| Okno uciekło poza ekran | `/rc resetpos` |
| Raid warning nie działa | musisz być liderem albo assistem |
| Lua error | włącz `/console scriptErrors 1`, zrób zrzut i dodaj go do zgłoszenia |
