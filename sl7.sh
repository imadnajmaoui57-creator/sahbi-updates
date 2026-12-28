#!/bin/bash
# Enlève la marque « carte en panne » posée à tort, rouvre Sahbi et vérifie qu'il prend la grande IA sur la carte.
D=""; for d in "$HOME/Documents/Sahbi AI" "$HOME/Applications/Sahbi AI"; do [ -d "$d/modele" ] && D="$d" && break; done
[ -n "$D" ] || { echo "Ma l9itch Sahbi f had l Mac."; exit 1; }
echo "Kansedd Sahbi..."; pkill -f "Sahbi AI.app/Contents/MacOS/Sahbi AI"; sleep 5; pkill -f "sahbi/server.mjs"; pkill -f "moteur/llama-server"; sleep 1
F="$D/donnees/reglages.json"; [ -f "$F" ] && { cp "$F" "$F.9dim"; "$D/moteur/node" -e 'const fs=require("fs"),f=process.argv[1],r=JSON.parse(fs.readFileSync(f,"utf8"));delete r.carteKo;fs.writeFileSync(f+".tmp",JSON.stringify(r));fs.renameSync(f+".tmp",f)' "$F" || { cp "$F.9dim" "$F"; echo "KO reglages"; exit 1; }; }
echo "Kan7ell Sahbi..."; open "$D/Sahbi AI.app"; sleep 25; P=$(ps -Ao command | grep "[l]lama-server" | grep gemma)
if echo "$P" | grep -q E4B && ! echo "$P" | grep -q -- "-dev none"; then echo "SAFI: l IA lkbira khddama f l carte. Jerreb."; else echo "MAZAL, sewwer had lfenetre:"; echo "$P" | cut -c1-600; fi
