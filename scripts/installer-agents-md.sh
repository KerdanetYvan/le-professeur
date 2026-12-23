#!/usr/bin/env bash
# Installe le Professeur dans un projet, pour une IA qui lit AGENTS.md.
#
#   scripts/installer-agents-md.sh <dossier-du-projet>
#
# - copie les instructions complètes dans <projet>/.professeur-mentor/ ;
# - ajoute (ou met à jour) le court bloc « Professeur » dans <projet>/AGENTS.md,
#   sans toucher au reste du fichier. Relancer le script met simplement à jour.

set -euo pipefail

racine="$(cd "$(dirname "$0")/.." && pwd)"
source_dir="$racine/agents-md"
debut='<!-- professeur:debut -->'
fin='<!-- professeur:fin -->'

if [ $# -ne 1 ] || [ ! -d "$1" ]; then
  echo "Usage : $0 <dossier-du-projet>" >&2
  exit 2
fi
if [ ! -f "$source_dir/AGENTS.md" ]; then
  echo "Fichiers générés absents : lance d'abord scripts/generer.sh" >&2
  exit 1
fi
projet="$(cd "$1" && pwd)"
dest="$projet/.professeur-mentor"

# On ne remplace que notre propre dossier : jamais un dossier du même nom qui ne serait pas le nôtre.
if [ -e "$dest" ] && [ ! -f "$dest/routeur.md" ]; then
  echo "$dest existe déjà et n'est pas une installation du Professeur : rien n'a été modifié." >&2
  exit 1
fi
rm -rf "$dest"
cp -R "$source_dir/professeur-mentor" "$dest"

agents="$projet/AGENTS.md"
bloc="$(tr -d '\r' < "$source_dir/AGENTS.md")"
if [ ! -f "$agents" ]; then
  printf '%s\n' "$bloc" > "$agents"
  echo "AGENTS.md créé."
elif grep -qF "$debut" "$agents"; then
  # Remplace l'ancien bloc, du marqueur de début au marqueur de fin.
  awk -v debut="$debut" -v fin="$fin" -v bloc="$bloc" '
    index($0, debut) { print bloc; sauter = 1; next }
    sauter && index($0, fin) { sauter = 0; next }
    !sauter { print }
  ' "$agents" > "$agents.tmp"
  mv "$agents.tmp" "$agents"
  echo "Bloc Professeur mis à jour dans AGENTS.md."
else
  printf '\n%s\n' "$bloc" >> "$agents"
  echo "Bloc Professeur ajouté à la fin de AGENTS.md."
fi
echo "Instructions installées dans .professeur-mentor/."
