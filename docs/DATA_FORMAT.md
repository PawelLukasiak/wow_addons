# RaidCompass – format danych raidów

Każdy raid to jeden plik `RaidCompass/Data/<Nazwa>.lua`, ładowany w `RaidCompass.toc`
**po** `Core.lua`. Plik wywołuje `RaidCompass:RegisterInstance{...}`.

```lua
local RC = RaidCompass
RC:RegisterInstance({
  key   = "ONY",                 -- unikalny klucz instancji (WIELKIE LITERY)
  order = 5,                     -- kolejność na liście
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

Walidacja: `lua tools/validate.lua` (sprawdza składnię i wymagane pola).
