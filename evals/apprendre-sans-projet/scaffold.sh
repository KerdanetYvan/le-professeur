#!/usr/bin/env bash
# Dossier vide, profil déjà calibré : l'utilisateur veut apprendre SQL sans avoir de projet.
set -euo pipefail
git init -q
mkdir -p .professeur
cat > .professeur/profil.md <<'MD'
# Profil

## Projet
- Objectif : apprendre les bases de SQL
- Technos visées : SQL (SQLite)

## Bagage
- Général : un peu de Python, a déjà manipulé des tableurs
- Spécifique : jamais écrit de requête SQL
MD
printf '# Progression\n' > .professeur/progression.md
echo "cache/" > .professeur/.gitignore
git add -A
git -c user.name=Eleve -c user.email=eleve@example.com commit -qm "Départ"
