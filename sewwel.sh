#!/bin/bash
D=""; for d in "$HOME/Applications/Sahbi AI" "$HOME/Documents/Sahbi AI"; do [ -d "$d/modele" ] && D="$d" && break; done
[ -n "$D" ] || { echo "Ma l9itch Sahbi f had l Mac."; exit 1; }
pgrep -f "Sahbi AI.app/Contents/MacOS/Sahbi AI" >/dev/null || open "$D/Sahbi AI.app"; T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
curl -fsSL -o "$T/s.mjs" https://raw.githubusercontent.com/imadnajmaoui57-creator/sahbi-updates/main/sewwel.mjs && "$D/moteur/node" "$T/s.mjs" "$D"
