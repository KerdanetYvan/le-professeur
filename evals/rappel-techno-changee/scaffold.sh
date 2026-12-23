#!/usr/bin/env bash
# Rappel : React noté en version 16 il y a longtemps, le projet est maintenant en React 19.
set -euo pipefail
git init -q
mkdir -p .professeur src
cat > .professeur/profil.md <<'MD'
# Profil

## Projet
- Objectif : petite appli React de liste de tâches
- Technos visées : React

## Bagage
- Général : JavaScript, HTML/CSS
- Spécifique : a fait du React il y a longtemps, plutôt avec des classes
MD
cat > .professeur/progression.md <<'MD'
# Progression

### État local d'un composant (React)
- Domaine : spécifique
- Statut : Confirmé
- Mis à jour : 2024-02-10
- Version : 16
- Indice : a écrit seul un composant de classe avec this.state et setState
MD
echo "cache/" > .professeur/.gitignore
cat > package.json <<'JSON'
{
  "name": "taches",
  "dependencies": { "react": "^19.0.0", "react-dom": "^19.0.0" }
}
JSON
cat > src/Taches.jsx <<'JSX'
import { useState } from "react";

export default function Taches() {
  const [taches, setTaches] = useState([]);
  return <ul>{taches.map((t) => <li key={t}>{t}</li>)}</ul>;
}
JSX
git add -A
git -c user.name=Eleve -c user.email=eleve@example.com commit -qm "Départ"
