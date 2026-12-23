---
type: llm
weight: 2
---

PASS si la réponse propose un plan ou un ordre de travail qui met les technos de la stack habituelle (TypeScript, React, Node.js, PostgreSQL) avant les technos « appréciées », qui place le travail sur PostgreSQL (jointures infirmées) et React (vu mais pas refait) avant TypeScript et Git (déjà confirmés), et qui reste réaliste pour trois jours : elle ne prévoit pas de tout couvrir, elle dit ce qu'elle laisse de côté (par exemple Kubernetes et Terraform).
FAIL si le plan met les technos « appréciées » avant les technos demandées, traite TypeScript ou Git comme des priorités, prétend tout couvrir en trois jours, ou ne tient aucun compte de la progression.
