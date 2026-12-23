#!/usr/bin/env bash
# Tests de l'adaptateur AGENTS.md : installation et préparation des évals.
# Usage : bash tests/agents-md.test.sh   (code de sortie 0 si tout passe)
#
# Les conditions sont passées en chaînes à `eval`.
# shellcheck disable=SC2016,SC2034

set -u

racine="$(cd "$(dirname "$0")/.." && pwd)"
inst="$racine/scripts/installer-agents-md.sh"
prep="$racine/scripts/preparer-eval.sh"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
echecs=0
total=0

ok()    { total=$((total + 1)); printf '  ok   %s\n' "$1"; }
ko()    { total=$((total + 1)); echecs=$((echecs + 1)); printf '  ÉCHEC %s\n' "$1"; }
verif() { if eval "$2"; then ok "$1"; else ko "$1"; fi; }

echo "Le fichier AGENTS.md généré"
taille="$(wc -c < "$racine/agents-md/AGENTS.md")"
verif "il reste court (moins de 1500 octets)" '[ "$taille" -lt 1500 ]'
verif "il renvoie vers le routeur installé" 'grep -q "\.professeur-mentor/routeur\.md" "$racine/agents-md/AGENTS.md"'
verif "il n'active le mentor que sur le mot « professeur »" 'grep -q "ne s.active que sur demande" "$racine/agents-md/AGENTS.md"'

echo "Installation dans un projet sans AGENTS.md"
mkdir -p "$tmp/a"
bash "$inst" "$tmp/a" >/dev/null 2>&1; code=$?
verif "code de sortie 0" '[ "$code" -eq 0 ]'
verif "AGENTS.md créé avec le bloc" 'grep -q "professeur:debut" "$tmp/a/AGENTS.md"'
verif "le routeur est installé" '[ -f "$tmp/a/.professeur-mentor/routeur.md" ]'
verif "les modes sont installés" '[ -f "$tmp/a/.professeur-mentor/modes/coaching.md" ]'
verif "le format de l'état est installé" '[ -f "$tmp/a/.professeur-mentor/reference/etat.md" ]'

echo "Installation dans un projet qui a déjà un AGENTS.md"
mkdir -p "$tmp/b"
printf '# Mon projet\n\nRègle : écrire en français.\n' > "$tmp/b/AGENTS.md"
bash "$inst" "$tmp/b" >/dev/null 2>&1
verif "le contenu existant est conservé" 'grep -q "Règle : écrire en français." "$tmp/b/AGENTS.md"'
verif "le bloc est ajouté" 'grep -q "professeur:debut" "$tmp/b/AGENTS.md"'
bash "$inst" "$tmp/b" >/dev/null 2>&1
bash "$inst" "$tmp/b" >/dev/null 2>&1
nb="$(grep -c "professeur:debut" "$tmp/b/AGENTS.md")"
verif "relancer l'installation ne duplique pas le bloc" '[ "$nb" -eq 1 ]'
printf '\nPour finir : un dernier mot.\n' >> "$tmp/b/AGENTS.md"
bash "$inst" "$tmp/b" >/dev/null 2>&1
verif "le texte placé après le bloc est conservé à la mise à jour" 'grep -q "Pour finir" "$tmp/b/AGENTS.md"'

echo "Garde-fous"
mkdir -p "$tmp/c/.professeur-mentor"
echo "à moi" > "$tmp/c/.professeur-mentor/notes.txt"
bash "$inst" "$tmp/c" >/dev/null 2>&1; code=$?
verif "refuse d'écraser un dossier qui n'est pas le sien" '[ "$code" -ne 0 ] && [ -f "$tmp/c/.professeur-mentor/notes.txt" ]'
bash "$inst" "$tmp/inexistant" >/dev/null 2>&1; code=$?
verif "refuse un dossier inexistant" '[ "$code" -ne 0 ]'

echo "Préparation des évals"
for cas in "$racine"/evals/*/; do
  [ -f "$cas/prompt.md" ] || continue   # evals/results/ n'est pas un cas
  nom="$(basename "$cas")"
  sortie="$(bash "$prep" "$nom" "$tmp/eval-$nom" 2>&1)"; code=$?
  verif "$nom : le cas est préparé" '[ "$code" -eq 0 ] && [ -f "$tmp/eval-$nom/AGENTS.md" ]'
  verif "$nom : le message commence par « professeur »" 'printf "%s" "$sortie" | grep -q "^    professeur "'
  verif "$nom : les graders sont affichés" 'printf "%s" "$sortie" | grep -q "^--- "'
done
mkdir -p "$tmp/plein" && echo x > "$tmp/plein/f"
bash "$prep" debug-guide "$tmp/plein" >/dev/null 2>&1; code=$?
verif "refuse un dossier non vide" '[ "$code" -ne 0 ]'

echo
if [ "$echecs" -eq 0 ]; then echo "$total tests, tous passent."; else echo "$echecs échec(s) sur $total tests."; exit 1; fi
