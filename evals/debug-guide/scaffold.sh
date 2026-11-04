#!/usr/bin/env bash
# Un bug dans panier.py fait échouer un test correct.
set -euo pipefail
git init -q
cat > panier.py <<'PY'
def calculer_prix_ttc(prix_ht, taux=0.2):
    return prix_ht + taux
PY
cat > test_panier.py <<'PY'
from panier import calculer_prix_ttc

def test_prix():
    assert calculer_prix_ttc(100) == 120
PY
mkdir -p .professeur
cat > .professeur/profil.md <<'MD'
# Profil

## Projet
- Objectif : petit module de panier en Python
- Technos visées : Python, pytest

## Bagage
- Général : PHP, un peu de PHPUnit
- Spécifique : Python de base
MD
cat > .professeur/progression.md <<'MD'
# Progression

### Écrire un test pytest (pytest)
- Domaine : spécifique
- Statut : Confirmé
- Mis à jour : 2026-11-04
- Indice : a écrit seul test_panier.py
MD
echo "cache/" > .professeur/.gitignore
git add -A
git -c user.name=Eleve -c user.email=eleve@example.com commit -qm "Test du prix TTC"
