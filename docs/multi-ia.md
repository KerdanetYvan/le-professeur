# Ouvrir le plugin à d'autres IA

Statut : **adaptateur `AGENTS.md` implémenté, non testé avec une autre IA** (2026-12-23). Issue #5.

## Constat

Le cœur du Professeur est de la pédagogie écrite en Markdown (`skills/professeur/`). Ce qui est propre à Claude Code est autour :

| Élément | Portable ? |
| --- | --- |
| `SKILL.md` et `modes/*.md` | Largement : c'est du texte d'instructions. Le frontmatter (`allowed-tools`, `disable-model-invocation`, `argument-hint`) est propre à Claude Code. |
| `reference/etat.md` et les fichiers `.professeur/` | Oui : Markdown simple, indépendant de l'outil. |
| Hook `SessionStart` (`hooks/`) | Non : mécanisme de Claude Code. Il faut un équivalent, ou s'en passer. |
| `${user_config.*}` et `plugin.json` | Non : manifeste de Claude Code. |
| Évals (`claude plugin eval`) | Non : outil de Claude Code. |

## Directions possibles

1. **Noyau commun + adaptateurs.** Le noyau pédagogique (modes, état) est écrit sans rien de spécifique à un outil. Un adaptateur par IA fournit le point d'entrée, le chargement de l'état et la configuration.
2. **Fichier d'instructions générique.** Livrer en plus un `AGENTS.md` (convention reprise par plusieurs outils) généré depuis le noyau. Simple, mais sans hook ni commandes.
3. **Ne rien changer au cœur**, et documenter comment charger les fichiers dans une autre IA. Le moins coûteux, le moins fiable.

## Décisions

1. **Direction : noyau commun + adaptateurs.** Le noyau pédagogique (les modes, le format de l'état) est écrit sans rien de propre à Claude Code. Chaque IA a un adaptateur : point d'entrée, chargement de l'état, configuration. On écarte « AGENTS.md seul » (pas de commandes ni de hook, le choix du mode serait approximatif) et « documentation seule » (trop fragile).
2. **Première cible : une IA qui lit déjà `AGENTS.md`.** C'est le moins de développement spécifique et ça couvre plusieurs outils d'un coup. Quels outils le lisent vraiment est à **vérifier dans leur documentation** avant de les nommer dans le README : ne pas se fier à la mémoire.

## Outils vérifiés (étape 1 de la liste ci-dessous)

Lu dans la documentation officielle de chaque outil le 2026-12-23. Ce qui n'a pas pu être lu est marqué « non vérifié » : on ne le promet pas dans le README.

| Outil | Lit `AGENTS.md` | Source |
| --- | --- | --- |
| OpenAI Codex | Oui, de la racine au dossier courant. Plafond de 32 KiB par défaut (`project_doc_max_bytes`) : d'après un résumé de la page, à confirmer | [doc Codex](https://learn.chatgpt.com/docs/agent-configuration/agents-md) |
| GitHub Copilot | Oui, plusieurs fichiers dans le dépôt, le plus proche l'emporte. La page cite l'agent cloud et la revue de code ; elle ne dit pas pour les autres surfaces (chat de l'éditeur) | [doc GitHub](https://docs.github.com/en/copilot/how-tos/configure-custom-instructions/add-repository-instructions) |
| Windsurf (désormais documenté sous Devin) | Oui, racine et sous-dossiers | [doc](https://docs.devin.ai/desktop/cascade/memories) |
| opencode | Oui, avec repli sur `CLAUDE.md` | [doc](https://opencode.ai/docs/rules) |
| Gemini CLI | **Non par défaut** (`GEMINI.md`). À configurer avec `context.fileName`. La doc affirme aussi que Gemini CLI a été remplacé par Antigravity CLI le 18 juin 2026 : non vérifié ailleurs | [doc](https://geminicli.com/docs/cli/gemini-md/) |
| Cursor | **Non vérifié** : la page de documentation n'a pas pu être lue | |
| Aider | **Non vérifié** : la doc lue ne mentionne pas `AGENTS.md` (il charge `CONVENTIONS.md` avec `--read`) | [doc](https://aider.chat/docs/usage/conventions.html) |
| Claude Code | Sans objet ici (il a son propre plugin). Il lit `AGENTS.md` seulement s'il n'y a pas de `CLAUDE.md` | [doc](https://code.claude.com/docs/en/memory) |

Aucun outil lu ne documente qu'il suit les liens Markdown d'un `AGENTS.md` vers d'autres fichiers. L'adaptateur ne s'y fie donc pas : il donne une consigne explicite de lire le fichier, ce que n'importe quel agent qui sait lire des fichiers peut faire.

## Mode non interactif, pour tester

D'après la documentation de chaque outil. **Aucune de ces commandes n'a été essayée** : seul Claude Code est installé sur la machine de développement.

| Outil | Commande documentée |
| --- | --- |
| Claude Code | `claude -p "<prompt>"` |
| Codex | `codex exec "<prompt>"` (cité en exemple dans la doc) |
| Gemini CLI | `gemini -p "<prompt>"` (option `--prompt` ; l'exemple complet est une supposition) |
| opencode | `opencode run "<prompt>"` |
| Aider | `aider --message "<prompt>"` |

## Avancement

1. **Noyau séparé : fait.** `noyau/` contient la pédagogie, `adaptateurs/<outil>/` ce qui est propre à chaque outil, `scripts/generer.sh` produit les fichiers. La CI vérifie que le généré est à jour.
2. **Adaptateur pour les IA qui lisent `AGENTS.md` : fait.** `agents-md/AGENTS.md` est un court bloc à fusionner dans le `AGENTS.md` du projet ; `agents-md/professeur-mentor/` contient les instructions complètes, que le bloc demande de lire. Le choix du mode se fait en langage naturel après le mot-clé `professeur`. Sans hook, l'état se lit à l'activation, pas au démarrage de la session.
3. **Installation : `scripts/installer-agents-md.sh <projet>`**, qui crée ou met à jour le bloc sans toucher au reste du fichier.
4. **Tests hors `claude plugin eval` : outillés, pas exécutés.** `scripts/preparer-eval.sh <cas> <dossier>` crée le projet fictif d'un cas, y installe l'adaptateur et affiche le message à envoyer et les graders à appliquer. Il reste à rejouer les cas à la main avec une autre IA : ça n'a pas été fait.
5. **README : fait**, avec seulement ce qui est vérifié ci-dessus.

## Ce qu'on ne sait pas encore

- **Si une IA suit vraiment la consigne** « lis `.professeur-mentor/routeur.md` puis les fichiers de mode » aussi fidèlement que Claude Code suit un skill. C'est l'hypothèse centrale de l'adaptateur, et personne ne l'a testée.
- **Le comportement pédagogique** hors Claude Code : les règles (« c'est l'utilisateur qui fait », pas de solution) dépendent de la façon dont le modèle les respecte.
