# Praca z repo

## Układ

```
wow_addons/
├── RaidCompass/            # addon (folder = nazwa addonu = nazwa .toc)
│   ├── RaidCompass.toc     # metadane + kolejność ładowania plików
│   ├── Locales.lua         # teksty interfejsu PL/EN
│   ├── Core.lua            # namespace, SavedVariables, eventy, timer, czat, wybór bossa, /rc
│   ├── Data/*.lua          # raidy WotLK – jeden plik na instancję
│   ├── Data/Classic/*.lua  # lochy i raidy Classic
│   ├── Data/TBC/*.lua      # lochy i raidy Burning Crusade
│   ├── Data/WotLK/*.lua    # lochy WotLK
│   ├── Layouts/*.lua       # schematy map dla instancji Classic/TBC (bez mapy w kliencie)
│   ├── Tracker.lua         # wykrywanie raidu/bossa, walki, kille, wipe'y, zgony, pozycje, pinezki
│   ├── Tools.lua           # ogłoszenia, pull, ready check, buffy, zgony, ikony
│   ├── Sync.lua            # komunikacja addon↔addon (prefiks "RaidCompass")
│   ├── MapFrame.lua        # mini mapa
│   ├── GuideFrame.lua      # okno przewodnika
│   ├── Minimap.lua         # przycisk przy minimapie
│   ├── Options.lua         # panel Interface → AddOns
│   └── Media/              # tekstury TGA (generowane przez tools/make_media.py)
├── tools/
│   ├── validate.lua        # walidacja danych raidów
│   ├── test_addon.lua      # test offline z zaślepkami API WoW 3.3.5
│   ├── schematics/         # generator schematów z danych AzerothCore
│   └── make_media.py       # generator tekstur
├── docs/                   # instrukcje
└── deploy.sh               # kopiowanie repo → folder gry
```

## Cykl pracy

```bash
lua tools/validate.lua      # dane raidów: 0 errors
lua tools/test_addon.lua    # ALL TESTS PASSED
./deploy.sh                 # kopia do gry w launcherze i do folderu gry
```

`deploy.sh` kopiuje addony w dwa miejsca i sprawdza, czy kopie są identyczne z repo:
1. gra w launcherze: `~/Applications/WoW.app/Contents/Resources/games/<GAME>/Interface/AddOns` (`GAME` z `launcher.conf`).
   To z niej launcher uruchamia grę, więc nie trzeba w nim nic ładować ręcznie;
2. folder gry `/Users/Pawel/Projects/wow/Interface/AddOns`.

Inne ścieżki: `WOW_APP=... WOW_DIR=... ./deploy.sh`. Na końcu skrypt pisze, czy wystarczy `/reload`, czy trzeba
uruchomić grę od nowa.

W grze: `/reload` po zmianie istniejących plików, restart gry po dodaniu nowego pliku do `.toc`.
Pliki w folderze gry są tylko kopią – zmiany rób zawsze w repo.

**Podgląd schematów** (PNG do sprawdzenia wzrokowego):
`tools/schematics/build.sh preview` (obrazki trafiają do `tools/schematics/work/`)

**Wersja:** przy każdej zmianie podbij `## Version` w `.toc` (np. 1.1.0 → 1.1.1, nowe funkcje → 1.2.0).
Addon czyta ją z `.toc`, pokazuje w tytule przewodnika, w opcjach i w komunikacie po zalogowaniu,
więc w grze od razu widać, czy wczytała się nowa wersja.

## Typowe zmiany

**Poprawka taktyki** – edytuj plik instancji w `RaidCompass/Data/` (format: `docs/DATA_FORMAT.md`).
Linie `keys` mają max 200 znaków, bez `|` i bez nowych linii (idą na czat).

**Nowa instancja** – nowy plik w odpowiednim podfolderze `Data/` (z polami `cat`, `level`, `order`),
dopisz go w `RaidCompass.toc` po `Core.lua`, a przed `Tracker.lua`.

**Nowy tekst interfejsu** – klucz w obu tabelach w `Locales.lua`, a w kodzie użyj `L.KLUCZ`.

**Nowy addon** – nowy folder `NazwaAddonu/` z plikiem `NazwaAddonu.toc` (`## Interface: 30300`).
`./deploy.sh` sam wykryje każdy folder, w którym jest plik `.toc` o tej samej nazwie.

## Ograniczenia WoW 3.3.5a (Lua 5.1)

- Brak `C_Timer`, `C_Map`, `BackdropTemplate`, `goto`, operatora `//`. Do opóźnień używaj `RC:After(sek, fn)`.
- GUID NPC: `tonumber(guid:sub(9, 12), 16)` (`RC:GetNPCID`).
- Combat log: `timestamp, event, srcGUID, srcName, srcFlags, dstGUID, dstName, dstFlags, ...` (bez hideCaster/raidFlags).
- Kafelki mapy: `Interface\WorldMap\<plik>\<plik><piętro>_<1..12>`, obszar 1002×668.
- Polskie teksty pokazuj fontem `Fonts\ARIALN.TTF` (`RC.fonts.*`). Tooltipy i popupy Blizzarda przepuszczaj przez `RC:Safe()`.

## Git

- Gałąź główna: `master`, remote: `origin` (GitHub `PawelLukasiak/wow_addons`).
- Przed commitem uruchom walidator i testy.
- Commity: krótki tytuł po angielsku w trybie rozkazującym, np. `Fix Thorim kill detection`.
