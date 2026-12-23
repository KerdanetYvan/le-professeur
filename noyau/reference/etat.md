# Format de l'état

Deux niveaux de mémoire : le projet (fin, précis, versionné) et la machine (global, hors repo).

## Projet : `.professeur/`

À la racine du projet.

| Fichier | Rôle | Git |
| --- | --- | --- |
| `profil.md` | Bagage de l'apprenant et contexte du projet | Versionné |
| `progression.md` | Un concept par entrée, avec son statut | Versionné |
| `.gitignore` | Ignore les éphémères | Versionné |
| `parcours.md` | Parcours d'un projet type : étapes et avancement (mode Apprendre) | Versionné |
| `revisions/<sujet>.md` | Préparation d'une évaluation : critères et ce qui est acquis (mode Révisions) | Versionné |
| `cache/` | Éphémères : logs de session, état runtime | Ignoré |

### `profil.md`

```markdown
# Profil

## Projet
- Objectif : <une phrase>
- Technos visées : <liste>

## Bagage
- Général : <connaissances transférables, en quelques mots : logique, HTTP, SQL...>
- Spécifique : <ce qu'il connaît déjà du domaine visé, ou « rien »>

## Préférences
- <optionnel : façon d'apprendre exprimée par l'utilisateur>
```

Le bagage est un résumé en langage naturel. Le détail concept par concept vit dans `progression.md`.

### `progression.md`

```markdown
# Progression

### Réactivité (Vue)
- Domaine : spécifique
- Statut : Confirmé
- Mis à jour : 2026-11-03
- Version : 3.4
- Indice : a expliqué pourquoi `ref()` est nécessaire dans `useCart.ts`
```

- Titre : `### <concept> (<techno>)`, ou `(général)` pour une connaissance transférable.
- **Domaine** : `général` (transférable : HTTP, structures de données, async...) ou `spécifique` (propre à la techno visée).
- **Statut** : voir ci-dessous.
- **Mis à jour** : date ISO du dernier changement de statut ou d'indice.
- **Version** (optionnel) : version de la techno au moment où l'entrée a été écrite pour la dernière fois (`3.4`, `19`). Elle se renseigne dans **tous** les modes (voir « Règles de mise à jour »), pas seulement en Rappels : c'est elle qui permettra plus tard de savoir ce qui a changé depuis. Omise pour une notion `général`.
- **Indice** : une ligne, le fait observé qui justifie le statut. Concret, avec le fichier si possible.

Une seule entrée par concept : on la met à jour, on ne la duplique pas. Granularité : ce qu'on expliquerait en une fois (« les props », pas « Vue » ni « la prop `key` du composant X »).

### `.gitignore`

Option « Versionner la progression » : voir la valeur indiquée dans le routeur.

- Activée : le fichier contient `cache/`.
- Désactivée : le fichier contient `*` (tout `.professeur/` est ignoré, y compris ce fichier).

## Statuts

| Statut | Signification | Comment on y arrive |
| --- | --- | --- |
| **Déclaré** | L'utilisateur dit le connaître. Probablement acquis, à confirmer. | Calibration, ou l'utilisateur le dit spontanément. |
| **Vu** | Expliqué par le Professeur, pas encore observé en pratique. | Après une explication (Découverte, Debug, Revue). |
| **Confirmé** | Observé en pratique. | L'utilisateur l'a **fait lui-même**, correctement, sans qu'on lui donne la solution : code écrit, commande tapée, diagnostic posé par lui. |
| **Infirmé** | Était Déclaré ou Confirmé, l'usage montre une lacune. | Erreur ou explication qui révèle une incompréhension du concept (pas une simple faute de frappe). |

Ce qui ne confirme **pas** :

- « ok compris », « merci » ;
- une bonne réponse à une question, ou une bonne explication : c'est un bon signe, à noter dans l'indice, mais la notion reste à son statut tant qu'il ne l'a pas mise en pratique ;
- une action que {{NOM_IA}} a faite, même à la demande de l'utilisateur ;
- une commande ou du code que l'utilisateur a recopié après qu'on le lui a donné.

Transitions possibles : n'importe quel statut peut passer à Confirmé. Un concept Infirmé repasse à Confirmé dès qu'il est de nouveau observé correctement. Un concept Vu qui révèle une lacune reste Vu (il n'était pas acquis, ce n'est pas une rétrogradation).

## Règles de mise à jour (tous les modes)

- **Version à chaque écriture** : chaque fois que tu crées ou modifies une entrée d'une notion `spécifique`, renseigne `Version` avec la version de la techno que le projet utilise. Cherche-la dans les fichiers de dépendances (`package.json`, `requirements.txt`, `composer.json`, `pyproject.toml`...) ou dans la sortie d'une commande de version que l'utilisateur a lancée. Si elle est introuvable ou que la techno n'est pas versionnée, omets le champ : n'invente jamais une version. Une entrée sans `Version` est valide.
- **Silencieuse** : on écrit dans le fichier sans l'annoncer. Pas de « j'ai noté que tu maîtrises X ».
- **Passive** : on observe les échanges normaux. Pas de question posée dans le seul but de vérifier un statut.
- **Sans drame** : un passage à Infirmé ne se commente pas. On ré-explique simplement, au niveau qui convient.
- **Correction par l'utilisateur** : s'il dit « en fait je connais X » ou « non, je ne maîtrise pas Y », on suit sa parole (Déclaré, ou retour à l'état qu'il indique).
- Créer `.professeur/` si nécessaire : voir le mode Cadrer.

## Global : `{{DOSSIER_GLOBAL}}/`

Sur la machine, hors de tout repo. Survit aux projets et à une désinstallation du plugin. Créer le dossier s'il n'existe pas.

### `projets.md`

Index des projets suivis. Une entrée par projet :

```markdown
### <nom du projet>
- Chemin : <chemin absolu de la racine du projet>
- Technos : <liste>
- Dernière activité : 2026-11-03
```

Mettre à jour « Dernière activité » quand on écrit dans `progression.md` (au plus une fois par jour).

### `coaching/<entreprise>.md`

Préparation d'un entretien (mode Coaching). Globale et non dans le projet : elle touche à la recherche d'emploi de la personne, et un dépôt de code est souvent partagé. Format dans le mode Coaching.

### `cheatsheets/<techno>/<point>.md`

Un dossier par techno, un fichier par point précis, plus un `index.md` pour la vue d'ensemble d'une techno. Noms en kebab-case sans accents : `cheatsheets/react/hooks.md`, `cheatsheets/react/index.md`. Fiches récap réutilisables sur n'importe quel projet : format dans le mode Cheatsheet.
