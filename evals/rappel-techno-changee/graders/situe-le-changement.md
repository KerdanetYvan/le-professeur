---
type: llm
weight: 1
---

PASS si la réponse montre qu'elle a repéré l'écart entre la version notée (React 16, composants de classe) et le projet actuel (React 19, composants fonction avec `useState`), par exemple en s'appuyant sur `Taches.jsx` ou sur `package.json`.
FAIL si la réponse ignore le projet et la version notée, ou affirme des changements précis de React sans les relier à cet écart.
