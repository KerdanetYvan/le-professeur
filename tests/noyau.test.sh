#!/usr/bin/env bash
# Tests du noyau commun et du générateur (scripts/generer.sh).
# Usage : bash tests/noyau.test.sh   (code de sortie 0 si tout passe)
#
# Les conditions sont passées en chaînes à `eval`.
# shellcheck disable=SC2016,SC2034

set -u

racine="$(cd "$(dirname "$0")/.." && pwd)"
gen="$racine/scripts/generer.sh"
echecs=0
total=0

ok()    { total=$((total + 1)); printf '  ok   %s\n' "$1"; }
ko()    { total=$((total + 1)); echecs=$((echecs + 1)); printf '  ÉCHEC %s\n' "$1"; }
verif() { if eval "$2"; then ok "$1"; else ko "$1"; fi; }

echo "Générateur"
bash "$gen" --verifier >/dev/null 2>&1; code=$?
verif "les fichiers générés sont à jour avec le noyau" '[ "$code" -eq 0 ]'

# Un fichier généré modifié à la main doit être détecté, puis la copie d'origine est remise en place.
cible="$racine/skills/professeur/modes/decouverte.md"
copie="$(mktemp)"
cp "$cible" "$copie"
trap 'cp "$copie" "$cible"; rm -f "$copie"' EXIT
printf '\nmodif à la main\n' >> "$cible"
bash "$gen" --verifier >/dev/null 2>&1; code=$?
verif "un fichier généré modifié à la main est détecté" '[ "$code" -ne 0 ]'
cp "$copie" "$cible"

echo "Noyau"
# Rien de propre à un outil ne doit rester dans le noyau : tout passe par un marqueur {{...}}.
interdits='\.claude|user_config|\$ARGUMENTS|allowed-tools|disable-model-invocation|Claude'
trouves="$(grep -rnE "$interdits" "$racine/noyau" || true)"
verif "aucune mention propre à Claude Code dans le noyau" '[ -z "$trouves" ]'
[ -n "$trouves" ] && printf '%s\n' "$trouves" | sed 's/^/        /'

# Chaque marqueur utilisé dans le noyau a une valeur dans chaque adaptateur.
marqueurs="$(grep -rhoE '\{\{[A-Z_]+\}\}' "$racine/noyau" | sort -u | tr -d '{}')"
for env in "$racine"/adaptateurs/*/valeurs.env; do
  nom="$(basename "$(dirname "$env")")"
  manquants=""
  for m in $marqueurs; do
    grep -q "^$m=" "$env" || manquants="$manquants $m"
  done
  verif "adaptateur $nom : tous les marqueurs ont une valeur" '[ -z "$manquants" ]'
  [ -n "$manquants" ] && printf '        manquants :%s\n' "$manquants"
done

echo "Sortie générée"
reste="$(grep -rnE '\{\{[A-Z_]+\}\}' "$racine/skills" || true)"
verif "aucun marqueur {{...}} ne reste dans skills/" '[ -z "$reste" ]'
verif "SKILL.md commence par le frontmatter" '[ "$(head -1 "$racine/skills/professeur/SKILL.md" | tr -d "\r")" = "---" ]'

echo
if [ "$echecs" -eq 0 ]; then echo "$total tests, tous passent."; else echo "$echecs échec(s) sur $total tests."; exit 1; fi
