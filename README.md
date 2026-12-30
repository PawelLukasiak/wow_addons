# wow_addons

Addony do World of Warcraft 3.3.5a (WotLK). Repo jest źródłem; do gry kopiujemy skryptem:

```bash
./deploy.sh              # wszystkie addony
./deploy.sh RaidCompass  # jeden addon
```

Skrypt kopiuje addony do gry w launcherze (`~/Applications/WoW.app`, inny: `WOW_APP=...`) i do folderu
`/Users/Pawel/Projects/wow` (inny: `WOW_DIR=...`). W launcherze nie trzeba nic ładować ręcznie.

## RaidCompass

Pomocnik lidera raidów i lochów, PL/EN. Obejmuje **wszystkie instancje WoW 3.3.5a** (80 instancji, 448 bossów):
- Classic: 25 lochów (Ragefire Chasm → Stratholme) i 5 raidów (MC, BWL, ZG, AQ20, AQ40)
- Burning Crusade: 16 lochów i 9 raidów (Karazhan → Sunwell Plateau)
- Wrath of the Lich King: 16 lochów i 9 raidów (Naxxramas → Ruby Sanctum)

**Mini mapa** (`/rc map`, prawy klik na przycisku przy minimapie)
- mapa instancji z piętrami, strzałka gracza, kropki raidu w kolorach klas
- schematy 55 instancji Classic i TBC, które w kliencie 3.3.5a nie mają map, narysowane z prawdziwych współrzędnych (AzerothCore)
- znaczniki bossów: pozycja zapisuje się sama przy walce/zabiciu, można ją też ustawić ręcznie (prawy klik)
- pinezki z notatką (Shift+klik, Ctrl+klik usuwa), ikony raidowe, udostępnianie mapy raidowi
- schematy starych instancji obracają się razem z postacią: kierunek przy wejściu to zero (`/rc north` ustawia je ręcznie)
- zoom kółkiem myszy (podąża za graczem), zmiana rozmiaru uchwytem w rogu
- przyciski „Droga PL” i „Route EN”: droga krok po kroku po każdej z 80 instancji, wysyłana na `/p`
- „Dojście” do wybranego bossa w przewodniku i pod mapką
- pod mapą podpowiedzi: K = kluczowe punkty, T/H/D = tank/heal/dps, L = lider
- licznik czasu walki i odliczanie pulla w nagłówku

**Przewodnik** (`/rc`, lewy klik na przycisku przy minimapie)
- zakładki: Taktyka, Role, Lider (skład grupy), Ciekawostki, Statystyki
- przegląd instancji: opis, rady dla lidera, ciekawostki
- narzędzia: ogłoszenie taktyki na czat, raid warning, ciekawostka, pull timer,
  ready check, sprawdzanie buffów (lokalnie / na raid), log pierwszych zgonów z przyczyną,
  ikony raidowe na target, wybór kanału

**Automatyka**
- wykrywanie instancji (strefa / plik mapy) i bossa (target, combat log, ramki bossów)
- licznik zabić, wipe'ów, rekordowy czas, oznaczanie zabitych w tym ID (raidy: reset po 7 dniach,
  lochy: nowy przebieg po godzinie przerwy)
- synchronizacja z innymi graczami z addonem: wybór bossa lidera, pinezki, pozycje bossów

Komendy: `/rc help`. Opcje: Interface → AddOns → RaidCompass.

📖 **Pełna instrukcja:** [docs/RaidCompass_INSTRUKCJA.md](docs/RaidCompass_INSTRUKCJA.md)

## PartyBlacklist

Czarna lista graczy, PL/EN. Gdy ktoś z listy trafi do twojej grupy (albo ty do jego), addon krzyczy na `/p`
z nickiem i powodem, a tobie pokazuje ostrzeżenie na środku ekranu z dźwiękiem.

- `/bl` – okno z listą: dodawanie, edycja (klik w wiersz), usuwanie, opcje
- `/bl add Nick [powód]`, `/bl cel [powód]` (zaznaczony gracz), `/bl del Nick`, `/bl list`
- `/bl test` – podgląd wiadomości, `/bl shout` – krzyczenie wł./wył., `/bl reason` – powód wł./wył.
- krzyczy raz na wspólną grupę; w raidzie i na BG ostrzeżenie widzisz tylko ty
- lista jest wspólna dla wszystkich postaci na koncie

### Rozwój

Struktura repo, cykl pracy i ograniczenia API 3.3.5: [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md)

- `lua tools/validate.lua` – sprawdza dane raidów (format: `docs/DATA_FORMAT.md`)
- `lua tools/test_addon.lua` – test offline z zaślepkami API WoW 3.3.5 (ładowanie, UI, walka, pull, sync)
- `lua tools/test_blacklist.lua` – test offline addonu PartyBlacklist
- `python3 tools/make_media.py` – generuje tekstury w `RaidCompass/Media`
