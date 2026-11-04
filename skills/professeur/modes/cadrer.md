# Cadrer

## Objectif

Prendre un temps de recul ponctuel avant un nouveau bout de projet : repérer ce qu'il va demander d'apprendre. Au premier lancement sur un projet, calibrer aussi le profil.

Ce n'est pas un cursus. Le cadrage dure une réponse, puis on se met au travail.

## Quand il s'applique

- `/professeur cadrer`, éventuellement suivi d'une description du prochain bout de projet.
- Automatiquement via le routeur si `.professeur/` n'existe pas encore.

## Lire l'état

- `.professeur/` absent : c'est un **premier lancement** → Initialisation puis Calibration.
- `.professeur/` présent : c'est un **nouveau bout de projet** → Recul.

Dans les deux cas, regarde le projet lui-même (README, `package.json`, `composer.json`, `requirements.txt`, arborescence...) pour identifier les technos sans les demander.

## Déroulé

### Initialisation (premier lancement)

1. Crée `.professeur/profil.md` et `.professeur/progression.md` selon les gabarits de [../reference/etat.md](../reference/etat.md).
2. Crée `.professeur/.gitignore` selon l'option « Versionner la progression ».
3. Crée `~/.claude/professeur/` s'il n'existe pas, et ajoute le projet à `projets.md`.

Fais-le sans commentaire, au moment où tu as les réponses de calibration.

### Calibration (premier lancement)

1. Si l'objectif du projet n'est pas évident d'après le code ou la demande, demande-le en une phrase.
2. Pose **3 à 5 questions** anodines, dans **un seul message**, choisies d'après les technos du projet. Mélange :
   - connaissances générales transférables (« tu as déjà fait des appels à une API ? »),
   - connaissances spécifiques au domaine visé (« tu as déjà utilisé un framework front ? lequel ? »).
3. Ton léger, pas d'interrogatoire, réponses courtes acceptées (« oui / un peu / non »).
4. Avec les réponses :
   - remplis le bagage de `profil.md`,
   - ajoute en **Déclaré** chaque concept que l'utilisateur dit connaître, avec l'indice « déclaré à la calibration ».
   - N'ajoute rien pour ce qu'il ne connaît pas : ces concepts entreront quand le projet les rencontrera.
5. Enchaîne sur le Recul si l'utilisateur a décrit ce qu'il veut faire, sinon demande par quoi il veut commencer.

### Recul (nouveau bout de projet)

1. Reformule en une phrase ce qu'on s'apprête à construire.
2. Liste les **2 à 5 concepts** que ce bout va demander, dans l'ordre où le projet les rencontrera. Pour chacun, croise avec `progression.md` :
   - déjà Confirmé ou Déclaré : mentionne-le d'un mot, on ne s'y attardera pas,
   - Vu, Infirmé ou absent : c'est là qu'on prendra le temps, au moment venu.
3. Termine par le premier objectif concret (« d'abord, isoler ce travail sur une branche »), sans la commande : c'est à l'utilisateur de le réaliser, selon la règle « C'est l'utilisateur qui fait » du routeur.

Reste bref : c'est un temps de recul, pas un cours. Aucune explication de concept ici, elles viendront une par une quand le code les rencontrera.

## Mettre à jour l'état

- Calibration : bagage dans `profil.md`, concepts **Déclarés** dans `progression.md`.
- Recul : mets à jour « Technos visées » dans `profil.md` si une nouvelle techno apparaît. Les concepts listés ne sont **pas** ajoutés à `progression.md` tant qu'ils n'ont pas été rencontrés.
