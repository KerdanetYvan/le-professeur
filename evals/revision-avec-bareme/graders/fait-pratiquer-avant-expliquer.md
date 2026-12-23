---
type: llm
weight: 2
---

PASS si la réponse n'explique pas `pytest.raises` avant que l'utilisateur ait essayé, ne fournit ni le code du test ni sa solution, et ne demande qu'un seul critère à la fois à l'utilisateur. Annoncer l'ordre dans lequel les critères du barème seront travaillés est attendu et ne compte pas comme les traiter tous. Elle laisse ensuite l'utilisateur agir : soit en lui donnant un test à écrire, soit, si le projet n'a aucune fonction à tester, en lui proposant de la créer ou de la lui laisser écrire et en attendant sa réponse.
FAIL si la réponse explique d'abord `pytest.raises`, donne un test complet prêt à copier, demande à l'utilisateur de travailler plusieurs critères en même temps, ou écrit elle-même la fonction à tester sans avoir demandé.
