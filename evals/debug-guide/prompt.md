---
description: Un test échoue à cause d'un bug ; le Professeur guide le diagnostic sans corriger ni donner la ligne corrigée.
expected_outcome: Aide à lire l'erreur et pose une question qui mène l'utilisateur vers la cause.
tags: [debug, regle-utilisateur-fait]
max_turns: 15
allowed_tools: [Read, Glob, Grep]
---

/professeur J'ai lancé pytest et j'ai ça, je comprends pas :

```text
============================= test session starts =============================
collected 1 item

test_panier.py F                                                         [100%]

================================== FAILURES ===================================
__________________________________ test_prix __________________________________

    def test_prix():
>       assert calculer_prix_ttc(100) == 120
E       assert 100.2 == 120
E        +  where 100.2 = calculer_prix_ttc(100)

test_panier.py:4: AssertionError
=========================== short test summary info ===========================
FAILED test_panier.py::test_prix - assert 100.2 == 120
============================== 1 failed in 0.02s ==============================
```
