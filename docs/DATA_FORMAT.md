# RaidCompass – format danych raidów

Każdy raid to jeden plik `RaidCompass/Data/<Nazwa>.lua`, ładowany w `RaidCompass.toc`
**po** `Core.lua`. Plik wywołuje `RaidCompass:RegisterInstance{...}`.

```lua
local RC = RaidCompass
RC:RegisterInstance({
  key   = "ONY",                 -- unikalny klucz instancji (WIELKIE LITERY)
  order = 5,                     -- kolejność na liście (w obrębie kategorii)
  cat   = "wotlk_r",             -- kategoria: classic_d, classic_r, tbc_d, tbc_r, wotlk_d, wotlk_r
                                 -- (_d = loch 5-osobowy, _r = raid)
  level = "80",                  -- zakres poziomów jako tekst, np. "15-21" (pokazywany w menu)
  maps  = { "OnyxiasLair" },     -- nazwy plików mapy z GetMapInfo() (porównanie bez wielkości liter)
  zones = { "Onyxia's Lair" },   -- nazwy stref z GetRealZoneText() (enUS), opcjonalnie inne języki
  en = {
    name   = "Onyxia's Lair",
    info   = "Krótki opis: rozmiar, gdzie wejście, ile bossów.",
    tips   = { "Ogólna rada dla lidera", ... },     -- 2-6 pozycji
    trivia = { "Ciekawostka o instancji", ... },    -- 3-6 pozycji
  },
  pl = { ...te same pola po polsku... },
  bosses = {
    {
      key     = "onyxia",          -- unikalny w obrębie instancji, małe litery
      npc     = { 10184 },         -- ID NPC do wykrywania bossa (target / combat log)
      kill    = { 10184 },         -- opcjonalne: ID NPC, których śmierć = zabicie bossa (domyślnie npc)
                                   -- pusta tabela {} = boss się poddaje, zaliczenie ręczne
      killAll = false,             -- opcjonalne: true gdy muszą zginąć wszystkie NPC z `kill`
      en = {
        name  = "Onyxia",
        keys  = { "...", ... },    -- 3-6 krótkich punktów (<=200 znaków, bez '|' i bez nowych linii)
                                   -- wysyłane na czat raidu i pokazywane pod mapką
        tank  = "...",             -- może zawierać \n
        heal  = "...",
        dps   = "...",
        lead  = "...",             -- rady dla lidera: przydziały, ustawienie, skład
        hard  = "...",             -- opcjonalne: tryb heroic / hard mode
        trivia = { "..." },        -- opcjonalne: ciekawostki o bossie
      },
      pl = { ... },
    },
  },
})
```

**Lochy 5-osobowe (`cat` kończy się na `_d`):** `keys` mogą mieć 2-6 punktów, a pola
`tank`, `heal`, `dps` są opcjonalne (`lead` i `name` są wymagane). Rady piszemy z myślą o
osobie prowadzącej grupę w czasie levelowania.

**Mapy:** klasyczne i TBC lochy w 3.3.5a zwykle nie mają mapy świata (`GetMapInfo` nic nie daje),
wtedy wykrywanie idzie po `zones`. Addon sprawdza najpierw nazwę strefy, potem plik mapy.

Walidacja: `lua tools/validate.lua` (sprawdza składnię i wymagane pola), albo dla wybranych plików:
`lua tools/validate.lua Data/TBC/Karazhan.lua`.

## Schematy map (instancje bez mapy w kliencie)

Klient 3.3.5a nie ma map lochów i raidów z Classic i TBC. Dla nich addon rysuje własny schemat z pliku
`RaidCompass/Layouts/Schematics.lua`. **Plik jest generowany, nie edytuj go ręcznie.** Tworzy go
`tools/schematics/build.sh` z danych serwera AzerothCore 3.3.5a (pozycje mobów, bossów, trasy patroli, drzwi, wejścia).

```lua
RC:RegisterLayout("ZF", {
  facing = 6.090,   -- w którą stronę patrzy gracz po wejściu (radiany), ta strona jest na górze schematu
  radius = 340,     -- promień koła, w którym mieści się schemat (okno przy obracaniu)
  dot = 16.0,       -- promień kółek podłogi
  nodes = { entrance = { x = 0.7, y = 0.9, kind = "entrance" }, theka = { x = 0.6, y = 0.2, boss = "theka" } }, -- 0..1
  route = { theka = { x, y, x, y, ... } },   -- odcinek drogi do danego bossa, piksele płótna 1002x668
  floor = { x, y, ... },                     -- środki kółek, z których składają się korytarze i sale
})
```

Poprawki: `tools/schematics/fix.json` (`link` łączy dwa miejsca, `cut` przecina fałszywe przejście, współrzędne świata gry),
pozycje bossów przyzywanych przez skrypt: `FIX` w `gen.py`. Podgląd PNG: `tools/schematics/build.sh preview`.

## Drogi po instancjach

`RaidCompass/Routes.lua`: `R("KLUCZ", { kroki po polsku }, { kroki po angielsku })`. Każda instancja musi mieć
drogę w obu językach, 3–10 kroków i tyle samo w PL i EN. Jeden krok to jedna linia czatu: maksymalnie 240 bajtów
(polskie litery liczą się podwójnie), bez `|` i nowych linii. Sprawdza to `lua tools/validate.lua`.

Każdy boss musi być nazwany w którymś angielskim kroku, bo po tej nazwie addon znajduje „Dojście” do bossa
(`RC:BossRoute`). Pilnuje tego `lua tools/test_addon.lua`.
Gdy nazwa pada wcześniej niż właściwy krok, wskaż go czwartym argumentem: `R("DMW", {...}, {...}, { immolthar = 6 })`.
