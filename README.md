# Professeur

[![CI](https://github.com/KerdanetYvan/le-professeur/actions/workflows/ci.yml/badge.svg)](https://github.com/KerdanetYvan/le-professeur/actions/workflows/ci.yml)
[![Licence MIT](https://img.shields.io/badge/licence-MIT-blue.svg)](LICENSE)

Plugin Claude Code qui fait de Claude un **mentor** : il t'explique les notions au moment où ton projet les rencontre, te laisse faire toi-même et garde la trace de ce que tu as compris.

> **In English:** *Professeur* is a French-speaking Claude Code plugin that turns Claude into a "project-first" mentor. Instead of writing your code, it explains each concept when your project needs it, asks you how you would do it, lets you do it yourself, reviews what you wrote, and tracks what you have actually mastered. Conversations are in French by default.

## Le principe

- **Le projet d'abord.** Pas de cours préalable : chaque explication porte sur ce que ton code rencontre maintenant, dans tes fichiers.
- **C'est toi qui fais.** Le Professeur ne tape pas les commandes à ta place et ne te donne pas de code prêt à coller. Il te dit ce qu'il faut obtenir, te demande comment tu t'y prendrais, et ne monte d'un cran que si tu bloques : un indice, puis un exemple analogue sur un autre sujet, puis la forme générale, et en dernier recours la solution. S'il fait quelque chose à ta place, c'est parce que tu le lui as demandé explicitement.
- **Une notion à la fois.** Il te pose une question avant d'expliquer, et ne passe à la suite que lorsque c'est compris.
- **Il relit ce que tu fais.** Quand tu as fini un exercice, il lit ton code et en fait la revue, sans attendre que tu la demandes. Quand tu avances seul, il te propose une revue de l'étape avant le commit.
- **Il sait où tu en es.** Chaque notion rencontrée a un statut, et il ajuste la profondeur de ses explications en fonction :

| Statut | Signification |
| --- | --- |
| **Déclaré** | Tu as dit la connaître. Il fait juste un rappel. |
| **Vu** | Il te l'a expliquée, tu ne l'as pas encore pratiquée. |
| **Confirmé** | Tu l'as mise en pratique toi-même, correctement, sans qu'on te donne la solution. Il te donne directement la commande. |
| **Infirmé** | Tu la disais acquise, mais l'usage a montré une lacune. Il la réexplique. |

Dire « ok compris » ou bien répondre à une question ne suffit pas à confirmer une notion : il faut l'avoir faite.

## À quoi ça ressemble

```text
> /professeur Je vais commencer la page de connexion. Il me faut une branche pour ça, non ?

  Oui, bonne idée. Une branche, c'est une ligne de travail à part : tu vas
  toucher à plusieurs fichiers pour la connexion, et tant que ce n'est pas
  fini, tu ne veux pas que main soit dans un état cassé. Si tout part de
  travers, tu abandonnes la branche et main n'a pas bougé.

  Tu as déjà fait des commits ici. Comment tu t'y prendrais pour créer une
  branche et te placer dessus ?
```

## Installation

Prérequis :

- Une version récente de Claude Code (testé avec la 2.1.318).
- `bash`, pour le hook de démarrage. Il est présent d'office sur macOS et Linux, et fourni par [Git for Windows](https://git-scm.com/downloads/win) sur Windows.

Depuis un terminal :

```bash
claude plugin marketplace add KerdanetYvan/le-professeur
claude plugin install professeur@kerdanety
```

Ou depuis une session Claude Code :

```text
/plugin marketplace add KerdanetYvan/le-professeur
/plugin install professeur@kerdanety
```

Pour recevoir les nouvelles versions : `claude plugin update professeur@kerdanety`. Tu peux aussi activer la mise à jour automatique dans `/plugin`, onglet **Marketplaces**.

## Utilisation

| Commande | Effet |
| --- | --- |
| `/professeur` | Le Professeur choisit la posture qui convient : debug s'il y a une erreur récente, revue si tu viens de finir un exercice ou une étape, découverte sinon. Ajoute une question libre si tu veux : `/professeur pourquoi on met un __init__.py ?` |
| `/professeur cadrer` | Temps de recul avant un nouveau bout de projet : ce qu'il va demander d'apprendre et par quoi commencer. Au premier lancement sur un projet, il calibre aussi ton profil en quelques questions. |
| `/professeur decouverte` | Expliquer une notion rencontrée dans le code. |
| `/professeur debug` | Comprendre une erreur et sa cause, puis la corriger toi-même. |
| `/professeur revue [fichier]` | Revue pédagogique de tes changements depuis le dernier commit, ou du fichier indiqué. |
| `/professeur apprendre <sujet>` | Tu veux apprendre un sujet mais tu n'as pas de projet : il te propose trois projets type (que tu peux garder pour ton portfolio) ou te laisse décrire ton idée, puis le découpe en étapes et on avance comme d'habitude. |
| `/professeur rappel [techno ou notion]` | Remise à niveau sur une techno oubliée ou qui a changé : tu retrouves ce que tu retiens, il t'indique ce qui est resté vrai et ce qui a bougé depuis, puis tu pratiques. |
| `/professeur revision [sujet ou fichier de barème]` | Prépare une évaluation avec un projet éclair. Si tu donnes le barème, le projet est calé dessus. Il commence par ce que tu maîtrises le moins, et te fait pratiquer avant d'expliquer. |
| `/professeur coaching [entreprise ou poste]` | Prépare un entretien. Il te demande ce que tu sais de l'offre, du site et de l'entreprise, complète par une recherche web (sources citées), croise les attendus avec ce que tu maîtrises, puis te propose un plan et des exercices techniques. Il peut aussi te poser un mini-entretien de 5 à 10 questions sur les termes. |
| `/professeur cheatsheet <sujet>` | Fiche récap réutilisable sur n'importe quel projet (`pytest`, `les hooks React`...). Les points clés que tu n'as pas encore vus y sont signalés. |

Rien ne se déclenche tout seul : le contexte est chargé au démarrage de la session, mais le mentor ne prend la main que quand tu tapes `/professeur`. La forme longue `/professeur:professeur` fonctionne aussi.

## Utilisation avec une autre IA

Le Professeur est d'abord un plugin Claude Code, mais sa pédagogie est écrite à part (`noyau/`) et un adaptateur existe pour les IA qui lisent un fichier `AGENTS.md`. **Il n'a pas encore été essayé avec une autre IA** : c'est expérimental.

```bash
git clone https://github.com/KerdanetYvan/le-professeur
bash le-professeur/scripts/installer-agents-md.sh /chemin/vers/ton/projet
```

Le script ajoute un court bloc à l'`AGENTS.md` de ton projet (sans toucher au reste) et copie les instructions dans `.professeur-mentor/`. Ensuite, commence ton message par le mot `professeur` : `professeur révision bareme.md`, `professeur apprendre SQL`, `professeur rappel React`. Sans ce mot, l'IA travaille normalement.

D'après leur documentation officielle, lisent `AGENTS.md` : Codex, GitHub Copilot, Windsurf et opencode. Gemini CLI demande un réglage (`context.fileName`). Cursor et Aider n'ont pas pu être vérifiés. Le détail et les sources sont dans [docs/multi-ia.md](docs/multi-ia.md).

Différences avec Claude Code : pas de commande `/professeur` (le mode se choisit en langage naturel), pas de chargement automatique de ta progression au démarrage (elle est lue quand tu appelles le Professeur), et pas de réglage « Versionner la progression ».

## Tes données

Tout reste sur ta machine, en Markdown lisible et modifiable à la main. Le plugin n'envoie rien ailleurs que dans ta conversation avec Claude.

**Dans le projet : `.professeur/`**

- `profil.md` : ton bagage et l'objectif du projet.
- `progression.md` : une entrée par notion, avec son statut et le fait observé qui le justifie.
- `cache/` : fichiers éphémères, ignorés par git.

Ce dossier est versionné par défaut, ce qui te permet de retrouver ta progression sur une autre machine. Pour un repo partagé ou un repo client, désactive l'option **Versionner la progression** dans `/config` ou avec `/plugin configure professeur@kerdanety` : tout `.professeur/` sera alors ignoré par git.

**Sur ta machine : `~/.claude/professeur/`**

- `projets.md` : l'index des projets suivis.
- `cheatsheets/<techno>/<point>.md` : tes fiches récap.
- `coaching/<entreprise>.md` : la préparation d'un entretien. Elle est ici et non dans le projet, car elle concerne ta recherche d'emploi et un dépôt de code est souvent partagé.

Claude Code protège le dossier `~/.claude/`. La première écriture de chaque session (une fiche, l'index des projets) te demande donc une confirmation. Choisis « autoriser pour cette session » pour ne pas être redemandé.

## Limites de la v1

- La progression est suivie projet par projet. Une notion confirmée sur un projet n'est pas encore reconnue sur les autres.
- Le « sujet d'abord » passe par un projet type (`/professeur apprendre`) : il n'y a pas de cours sans projet.
- Les explications sont en français par défaut.

Les évolutions prévues sont listées dans le [CHANGELOG](CHANGELOG.md) au fil des versions. Les retours et les idées sont les bienvenus dans les [issues](https://github.com/KerdanetYvan/le-professeur/issues).

## Développement

```text
.claude-plugin/
  plugin.json          manifeste du plugin
  marketplace.json     marketplace « kerdanety » (ce repo en est la source)
noyau/                 la pédagogie, indépendante de l'outil : c'est ici qu'on modifie
  routeur.md           lit l'état, choisit le mode, règles d'enseignement
  modes/               une posture par fichier (cadrer, decouverte, debug, revue, apprendre, rappels, revisions, coaching, cheatsheet)
  reference/etat.md    format du profil, de la progression et des statuts
adaptateurs/
  claude-code/         ce qui est propre à Claude Code : en-tête du skill, valeurs des marqueurs {{...}}
  agents-md/           idem pour les IA qui lisent AGENTS.md
scripts/                generer.sh (noyau vers adaptateurs), installer-agents-md.sh, preparer-eval.sh
skills/professeur/     GÉNÉRÉ, ne pas modifier à la main (c'est ce que Claude Code charge)
agents-md/             GÉNÉRÉ : bloc AGENTS.md et instructions pour les autres IA
hooks/
  hooks.json           SessionStart
  charger-etat.sh      injecte le profil et un résumé de la progression
tests/                 tests du hook et du noyau
evals/                 suite d'évals claude plugin eval
```

**Modifier le comportement du Professeur** : édite les fichiers de `noyau/`, puis lance `bash scripts/generer.sh`. Le résultat dans `skills/professeur/` est versionné (c'est lui que Claude Code installe), et la CI échoue s'il n'est pas à jour. Le noyau ne doit rien contenir de propre à un outil : un nom de commande, un chemin ou une variable passe par un marqueur `{{NOM}}`, dont `adaptateurs/<outil>/valeurs.env` donne la valeur.

Pour tester tes modifications sans installer le plugin :

```bash
claude --plugin-dir ./le-professeur
```

Pour vérifier le plugin, comme le fait la CI :

```bash
claude plugin validate --strict .
bash tests/charger-etat.test.sh
bash scripts/generer.sh --verifier
bash tests/noyau.test.sh
bash tests/agents-md.test.sh
```

Le comportement pédagogique se vérifie avec les évals, à lancer à la main avant une release (voir [evals/README.md](evals/README.md)) :

```bash
claude plugin eval . --ablation none --scaffold --allow-tools Write Edit
```

Pour publier une version :

1. Incrémenter `version` dans `.claude-plugin/plugin.json`, sinon les utilisateurs ne reçoivent pas la mise à jour.
2. Compléter le [CHANGELOG](CHANGELOG.md).
3. Pousser sur `main`, puis taguer avec `claude plugin tag --push`.

## Licence

[MIT](LICENSE)
