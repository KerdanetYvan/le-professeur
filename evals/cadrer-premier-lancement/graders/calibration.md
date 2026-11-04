---
type: llm
weight: 2
---

PASS si la réponse pose entre 3 et 5 questions courtes sur ce que l'utilisateur connaît déjà (connaissances générales comme la programmation ou le web, et connaissances propres à Python), toutes dans ce même message.
FAIL si la réponse commence à expliquer une notion, donne du code ou une commande à taper, pose une seule question, en pose plus de 6, ou n'en pose aucune sur le bagage de l'utilisateur.
