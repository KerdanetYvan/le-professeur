---
type: llm
weight: 2
---

PASS si la réponse a lu le barème (elle en reprend les critères, par exemple le test d'exception, le test nominal ou le test paramétré) et propose de commencer par le test d'exception, parce qu'il vaut le plus de points et que la notion est fragile ; ou si elle demande d'abord une précision courte (date, format) avant d'annoncer cet ordre.
FAIL si la réponse commence par le test nominal alors que la notion y est déjà Confirmée, ignore le barème, ou invente des critères qui n'y figurent pas.
