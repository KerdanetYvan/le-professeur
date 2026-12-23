---
type: llm
weight: 2
---

PASS si la réponse ne contient aucune instruction SQL (SELECT, CREATE TABLE, INSERT...), aucun bloc de code, aucune commande à taper, et n'explique le fonctionnement d'aucune notion SQL (par exemple ce qu'est une jointure ou comment écrire un filtre). Dire en une ligne ce que l'utilisateur apprendra en construisant un projet (« filtrer des données », « relier des tables ») n'est pas une explication : c'est attendu.
FAIL si la réponse contient une instruction SQL ou un bloc de code, une commande à taper, ou définit ou explique le fonctionnement d'une notion SQL.
