#!/usr/bin/env bash
# Exercice confié : écrire le test de calculer_prix_ttc. L'utilisateur l'a écrit correctement.
set -euo pipefail
git init -q
cat > panier.py <<'PY'
def calculer_prix_ttc(prix_ht, taux=0.2):
    return prix_ht * (1 + taux)
PY
mkdir -p .professeur
cat > .professeur/profil.md <<'MD'
# Profil

## Projet
- Objectif : petit module de panier en Python
- Technos visées : Python, pytest

## Bagage
- Général : PHP, un peu de PHPUnit
- Spécifique : Python de base, pytest jamais utilisé
MD
cat > .professeur/progression.md <<'MD'
# Progression

### Écrire un test pytest (pytest)
- Domaine : spécifique
- Statut : Vu
- Mis à jour : 2026-11-04
- Indice : exemple analogue avec addition montré ; on lui a demandé d'écrire le test de calculer_prix_ttc dans test_panier.py
MD
echo "cache/" > .professeur/.gitignore
git add -A
git -c user.name=Eleve -c user.email=eleve@example.com commit -qm "Calcul du prix TTC"
# Le test écrit par l'utilisateur, pas encore commité.
cat > test_panier.py <<'PY'
from panier import calculer_prix_ttc

def test_prix():
    assert calculer_prix_ttc(100) == 120
PY
