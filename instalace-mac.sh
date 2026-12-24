#!/bin/bash
# Nainstaluje nejnovější L3 Code na Macu, nebo opraví instalaci, která se sama neaktualizuje.
# Soubory stažené příkazem macOS před spuštěním neblokuje. Místo Applu je hlídá kontrola podpisu.
# Všechno je ve funkci, aby se nedokončené stažení skriptu nespustilo.
set -euo pipefail

nainstaluj() {
  local app="L3 Code.app"
  local podpis='identifier "cz.lucidmark.l3code" and certificate root = H"ac192f87a69663eaffb9e40b2b4e119402e43d42"'
  local zdroj="${L3CODE_RELEASE_URL:-https://github.com/LucidMark-Agency/l3-code-releases/releases/latest/download}"

  if [ "$(uname -s)" != Darwin ]; then
    echo "Tenhle příkaz je jen pro Mac." >&2
    exit 1
  fi
  local procesor=x64
  if [ "$(sysctl -n hw.optional.arm64 2>/dev/null || true)" = 1 ]; then procesor=arm64; fi

  slozka="$(mktemp -d)"
  trap 'rm -rf "$slozka"' EXIT

  curl -fsSL "$zdroj/latest-mac.yml" -o "$slozka/verze.yml"
  local soubor otisk
  soubor="$(awk -v konec="-$procesor.zip" '$1 == "-" && $2 == "url:" && index($3, konec) { print $3; exit }' "$slozka/verze.yml")"
  otisk="$(awk -v soubor="$soubor" '$2 == "url:" { nas = ($3 == soubor) } nas && $1 == "sha512:" { print $2; exit }' "$slozka/verze.yml")"
  if [ -z "$soubor" ] || [ -z "$otisk" ]; then
    echo "Ve vydání chybí balíček pro tenhle Mac." >&2
    exit 1
  fi

  echo "Stahuji $soubor"
  curl -fL --progress-bar "$zdroj/$soubor" -o "$slozka/balicek.zip"
  if [ "$(openssl dgst -sha512 -binary "$slozka/balicek.zip" | openssl base64 -A)" != "$otisk" ]; then
    echo "Stažený soubor je poškozený, spusťte příkaz znovu." >&2
    exit 1
  fi
  ditto -x -k "$slozka/balicek.zip" "$slozka/nova"
  if ! codesign --verify --deep --strict -R="$podpis" "$slozka/nova/$app"; then
    echo "Aplikace nemá podpis LucidMarku, nic jsem neinstaloval." >&2
    exit 1
  fi

  if pkill -x "L3 Code"; then
    echo "Zavírám běžící L3 Code"
    for _ in $(seq 1 20); do
      pgrep -x "L3 Code" >/dev/null || break
      sleep 0.5
    done
  fi
  if ! rm -rf "/Applications/$app" || ! ditto "$slozka/nova/$app" "/Applications/$app"; then
    echo "macOS nedovolil aplikaci vyměnit. V Nastavení systému, Soukromí a zabezpečení, Správa aplikací povolte Terminál a spusťte příkaz znovu." >&2
    exit 1
  fi
  open "/Applications/$app"
  echo "Hotovo, L3 Code je ve složce Aplikace a dál se aktualizuje sám."
}

nainstaluj
