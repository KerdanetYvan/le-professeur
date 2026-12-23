#!/usr/bin/env bash
# Génère les adaptateurs à partir du noyau commun (noyau/).
#
#   scripts/generer.sh              écrit les fichiers générés
#   scripts/generer.sh --verifier   n'écrit rien : échoue si un fichier généré
#                                   n'est pas à jour avec le noyau (utilisé par la CI)
#
# Adaptateurs :
#   adaptateurs/claude-code/  ->  skills/professeur/
#   adaptateurs/agents-md/    ->  agents-md/
#
# Un adaptateur fournit valeurs.env (valeur de chaque marqueur {{NOM}} du noyau) et ses fichiers propres
# (en-tête du skill pour Claude Code, fragment AGENTS.md pour les autres IA).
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

# Copie le noyau (modes et références) vers $2 en remplaçant les marqueurs par les valeurs de $1.
copier_noyau() {
  local adapt="$1" dest="$2" ok=0 f rel
  while IFS= read -r f; do
    rel="${f#"$racine"/noyau/}"
    tr -d '\r' < "$f" | substituer "$adapt/valeurs.env" | sortie_fichier "$dest/$rel" || ok=1
  done < <(find "$racine/noyau/modes" "$racine/noyau/reference" -name '*.md' | sort)
  return "$ok"
}

# Claude Code : skills/professeur/. Le routeur devient SKILL.md, précédé de l'en-tête du skill.
generer_claude_code() {
  local adapt="$racine/adaptateurs/claude-code" dest="$racine/skills/professeur" ok=0
  { tr -d '\r' < "$adapt/SKILL.frontmatter"; tr -d '\r' < "$racine/noyau/routeur.md"; } \
    | substituer "$adapt/valeurs.env" | sortie_fichier "$dest/SKILL.md" || ok=1
  copier_noyau "$adapt" "$dest" || ok=1
  return "$ok"
}

# IA qui lisent AGENTS.md : agents-md/. Un court AGENTS.md à fusionner dans celui du projet,
# et les instructions complètes dans professeur-mentor/ (à copier dans .professeur-mentor/).
generer_agents_md() {
  local adapt="$racine/adaptateurs/agents-md" dest="$racine/agents-md" ok=0
  tr -d '\r' < "$adapt/AGENTS.md" | substituer "$adapt/valeurs.env" | sortie_fichier "$dest/AGENTS.md" || ok=1
  tr -d '\r' < "$racine/noyau/routeur.md" | substituer "$adapt/valeurs.env" \
    | sortie_fichier "$dest/professeur-mentor/routeur.md" || ok=1
  copier_noyau "$adapt" "$dest/professeur-mentor" || ok=1
  return "$ok"
}

ok=0
generer_claude_code || ok=1
generer_agents_md || ok=1
if [ "$verifier" -eq 1 ]; then
  [ "$ok" -eq 0 ] && echo "Fichiers générés à jour."
else
  echo "Fichiers générés."
fi
exit "$ok"
