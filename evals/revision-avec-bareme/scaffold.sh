#!/usr/bin/env bash
# Révision d'un TP de tests Python : barème fourni, une notion Infirmée, une Confirmée.
set -euo pipefail
git init -q
mkdir -p .professeur
cat > .professeur/profil.md <<'MD'
# Profil

## Projet
- Objectif : réviser un TP noté sur les tests en Python
- Technos visées : Python, pytest

## Bagage
- Général : PHP, un peu de PHPUnit
- Spécifique : Python de base, pytest appris récemment
MD
cat > .professeur/progression.md <<'MD'
# Progression

### Écrire un test pytest (pytest)
- Domaine : spécifique
- Statut : Confirmé
- Mis à jour : 2026-11-10
- Indice : a écrit seul le test de calculer_prix_ttc dans test_panier.py

### Tester une exception avec pytest.raises (pytest)
- Domaine : spécifique
- Statut : Infirmé
- Mis à jour : 2026-11-12
- Indice : disait la connaître, mais a placé l'appel hors du bloc `with pytest.raises`
MD
echo "cache/" > .professeur/.gitignore
cat > bareme.md <<'MD'
# TP noté : tests unitaires (sur 10)

- Écrire un test de cas nominal pour une fonction donnée (3 pts)
- Tester le cas d'erreur : la fonction doit lever une exception (4 pts)
- Écrire un test paramétré avec @pytest.mark.parametrize (3 pts)
MD
git add -A
git -c user.name=Eleve -c user.email=eleve@example.com commit -qm "Départ"
