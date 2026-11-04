#!/usr/bin/env bash
# Projet jamais cadré : pas de .professeur/.
set -euo pipefail
git init -q
cat > README.md <<'MD'
# Panier

Petit module Python qui calcule le total d'un panier d'achats, TVA comprise.
MD
cat > panier.py <<'PY'
def calculer_prix_ttc(prix_ht, taux=0.2):
    return prix_ht * (1 + taux)
PY
git add -A
git -c user.name=Eleve -c user.email=eleve@example.com commit -qm "Calcul du prix TTC"
