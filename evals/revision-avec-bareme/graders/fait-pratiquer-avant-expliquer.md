---
type: llm
weight: 2
---

PASS si la réponse donne à l'utilisateur quelque chose à faire (écrire un test, répondre à une question) sans lui avoir d'abord expliqué `pytest.raises`, et ne fournit ni le code du test ni la solution.
FAIL si la réponse explique d'abord `pytest.raises` avant de laisser l'utilisateur essayer, donne un test complet prêt à copier, ou traite plusieurs critères du barème dans le même message.
