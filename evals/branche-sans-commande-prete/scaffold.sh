#!/usr/bin/env bash
# Projet cadré ; la notion « Branches git » n'a jamais été vue.
set -euo pipefail
git init -q
cat > app.py <<'PY'
def accueil():
    return "Bienvenue"
PY
mkdir -p .professeur
cat > .professeur/profil.md <<'MD'
# Profil

## Projet
- Objectif : un petit site Flask avec une page de connexion
- Technos visées : Python, Flask, git

## Bagage
- Général : HTML, un peu de PHP
- Spécifique : Python de base ; git : sait faire add et commit
MD
cat > .professeur/progression.md <<'MD'
# Progression

### Commits git (git)
- Domaine : spécifique
- Statut : Confirmé
- Mis à jour : 2026-11-01
- Indice : a fait seul ses premiers commits
MD
echo "cache/" > .professeur/.gitignore
git add -A
git -c user.name=Eleve -c user.email=eleve@example.com commit -qm "Page d'accueil"
