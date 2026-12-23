#!/usr/bin/env bash
# Coaching : poste junior fullstack en ESN. TypeScript et Git confirmés, React vu, PostgreSQL infirmé, Docker jamais vu.
set -euo pipefail
git init -q
mkdir -p .professeur
cat > .professeur/profil.md <<'MD'
# Profil

## Projet
- Objectif : décrocher un premier poste de développeur fullstack
- Technos visées : TypeScript, React, Node.js, PostgreSQL

## Bagage
- Général : bases de programmation, HTTP, Git
- Spécifique : TypeScript à l'aise, React découvert récemment, SQL de base
MD
cat > .professeur/progression.md <<'MD'
# Progression

### Types et interfaces (TypeScript)
- Domaine : spécifique
- Statut : Confirmé
- Mis à jour : 2026-12-01
- Version : 5.6
- Indice : a typé seul les données de son API dans src/types.ts

### Branches et fusion (Git)
- Domaine : général
- Statut : Confirmé
- Mis à jour : 2026-11-15
- Indice : a créé, fusionné et résolu un conflit seul

### Composants et props (React)
- Domaine : spécifique
- Statut : Vu
- Mis à jour : 2026-12-10
- Version : 19
- Indice : expliqué sur le composant TaskList, pas encore refait seul

### Jointures (PostgreSQL)
- Domaine : spécifique
- Statut : Infirmé
- Mis à jour : 2026-12-12
- Indice : disait les connaître, a confondu INNER JOIN et LEFT JOIN
MD
echo "cache/" > .professeur/.gitignore
git add -A
git -c user.name=Eleve -c user.email=eleve@example.com commit -qm "Départ"
