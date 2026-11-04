#!/usr/bin/env bash
# Hook SessionStart : charge silencieusement le profil et un résumé de la progression
# du projet courant. Ne déclenche aucun mode : l'activation reste /professeur.

dir="${CLAUDE_PROJECT_DIR:-$PWD}/.professeur"
[ -f "$dir/profil.md" ] || exit 0

# Claude Code coupe le contexte injecté au-delà de 10 000 caractères.
limite=9000

sortie="<professeur>
Contexte du plugin Professeur pour ce projet, chargé automatiquement au démarrage.
Il sert uniquement à savoir où en est l'utilisateur quand il tapera /professeur.
N'adopte pas la posture du Professeur et ne lance aucun mode tant qu'il ne l'a pas demandé.

$(tr -d '\r' < "$dir/profil.md")"

if [ -f "$dir/progression.md" ]; then
  # Une ligne par notion : « - <titre> : <statut> ». Le détail reste dans le fichier.
  resume=$(tr -d '\r' < "$dir/progression.md" | awk '
    /^### / { titre = substr($0, 5) }
    /^- Statut *:/ { statut = $0; sub(/^- Statut *: */, "", statut); print "- " titre " : " statut }
  ')
  sortie="$sortie

## Progression (résumé ; indices et dates dans .professeur/progression.md)
${resume:-Aucune notion enregistrée.}"
fi

if [ "${#sortie}" -gt "$limite" ]; then
  sortie="${sortie:0:$limite}
[… tronqué : lire .professeur/progression.md pour la suite]"
fi

printf '%s\n</professeur>\n' "$sortie"
