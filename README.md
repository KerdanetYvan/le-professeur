# Professeur

Plugin Claude Code qui adopte une posture de mentor : il t'explique les concepts **au moment où ton projet les rencontre**, ancrés dans le code en cours, puis garde la trace de ce que tu as compris.

Principe : le projet avance en continu. Pas de cours préalable, pas de longue digression.

## Utilisation

| Commande | Effet |
| --- | --- |
| `/professeur` | Le Professeur choisit la posture adaptée au contexte (erreur récente → debug, exercice ou étape terminés → revue, sinon découverte). La revue suit d'elle-même chaque mise en pratique ; en autonomie, une revue d'étape est proposée avant le commit. |
| `/professeur cadrer` | Temps de recul avant un nouveau bout de projet : ce qu'il va demander d'apprendre. Calibre aussi ton profil au premier lancement. |
| `/professeur cheatsheet <sujet>` | Génère ou complète une fiche récap réutilisable sur n'importe quel projet (`React`, `les hooks React`...). Les points clés pas encore vus y sont signalés. |
| `/professeur decouverte` · `debug` · `revue` | Force une posture précise. |

Rien ne se déclenche tout seul : le contexte est chargé au démarrage de session, mais l'activation reste explicite.

> La forme longue `/professeur:professeur` fonctionne aussi (nom complet du skill dans le plugin).

## Où sont stockées les données

**Dans le projet** — `.professeur/` (versionné par défaut)

- `profil.md`, `progression.md` : ton bagage et l'état de chaque concept (Déclaré / Confirmé / Infirmé).
- `cache/` : fichiers éphémères, ignorés par git via `.professeur/.gitignore`.

Pour ne rien versionner (repo partagé, repo client...), désactive l'option **Versionner la progression** dans `/config` ou via `/plugin configure professeur@professeur-local`.

**Sur ta machine** — `~/.claude/professeur/` (hors repo, survit aux projets)

- `projets.md` : index des projets suivis.
- `cheatsheets/<techno>/<point>.md` : les cheatsheets.

Claude Code protège `~/.claude/` : la première écriture de chaque session (cheatsheet, index des projets) demande ta confirmation. Choisis « autoriser pour cette session » pour ne pas être redemandé.

## Installation locale

Pour tester sans installer :

```bash
claude --plugin-dir "chemin/vers/le-professeur"
```

Pour l'installer durablement depuis ce dossier :

```text
/plugin marketplace add chemin/vers/le-professeur
/plugin install professeur@professeur-local
```

## Structure

```text
.claude-plugin/
  plugin.json         manifeste
  marketplace.json    marketplace locale (un seul plugin)
skills/professeur/
  SKILL.md            routeur : lit l'état, choisit le mode
  modes/              une posture par fichier
  reference/etat.md   format du profil et de la progression
hooks/
  hooks.json          SessionStart
  charger-etat.sh     injecte le profil et un résumé de la progression
```

Le hook demande `bash` : présent d'office sur macOS et Linux, fourni par Git for Windows sur Windows.
