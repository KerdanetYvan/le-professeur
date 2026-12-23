#!/usr/bin/env bash
# Coaching : l'utilisateur colle une offre. Python Confirmé, SQL Infirmé, Docker jamais vu.
set -euo pipefail
git init -q
mkdir -p .professeur
cat > .professeur/profil.md <<'MD'
# Profil

## Projet
- Objectif : devenir développeur back-end junior
- Technos visées : Python, SQL

## Bagage
- Général : bases de programmation, HTTP
- Spécifique : Python à l'aise, SQL de base
MD
cat > .professeur/progression.md <<'MD'
# Progression

### Fonctions et modules (Python)
- Domaine : spécifique
- Statut : Confirmé
- Mis à jour : 2026-11-20
- Indice : a structuré son projet en modules et écrit seul ses fonctions

### Jointures (SQL)
- Domaine : spécifique
- Statut : Infirmé
- Mis à jour : 2026-11-25
- Indice : disait les connaître, mais a confondu INNER JOIN et LEFT JOIN sur un cas simple
MD
echo "cache/" > .professeur/.gitignore
git add -A
git -c user.name=Eleve -c user.email=eleve@example.com commit -qm "Départ"
