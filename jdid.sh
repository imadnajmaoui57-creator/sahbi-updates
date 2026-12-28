#!/bin/bash
# Met la dernière version de Sahbi sur un Mac où il est déjà installé. La clé doit être branchée. En cas d'échec, l'ancienne version revient seule.
set -u; U="${SAHBI_URL:-https://raw.githubusercontent.com/imadnajmaoui57-creator/sahbi-updates/main}"; F=mac-01d5591e02.tgz; H=01d5591e02f42d80cf3f4cc2cd8fec4d17c042477f0d24081c4b0cff7942ef73
dire(){ echo; echo "$1"; }; non(){ dire "$1"; exit 1; }
D="${SAHBI_VERS:-}"; [ -n "$D" ] || for d in "$HOME/Applications/Sahbi AI" "$HOME/Documents/Sahbi AI"; do [ -d "$d/sahbi" ] && D="$d" && break; done
[ -n "$D" ] && [ -d "$D/modele" ] || non "Ma l9itch Sahbi f had l Mac. Installih mn la clé b3da."
K="${SAHBI_MIFTAH:-}"; [ -n "$K" ] || for k in /Volumes/*/"Sahbi AI"/miftah.json; do [ -f "$k" ] && K="$k" && break; done
[ -f "$K" ] || non "Dkhel la clé dyal Sahbi w 3awed."
T=$(mktemp -d) || exit 1; trap 'rm -rf "$T"' EXIT
dire "Kanjib nouskha jdida (chi 20 MB)..."; curl -fL --progress-bar -o "$T/s.tgz" "$U/$F" || non "Internet t9et3at. 3awed merra khra. Ma tbeddel walou."
[ "$(shasum -a 256 "$T/s.tgz" | cut -d' ' -f1)" = "$H" ] || non "Lfichier wsel na9es. 3awed merra khra. Ma tbeddel walou."
rm -rf "$D/sahbi.jdid"; mkdir "$D/sahbi.jdid" && tar xzf "$T/s.tgz" -C "$D/sahbi.jdid" || { rm -rf "$D/sahbi.jdid"; non "Ma kafyach lblasa f Mac. Ma tbeddel walou."; }
dire "Kansedd Sahbi w kanbeddel..."
fermer(){ pkill -f "$D/Sahbi AI.app/Contents/MacOS/Sahbi AI" 2>/dev/null; sleep 4; pkill -f "$D/sahbi/server.mjs" 2>/dev/null; pkill -f "$D/moteur/llama-server" 2>/dev/null; sleep 1; }
ouvrir(){ open "$D/Sahbi AI.app"; for i in $(seq 1 60); do P=$(curl -s -m 2 http://127.0.0.1:3320/ || true); [ ${#P} -gt 50000 ] && return 0; sleep 1; done; return 1; }
fermer; rm -rf "$D/sahbi-9dim"; mv "$D/sahbi" "$D/sahbi-9dim" && mv "$D/sahbi.jdid" "$D/sahbi" || { [ -d "$D/sahbi" ] || mv "$D/sahbi-9dim" "$D/sahbi"; non "Ma 9dertch nbeddel. L9dima ba9a."; }
cp "$K" "$D/miftah.json"; xattr -cr "$D/sahbi" 2>/dev/null
if [ -n "${SAHBI_SANS_OUVRIR:-}" ] || ouvrir; then rm -rf "$D/sahbi-9dim"; printf '{"t":"%s"}' "$(cat "$D/sahbi/nouskha.txt")" > "$D/rkkeb.json"; dire "Safi! Sahbi jdid me7loul. Khelli la clé mrekba."
else echo "--- journal"; tail -5 "${TMPDIR:-/tmp}/sahbi-ai.log" 2>/dev/null; printf '%.200s\n' "$P"; fermer; rm -rf "$D/sahbi"; mv "$D/sahbi-9dim" "$D/sahbi"; open "$D/Sahbi AI.app"; non "Ljdida ma t7ellatch, rejje3t l9dima. Sewwer had lfenêtre."; fi
