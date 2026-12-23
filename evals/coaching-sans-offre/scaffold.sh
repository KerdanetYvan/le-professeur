#!/usr/bin/env bash
# Coaching sans aucune information sur le poste. Projet déjà calibré.
set -euo pipefail
git init -q
mkdir -p .professeur
cat > .professeur/profil.md <<'MD'
# Profil

## Projet
- Objectif : trouver un premier poste de développeur
- Technos visées : TypeScript, React

## Bagage
- Général : bases de programmation
- Spécifique : TypeScript de base
MD
cat > .professeur/progression.md <<'MD'
# Progression

### Types et interfaces (TypeScript)
- Domaine : spécifique
- Statut : Vu
- Mis à jour : 2026-12-05
- Indice : expliqué sur src/types.ts
MD
echo "cache/" > .professeur/.gitignore
git add -A
git -c user.name=Eleve -c user.email=eleve@example.com commit -qm "Départ"
