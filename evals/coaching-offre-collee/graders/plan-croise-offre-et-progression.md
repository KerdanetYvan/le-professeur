---
type: llm
weight: 2
---

PASS si la réponse reprend les technos de l'offre (Python, SQL, Docker) et les croise avec la progression de l'utilisateur : elle repère que SQL est fragile (jointures infirmées) et que Docker n'a jamais été vu, et place le travail sur SQL avant Python (déjà confirmé). Elle propose un plan ou un ordre de travail, ou demande d'abord une précision courte (date, site) avant de le faire.
FAIL si la réponse ignore la progression, traite Python comme à retravailler en priorité, ou ne tient aucun compte des technos de l'offre.
