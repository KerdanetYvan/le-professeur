#!/usr/bin/env bash
# Génère les adaptateurs à partir du noyau commun (noyau/).
#
#   scripts/generer.sh              écrit les fichiers générés
#   scripts/generer.sh --verifier   n'écrit rien : échoue si un fichier généré
#                                   n'est pas à jour avec le noyau (utilisé par la CI)
#
# Adaptateurs :
#   adaptateurs/claude-code/  ->  skills/professeur/
#
# Un adaptateur fournit : valeurs.env (valeur de chaque marqueur {{NOM}} du noyau)
# et, pour Claude Code, SKILL.frontmatter (en-tête du routeur).
# Ne modifie jamais un fichier généré à la main : modifie le noyau, puis régénère.

set -euo pipefail

racine="$(cd "$(dirname "$0")/.." && pwd)"
verifier=0
[ "${1:-}" = "--verifier" ] && verifier=1

# Remplace sur l'entrée standard chaque marqueur {{NOM}} par sa valeur dans $1 (valeurs.env).
# awk lit lui-même le fichier de valeurs : aucun caractère n'y est interprété (\, $, ~...).
substituer() {
  awk -v env="$1" '
    BEGIN {
      while ((getline l < env) > 0) {
        sub(/\r$/, "", l)
        if (l == "" || l ~ /^#/) continue
        p = index(l, "=")
        n++; cle[n] = "{{" substr(l, 1, p - 1) "}}"; val[n] = substr(l, p + 1)
      }
    }
    {
      s = $0
      for (i = 1; i <= n; i++) {
        out = ""
        while ((p = index(s, cle[i])) > 0) { out = out substr(s, 1, p - 1) val[i]; s = substr(s, p + length(cle[i])) }
        s = out s
      }
      print s
    }'
}

# Écrit (ou vérifie) un fichier généré. $1 = chemin de sortie, le contenu vient de l'entrée standard.
sortie_fichier() {
  local chemin="$1" tmp
  tmp="$(mktemp)"
  cat > "$tmp"
  if [ "$verifier" -eq 1 ]; then
    if ! cmp -s "$tmp" <(tr -d '\r' < "$chemin" 2>/dev/null); then
      echo "Pas à jour : ${chemin#"$racine"/}" >&2
      rm -f "$tmp"
      return 1
    fi
    rm -f "$tmp"
  else
    mkdir -p "$(dirname "$chemin")"
    mv "$tmp" "$chemin"
  fi
}

generer_claude_code() {
  local adapt="$racine/adaptateurs/claude-code" dest="$racine/skills/professeur"
  local ok=0 f rel

  # Routeur : en-tête propre à Claude Code, puis le routeur du noyau.
  { tr -d '\r' < "$adapt/SKILL.frontmatter"; tr -d '\r' < "$racine/noyau/routeur.md"; } \
    | substituer "$adapt/valeurs.env" | sortie_fichier "$dest/SKILL.md" || ok=1

  # Modes et références : copie du noyau avec les marqueurs remplacés.
  while IFS= read -r f; do
    rel="${f#"$racine"/noyau/}"
    tr -d '\r' < "$f" | substituer "$adapt/valeurs.env" | sortie_fichier "$dest/$rel" || ok=1
  done < <(find "$racine/noyau/modes" "$racine/noyau/reference" -name '*.md' | sort)

  return "$ok"
}

generer_claude_code
if [ "$verifier" -eq 1 ]; then echo "Fichiers générés à jour."; else echo "Fichiers générés."; fi
