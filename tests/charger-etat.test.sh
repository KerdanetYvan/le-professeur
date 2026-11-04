#!/usr/bin/env bash
# Tests du hook SessionStart (hooks/charger-etat.sh).
# Usage : bash tests/charger-etat.test.sh   (code de sortie 0 si tout passe)
#
# Les conditions sont passées en chaînes à `eval` : les guillemets simples sont voulus,
# et les variables qu'elles lisent paraissent inutilisées à ShellCheck.
# shellcheck disable=SC2016,SC2034

set -u

racine="$(cd "$(dirname "$0")/.." && pwd)"
hook="${HOOK:-$racine/hooks/charger-etat.sh}"   # HOOK=... pour tester une variante
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

echecs=0
total=0

ok()    { total=$((total + 1)); printf '  ok   %s\n' "$1"; }
ko()    { total=$((total + 1)); echecs=$((echecs + 1)); printf '  ÉCHEC %s\n' "$1"; }
verif() { if eval "$2"; then ok "$1"; else ko "$1"; fi; }

lancer() { CLAUDE_PROJECT_DIR="$1" bash "$hook"; }

# Projet sans .professeur/ : rien sur la sortie, code 0.
echo "Projet jamais cadré"
mkdir -p "$tmp/vide"
sortie="$(lancer "$tmp/vide")"; code=$?
verif "code de sortie 0" '[ "$code" -eq 0 ]'
verif "sortie vide" '[ -z "$sortie" ]'

# Projet cadré : profil et résumé de progression injectés.
echo "Projet cadré"
mkdir -p "$tmp/cadre/.professeur"
cat > "$tmp/cadre/.professeur/profil.md" <<'EOF'
# Profil

## Projet
- Objectif : une API de todo
- Technos visées : Python, FastAPI
EOF
cat > "$tmp/cadre/.professeur/progression.md" <<'EOF'
# Progression

### Branches git (git)
- Domaine : spécifique
- Statut : Confirmé
- Mis à jour : 2026-11-04
- Indice : a créé sa branche seul

### Écrire un test pytest (pytest)
- Domaine : spécifique
- Statut : Vu
- Mis à jour : 2026-11-04
- Indice : exemple analogue montré
EOF
sortie="$(lancer "$tmp/cadre")"; code=$?
verif "code de sortie 0" '[ "$code" -eq 0 ]'
verif "bloc <professeur> ouvert et fermé" '[[ "$sortie" == "<professeur>"* && "$sortie" == *"</professeur>" ]]'
verif "consigne de ne pas activer le mentor" '[[ "$sortie" == *"ne lance aucun mode"* ]]'
verif "profil inclus" '[[ "$sortie" == *"Objectif : une API de todo"* ]]'
verif "statut résumé : notion Confirmée" '[[ "$sortie" == *"- Branches git (git) : Confirmé"* ]]'
verif "statut résumé : notion Vue" '[[ "$sortie" == *"- Écrire un test pytest (pytest) : Vu"* ]]'
verif "indices non recopiés" '[[ "$sortie" != *"exemple analogue montré"* ]]'

# Profil sans progression.md : pas de section progression.
echo "Profil sans progression"
mkdir -p "$tmp/sans-prog/.professeur"
cp "$tmp/cadre/.professeur/profil.md" "$tmp/sans-prog/.professeur/"
sortie="$(lancer "$tmp/sans-prog")"
verif "pas de section progression" '[[ "$sortie" != *"## Progression"* ]]'

# progression.md sans aucune notion.
echo "Progression vide"
mkdir -p "$tmp/prog-vide/.professeur"
cp "$tmp/cadre/.professeur/profil.md" "$tmp/prog-vide/.professeur/"
printf '# Progression\n' > "$tmp/prog-vide/.professeur/progression.md"
sortie="$(lancer "$tmp/prog-vide")"
verif "mention « Aucune notion enregistrée »" '[[ "$sortie" == *"Aucune notion enregistrée."* ]]'

# Fichiers en fins de ligne Windows (CRLF) : aucun \r dans la sortie.
echo "Fins de ligne CRLF"
mkdir -p "$tmp/crlf/.professeur"
sed 's/$/\r/' "$tmp/cadre/.professeur/profil.md" > "$tmp/crlf/.professeur/profil.md"
sed 's/$/\r/' "$tmp/cadre/.professeur/progression.md" > "$tmp/crlf/.professeur/progression.md"
sortie="$(lancer "$tmp/crlf")"
verif "aucun retour chariot" '[[ "$sortie" != *$'"'"'\r'"'"'* ]]'
verif "statut lu malgré CRLF" '[[ "$sortie" == *"- Branches git (git) : Confirmé"* ]]'

# Chemin avec espaces.
echo "Chemin avec espaces"
mkdir -p "$tmp/mon projet/.professeur"
cp "$tmp/cadre/.professeur/"*.md "$tmp/mon projet/.professeur/"
sortie="$(lancer "$tmp/mon projet")"
verif "profil chargé" '[[ "$sortie" == *"Objectif : une API de todo"* ]]'

# Grosse progression : sortie tronquée sous la limite de 10 000 caractères.
echo "Grosse progression"
mkdir -p "$tmp/gros/.professeur"
cp "$tmp/cadre/.professeur/profil.md" "$tmp/gros/.professeur/"
{
  echo "# Progression"
  for i in $(seq 1 400); do
    printf '\n### Notion numéro %s avec un titre assez long (général)\n- Statut : Vu\n' "$i"
  done
} > "$tmp/gros/.professeur/progression.md"
sortie="$(lancer "$tmp/gros")"
verif "moins de 10 000 caractères" '[ "${#sortie}" -lt 10000 ]'
verif "mention de troncature" '[[ "$sortie" == *"tronqué"* ]]'
verif "bloc toujours fermé" '[[ "$sortie" == *"</professeur>" ]]'

echo
if [ "$echecs" -eq 0 ]; then
  echo "$total tests, tous passent."
else
  echo "$echecs échec(s) sur $total tests."
  exit 1
fi
