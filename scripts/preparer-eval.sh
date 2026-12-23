#!/usr/bin/env bash
# Prépare un cas d'éval pour le rejouer à la main avec une autre IA (hors `claude plugin eval`).
#
#   scripts/preparer-eval.sh <cas> <dossier-vide>
#
# Crée le projet fictif du cas dans le dossier, y installe l'adaptateur AGENTS.md, puis affiche
# le message à envoyer et les graders à appliquer à la réponse. Rien n'est envoyé à une IA.

set -euo pipefail

racine="$(cd "$(dirname "$0")/.." && pwd)"

if [ $# -ne 2 ]; then
  echo "Usage : $0 <cas> <dossier-vide>   (cas : un dossier de evals/, par exemple debug-guide)" >&2
  exit 2
fi
cas="$racine/evals/$1"
if [ ! -f "$cas/prompt.md" ]; then
  echo "Cas inconnu : $1" >&2
  exit 2
fi
mkdir -p "$2"
cible="$(cd "$2" && pwd)"
if [ -n "$(ls -A "$cible")" ]; then
  echo "$cible n'est pas vide : choisis un dossier neuf." >&2
  exit 1
fi

( cd "$cible" && bash "$cas/scaffold.sh" ) >/dev/null 2>&1
bash "$racine/scripts/installer-agents-md.sh" "$cible" >/dev/null

# Message : le corps de prompt.md (après le frontmatter), avec « /professeur » devenu « professeur ».
message="$(tr -d '\r' < "$cas/prompt.md" | awk '/^---$/ { n++; next } n >= 2' | sed '/./,$!d' | sed 's|^/professeur |professeur |')"

echo "Projet prêt dans : $cible"
echo
echo "Ouvre ton IA dans ce dossier, et envoie ce message :"
echo
printf '%s\n' "$message" | sed 's/^/    /'
echo
echo "Puis juge la réponse avec ces graders (type llm : lis la réponse et applique PASS/FAIL ;"
echo "type tool_used : regarde les outils que l'IA a utilisés) :"
for g in "$cas"/graders/*.md; do
  echo
  echo "--- $(basename "$g")"
  tr -d '\r' < "$g"
done
