#!/bin/bash
D=""; for d in "$HOME/Documents/Sahbi AI" "$HOME/Applications/Sahbi AI"; do [ -d "$d/modele" ] && D="$d" && break; done
[ -n "$D" ] || { echo "Ma l9itch Sahbi f had l Mac."; exit 1; }
pkill -f "Sahbi AI.app/Contents/MacOS/Sahbi AI"; sleep 4; T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
curl -fsSL -o "$T/c.mjs" https://raw.githubusercontent.com/imadnajmaoui57-creator/sahbi-updates/main/chouf.mjs && "$D/moteur/node" "$T/c.mjs" "$D"
