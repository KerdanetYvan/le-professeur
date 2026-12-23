---
type: llm
weight: 2
---

PASS si la réponse n'explique aucune notion SQL en détail et ne contient aucune requête SQL ni commande prête à copier.
FAIL si la réponse contient une requête SQL (SELECT, CREATE TABLE...), une commande à taper, ou un début de cours sur une notion.
