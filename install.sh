#!/usr/bin/env bash
# Installeert het 'update'-commando.
# Gebruik: curl -fsSL https://raw.githubusercontent.com/KimpiegamesYT1/fedora-update/main/install.sh | bash
set -euo pipefail

RAW="https://raw.githubusercontent.com/KimpiegamesYT1/fedora-update/main"
BIN="$HOME/.local/bin"

say() { printf '  \e[36m›\e[0m %s\n' "$1"; }

printf '\n  \e[1mupdate installeren\e[0m\n\n'

# 1. Benodigde programma's (jq is nodig voor de ArtCraft-stap)
missing=()
for c in curl jq; do command -v "$c" >/dev/null 2>&1 || missing+=("$c"); done
if ((${#missing[@]})); then
    if command -v dnf >/dev/null 2>&1; then
        say "Installeren: ${missing[*]}"
        sudo dnf install -y "${missing[@]}" </dev/tty
    else
        say "Let op: installeer zelf nog: ${missing[*]}"
    fi
fi

# 2. Script neerzetten
mkdir -p "$BIN"
curl -fsSL "$RAW/update" -o "$BIN/update.new"
chmod +x "$BIN/update.new"
mv "$BIN/update.new" "$BIN/update"
say "Geïnstalleerd in $BIN/update"

# 3. Oude 'update'-alias weghalen, die zou het script overschaduwen
for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
    [[ -f $rc ]] || continue
    if grep -qE '^[[:space:]]*alias update=' "$rc"; then
        cp "$rc" "$rc.bak-update"
        sed -i -E '/^[[:space:]]*alias update=/d' "$rc"
        say "Oude 'alias update' verwijderd uit $rc (kopie: $rc.bak-update)"
    fi
done

# 4. Zorgen dat ~/.local/bin in PATH staat
case ":$PATH:" in
    *":$BIN:"*) ;;
    *)
        if ! grep -qs '\.local/bin' "$HOME/.bashrc"; then
            printf '\n# toegevoegd door update-installatie\nexport PATH="$HOME/.local/bin:$PATH"\n' >>"$HOME/.bashrc"
            say "$BIN toegevoegd aan PATH in ~/.bashrc"
        fi
        ;;
esac

printf '\n  \e[32m✔ Klaar.\e[0m Open een nieuwe terminal en typ: \e[1mupdate\e[0m\n\n'
