# wow_addons

Addony do World of Warcraft 3.3.5a (WotLK). Repo jest źródłem; do gry kopiujemy skryptem:

```bash
./deploy.sh              # wszystkie addony
./deploy.sh RaidCompass  # jeden addon
```

Domyślny folder gry: `/Users/Pawel/Projects/wow` (inny: `WOW_DIR=/ścieżka ./deploy.sh`).

## RaidCompass

Pomocnik lidera raidu, PL/EN. Raidy: Naxxramas, Obsidian Sanctum, Eye of Eternity,
Vault of Archavon, Onyxia, Ulduar, Trial of the Crusader, Icecrown Citadel, Ruby Sanctum (57 bossów).

**Mini mapa** (`/rc map`, prawy klik na przycisku przy minimapie)
- mapa instancji z piętrami, strzałka gracza, kropki raidu w kolorach klas
- znaczniki bossów: pozycja zapisuje się sama przy walce/zabiciu, można ją też ustawić ręcznie (prawy klik)
- pinezki z notatką (Shift+klik, Ctrl+klik usuwa), ikony raidowe, udostępnianie mapy raidowi
- zoom kółkiem myszy (podąża za graczem), zmiana rozmiaru uchwytem w rogu
- pod mapą podpowiedzi: K = kluczowe punkty, T/H/D = tank/heal/dps, L = lider
- licznik czasu walki i odliczanie pulla w nagłówku

**Przewodnik** (`/rc`, lewy klik na przycisku przy minimapie)
- zakładki: Taktyka, Role, Lider (skład grupy), Ciekawostki, Statystyki
- przegląd instancji: opis, rady dla lidera, ciekawostki
- narzędzia: ogłoszenie taktyki na czat, raid warning, ciekawostka, pull timer,
  ready check, sprawdzanie buffów (lokalnie / na raid), log pierwszych zgonów z przyczyną,
  ikony raidowe na target, wybór kanału

**Automatyka**
- wykrywanie raidu (plik mapy / strefa) i bossa (target, combat log, ramki bossów)
- licznik zabić, wipe'ów, rekordowy czas, oznaczanie zabitych w tym ID (reset po 7 dniach)
- synchronizacja z innymi graczami z addonem: wybór bossa lidera, pinezki, pozycje bossów

Komendy: `/rc help`. Opcje: Interface → AddOns → RaidCompass.

📖 **Pełna instrukcja:** [docs/RaidCompass_INSTRUKCJA.md](docs/RaidCompass_INSTRUKCJA.md)

### Rozwój

Struktura repo, cykl pracy i ograniczenia API 3.3.5: [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md)

- `lua tools/validate.lua` – sprawdza dane raidów (format: `docs/DATA_FORMAT.md`)
- `lua tools/test_addon.lua` – test offline z zaślepkami API WoW 3.3.5 (ładowanie, UI, walka, pull, sync)
- `python3 tools/make_media.py` – generuje tekstury w `RaidCompass/Media`
