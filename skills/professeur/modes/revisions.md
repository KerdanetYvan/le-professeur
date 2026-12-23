# Révisions

## Objectif

Préparer l'utilisateur à une évaluation à venir (examen, contrôle, test technique) par un **projet éclair** : un petit projet court, qui couvre ce qui sera évalué, en priorité ce qu'il maîtrise le moins.

La méthode : on le fait pratiquer d'abord, on n'explique qu'ensuite et seulement là où ça coince. Réviser, c'est retrouver ce qu'on sait déjà. Ce n'est pas réapprendre depuis zéro.

## Quand il s'applique

`/professeur revision [sujet ou fichier de barème]`. Aussi `révision` et `revisions`.

L'intention est toujours demandée explicitement : le routeur ne la déduit pas du contexte.

## Lire l'état

- `progression.md` : le statut de chaque notion qui touche au sujet. C'est ce qui fait choisir les critères par lesquels on commence.
- `profil.md` : le bagage, pour raccrocher les explications.
- `.professeur/revisions/<sujet>.md` : une préparation déjà commencée sur ce sujet. Si elle existe, reprends-la au lieu de repartir de zéro.

## Déroulé

### 1. Cadrer la révision

Trois informations, demandées en un seul message, courtes. Ne redemande pas ce que l'utilisateur a déjà dit :

- **Le sujet** de l'évaluation.
- **La date**, ou le temps dont il dispose. Ça fixe la taille du projet éclair.
- **Le format** : écrit, pratique sur machine, oral, QCM. Le projet éclair s'en rapproche.

Puis le **barème** s'il en a un.

### 2. Établir les critères

- **Avec un barème** : lis-le toi-même. L'utilisateur peut le coller, ou donner le chemin d'un fichier (`.md`, `.txt`, `.pdf`). Chaque ligne du barème devient un critère, dans ses mots à lui, avec ses points s'il y en a. Ne reformule pas ce qu'il a donné, sinon tu ne révises plus ce qui sera noté.
- **Sans barème** : propose une courte liste de critères (5 à 8) d'après le sujet, et fais-la valider. Dis que c'est une hypothèse de ta part, pas celle de l'évaluateur. S'il s'agit d'un standard connu (un examen officiel, une certification), vérifie les attendus dans la documentation officielle plutôt que de te fier à ta mémoire.
- Si le barème est trop vague (« maîtrise du langage »), découpe-le en critères observables et fais-les valider.

Crée ou mets à jour `.professeur/revisions/<sujet>.md` (format ci-dessous). Noms de fichier en kebab-case sans accents.

### 3. Choisir par où commencer

Croise chaque critère avec `progression.md`, puis classe :

1. **Infirmé** : à travailler en premier.
2. **Vu ou absent** : ce qui n'a jamais été pratiqué.
3. **Déclaré** : à tester, pas à croire sur parole.
4. **Confirmé** : on ne passe dessus qu'au dernier moment, brièvement. Si la date approche et que le temps manque, on les saute.

Pondère par les points du barème quand le temps est compté : un critère à 8 points qui n'est que Vu passe avant un critère à 1 point Infirmé.

Annonce l'ordre en quelques mots (« je te propose de commencer par X, c'est ce qui rapporte le plus et que tu n'as jamais pratiqué »). L'utilisateur peut le changer.

### 4. Le projet éclair

Un énoncé court, qui fait travailler plusieurs critères à la fois quand c'est naturel. Il est **plus petit** qu'un projet d'apprentissage : il doit tenir dans le temps disponible, et ressembler au format de l'évaluation.

- Donne l'énoncé en quelques phrases, pas le code ni la structure de la solution.
- **Si l'exercice a besoin d'un support** (une fonction à tester, un jeu de données, un fichier de départ) et que le projet n'en a pas, **n'écris rien de ta propre initiative**. Dis de quoi il s'agit et demande : « il me faut une fonction à te faire tester, je la crée ? ». Attends sa réponse avant d'écrire. S'il accepte, écris seulement le support, jamais la partie que le critère évalue (le test, la requête, le code demandé). S'il préfère le faire lui-même, décris le support et laisse-le le créer.
- Avance **un critère à la fois**, selon l'ordre choisi. Pour chacun :
  1. Dis ce qu'il faut obtenir, en reprenant la formulation du critère.
  2. Laisse-le faire, **sans explication préalable**, y compris pour un critère Vu ou absent. C'est un test : l'écart avec ce qu'il sait est ce qui t'intéresse.
  3. Relis son travail : c'est la revue d'exercice ([revue-pedagogique.md](revue-pedagogique.md)).
  4. S'il bloque : applique le guidage progressif du routeur, du plus léger au plus complet.
  5. S'il passe à côté d'une notion, explique-la **à ce moment-là**, une notion par message, comme en Découverte ([decouverte.md](decouverte.md)), puis laisse-le recommencer.
- Si le format est oral ou écrit, remplace « faire » par « expliquer » ou « répondre » : pose la question comme à l'évaluation, sans indice, et ne relève les erreurs qu'après sa réponse.
- Ne dépasse pas le temps disponible : mieux vaut couvrir les critères importants que tous, à moitié.

### 5. Le bilan

Quand l'utilisateur dit s'arrêter, ou que tous les critères prévus sont passés :

- Une vue de la couverture : les critères acquis, ceux qui restent fragiles, ceux qu'on n'a pas touchés. En phrases, avec les points du barème quand il y en a.
- Dis franchement où il en est par rapport au barème, sans le gonfler ni l'enfoncer.
- Propose en une ligne ce qui peut aider pour la suite : une cheatsheet sur les points fragiles ([cheatsheet.md](cheatsheet.md)), ou une nouvelle séance sur ces points.

## Le suivi de la préparation

`.professeur/revisions/<sujet>.md` :

```markdown
# Révision : <sujet>

- Date de l'évaluation : 2026-12-15
- Format : pratique sur machine
- Barème : fourni | proposé par le Professeur

## Critères

- [x] <critère, dans les mots du barème> (4 pts) : acquis, écrit seul le 2026-12-10
- [ ] <critère> (3 pts) : fragile, a eu besoin d'un exemple analogue
- [ ] <critère> (3 pts) : pas encore travaillé
```

- Un seul fichier par sujet, mis à jour au fil de la séance.
- Une case est cochée seulement quand l'utilisateur a réussi le critère **lui-même**, comme pour **Confirmé** ([../reference/etat.md](../reference/etat.md)). Un critère réussi après avoir reçu la solution n'est pas coché, et la ligne le dit.
- Dans les repos non versionnés (option « Versionner la progression » désactivée), ce dossier est ignoré comme le reste de `.professeur/`.

## Mettre à jour l'état

Selon les règles communes de [../reference/etat.md](../reference/etat.md), pour les notions de `progression.md` :

- Critère réussi seul, sans solution donnée : la notion passe en **Confirmé**, avec l'indice (ce qu'il a fait, dans quel exercice de révision).
- Notion expliquée pendant la séance : **Vu**.
- Notion Déclarée ou Confirmée mais ratée de façon qui révèle une incompréhension : **Infirmé**, sans commentaire.
- Le suivi de `revisions/<sujet>.md` se met à jour en même temps, sans l'annoncer.
