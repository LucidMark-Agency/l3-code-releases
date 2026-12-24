# L3 Code

Pracovní aplikace týmu LucidMark pro Windows, Mac a Linux. K přihlášení je potřeba zaměstnanecký účet v portálu [muj.lucidmark.cz](https://muj.lucidmark.cz).

**[Stáhnout nejnovější verzi](https://github.com/LucidMark-Agency/l3-code-releases/releases/latest)**

| Systém         | Soubor                     |
| -------------- | -------------------------- |
| Windows        | `L3-Code-…-x64.exe`        |
| Mac            | [instalace příkazem](#mac) |
| Ubuntu, Debian | `L3-Code-…-amd64.deb`      |
| Ostatní Linux  | `L3-Code-x86_64.AppImage`  |

Ostatní soubory ve vydání slouží automatickým aktualizacím.

## Mac

Otevřete Terminál, vložte tento příkaz a potvrďte klávesou Enter. Aplikaci stáhne, ověří, nainstaluje a otevře. Další verze si už stahuje sama.

```sh
curl -fsSL https://raw.githubusercontent.com/LucidMark-Agency/l3-code-releases/main/instalace-mac.sh | bash
```

Příkazem se instaluje proto, že aplikace nemá placený podpis od Applu a macOS by soubor stažený prohlížečem zablokoval. Skript [instalace-mac.sh](instalace-mac.sh) si můžete přečíst.

Kdo má na Macu verzi 1.0.0, spustí příkaz ještě jednou. Potom se aplikace aktualizuje sama.

## Windows

Při první instalaci se objeví okno SmartScreen. Zvolte „Další informace“ a „Přesto spustit“.

## Původ a licence

L3 Code je neoficiální úprava otevřeného zdrojového kódu [T3 Code](https://github.com/pingdotgg/t3code) pod licencí MIT, jejíž znění je v souboru [LICENSE-T3-Code](LICENSE-T3-Code). Se společností T3 Tools, Inc. není nijak spojená a ta za ni neručí.
