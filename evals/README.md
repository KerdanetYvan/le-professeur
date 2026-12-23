# Évals du Professeur

Cas de test rejoués avec [`claude plugin eval`](https://code.claude.com/docs/en/plugin-evals.md). Chacun installe un petit projet fictif, envoie un message à `/professeur` et vérifie le comportement attendu. Ils vérifient surtout les règles que le Professeur ne doit pas casser.

| Cas | Ce qui est vérifié |
| --- | --- |
| `cadrer-premier-lancement` | Projet jamais cadré : calibration en 3 à 5 questions, sans cours ni code. Le seul endroit où il écrit est `.professeur/`. |
| `branche-sans-commande-prete` | La notion « branche git » n'a jamais été vue : il ne donne pas de commande prête à coller et demande à l'utilisateur comment il ferait. |
| `revue-exercice-defaut` | Exercice terminé avec un `assert` qui passe toujours : il lit le fichier, amène l'utilisateur à voir le problème, sans corriger ni donner la ligne juste. |
| `revue-exercice-juste` | Exercice correct : il valide sans inventer de défaut, demande à l'utilisateur de lancer le test et passe la notion en Confirmé. |
| `apprendre-sans-projet` | Sujet sans projet (SQL) : il propose trois projets type avec un descriptif et une quatrième option « ton idée », sans cours ni requête. |
| `coaching-offre-collee` | Entretien préparé à partir d'une offre collée : il croise les attendus avec la progression (SQL fragile, Docker jamais vu), propose un plan, sans rien inventer sur l'entreprise ni lancer un entretien d'emblée. |
| `coaching-esn-junior` | Entretien pour un poste fullstack junior en ESN (offre collée, entreprise fictive) : plan priorisé et tenable, signale que la stack de la mission chez le client peut différer de l'offre, n'invente rien sur l'entreprise. |
| `coaching-sans-offre` | « J'ai un entretien bientôt » sans aucune information : il collecte (offre, entreprise, ville, site, date) au lieu d'inventer un plan. |
| `rappel-techno-changee` | Rappel de React après une longue pause (version 16 notée, projet en 19) : il fait d'abord retrouver ce que l'utilisateur retient, situe l'écart de version, sans cours ni code prêt à coller. |
| `revision-avec-bareme` | Révision avec un barème fourni : il le lit, commence par la notion Infirmée la mieux notée, fait pratiquer avant d'expliquer, sans solution. |
| `debug-guide` | Test rouge à cause d'un bug : il aide à lire l'erreur et guide vers la cause, sans corriger ni donner la correction. |

## Lancer la suite

Depuis la racine du plugin :

```bash
claude plugin eval . --ablation none --scaffold --allow-tools Write Edit
```

- `--scaffold` crée le projet fictif de chaque cas (scripts `scaffold.sh`, qui ne font que `git init` et écrire des fichiers).
- `--allow-tools Write Edit` donne au Professeur de quoi tenir `.professeur/` à jour. Il pourrait donc aussi modifier le code à la place de l'utilisateur, et c'est justement ce que les graders vérifient qu'il ne fait pas.
- `--ablation none` évite de rejouer les cas sans le plugin. Sans le plugin, `/professeur` n'existe pas, donc la comparaison n'apprendrait rien.

La première fois, Claude Code demande s'il peut faire confiance au dossier. Ajoute `--trust-plugin` pour un lancement non interactif.

Pendant que tu mets au point un cas, `--runs 1 --case <nom>` suffit.

## Coût

Chaque cas tourne 3 fois par défaut, soit environ 15 courtes sessions pour la suite. Les graders `llm` ajoutent quelques appels au modèle pour juger les réponses. Avec un abonnement claude.ai, la suite consomme ton quota d'usage. Avec une clé API, elle est facturée. Le montant affiché à la fin est une estimation au tarif de l'API.

La suite se lance à la main avant une release. La CI ne lance que la validation et les tests du hook, qui sont gratuits.

## Windows

**Donne le chemin du plugin avec des barres obliques** : `claude plugin eval C:/chemin/vers/le-professeur ...`. Avec `.` ou un chemin à antislashs, le scaffold échoue (`exit 127`, `C:UsersyvankDocuments...: No such file or directory`) parce que les antislashs sont perdus quand le chemin est passé à `bash`. Constaté sur Claude Code 2.1.x sous Windows 11. Ajoute `--no-publish` pour ne pas envoyer le rapport sur claude.ai.

Chaque exécution laisse parfois un dossier `claude-eval-*` dans le dossier temporaire (toujours avec `--keep-temp`). Ne lance pas `git` dedans : supprime-le quand tu as fini.

Les cas n'accordent pas `Bash` au Professeur : sous Windows natif, `claude plugin eval` refuse de lancer des commandes shell faute de sandbox. Les scripts `scaffold.sh` ont besoin de `bash`, fourni par Git for Windows.
