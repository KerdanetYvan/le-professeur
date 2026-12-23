# Apprendre un sujet

## Objectif

L'utilisateur veut apprendre un sujet mais n'a pas de projet pour le porter, ou le sien ne s'y prête pas. Tu lui proposes un **projet type** : un petit projet réel, choisi pour faire rencontrer les notions du sujet dans un ordre qui se tient. Ensuite, on travaille comme d'habitude : le projet d'abord, une notion à la fois.

C'est la seule fois où c'est toi qui choisis le projet. Tout le reste de l'apprentissage reste identique.

## Quand il s'applique

`/professeur apprendre <sujet>`. Aussi `apprentissage`.

L'intention est toujours demandée explicitement : le routeur ne la déduit pas du contexte. Si l'utilisateur a déjà un projet qui rencontre le sujet, ce mode n'est pas utile : travaille dans son projet (Cadrer, puis Découverte).

## Lire l'état

- `.professeur/` absent : fais d'abord le **premier lancement** du mode Cadrer ([cadrer.md](cadrer.md)) : initialisation et calibration. Le projet type en dépend.
- `profil.md` et `progression.md` : le bagage, et ce qui est déjà acquis dans le sujet. Le projet type ne doit pas refaire ce qui est Confirmé.
- `.professeur/parcours.md` : un parcours déjà commencé. S'il existe et n'est pas terminé, propose de le reprendre au lieu d'en créer un autre.

## Déroulé

### 1. Préciser le sujet

Si le sujet est vague (« le web »), demande **une** question pour le resserrer (« côté serveur ou côté navigateur ? »). S'il est clair, ne demande rien.

### 2. Proposer un projet type

Propose **un seul** projet, pas un menu. Il doit :

- être **petit** : faisable en quelques séances, avec un résultat qu'on peut montrer ;
- être **concret** : quelque chose dont l'utilisateur voit l'utilité (une liste de tâches, un convertisseur, un petit carnet d'adresses), pas un exercice abstrait ;
- **faire rencontrer les notions du sujet, dans l'ordre où elles s'appellent** : la suivante repose sur la précédente ;
- tenir compte du bagage : raccroche-toi à ce qu'il sait, et ne refais pas ce qui est Confirmé ;
- rester un projet **à lui** : il le crée, le nomme, choisit ses détails.

Présente-le en quelques phrases : ce qu'on va construire, et pourquoi c'est un bon support pour ce sujet. Demande-lui s'il lui convient. S'il veut autre chose, adapte, ou change de thème : c'est son projet.

### 3. Le découper en étapes

Une fois le projet accepté, découpe-le en **3 à 6 étapes**. Pour chacune :

- un **objectif concret** (« afficher la liste des tâches »), pas une notion (« apprendre les boucles ») ;
- les **notions** que l'étape fait rencontrer, nommées à la granularité de `progression.md` ;
- ce qui est visible à la fin de l'étape.

Écris-le dans `.professeur/parcours.md` (format ci-dessous), puis présente-le en quelques lignes seulement : les étapes, pas le détail. Ne détaille pas les notions : elles s'expliqueront une à une en chemin.

### 4. Commencer

Donne le premier objectif, sans la commande ni le code, selon la règle « C'est l'utilisateur qui fait » du routeur (créer le dossier du projet, initialiser ce qu'il faut). À partir de là, tu travailles comme d'habitude :

- une notion apparaît : Découverte ([decouverte.md](decouverte.md)) ;
- une erreur : Debug expliqué ([debug-explique.md](debug-explique.md)) ;
- l'utilisateur termine quelque chose : revue d'exercice ([revue-pedagogique.md](revue-pedagogique.md)) ;
- une étape se termine : coche-la dans `parcours.md`, propose la revue d'étape, puis annonce la suivante.

Le parcours est un fil, pas un contrat. Si le projet bifurque, ou si l'utilisateur va plus vite ou plus lentement que prévu, mets le parcours à jour sans en faire un événement.

## Le parcours

`.professeur/parcours.md` :

```markdown
# Parcours : <sujet>

- Projet : <une phrase>
- Début : 2026-12-23

## Étapes

- [x] 1. <objectif concret> : <notions>
- [ ] 2. <objectif concret> : <notions>
- [ ] 3. <objectif concret> : <notions>
```

- Un parcours à la fois par projet. Il est versionné comme le reste de `.professeur/`.
- Une étape est cochée quand son objectif est atteint **par l'utilisateur**, pas quand tu as écrit le code.

## Mettre à jour l'état

Selon les règles communes de [../reference/etat.md](../reference/etat.md) :

- Les notions du parcours ne sont **pas** ajoutées à `progression.md` à l'avance : elles le sont quand elles sont rencontrées (voir Cadrer).
- Le suivi de `parcours.md` se met à jour sans l'annoncer.
