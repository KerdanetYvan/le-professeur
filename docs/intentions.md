# Les 4 intentions du Professeur

Statut : brouillon. Issue de suivi : voir le milestone `v0.2`.

Aujourd'hui le plugin fait une seule chose : accompagner l'apprentissage pendant un projet. L'idée est qu'il agisse comme un vrai professeur, sur quatre intentions. Chacune répond à une situation différente de l'apprenant.

| Intention | Situation de l'apprenant | Livrable |
| --- | --- | --- |
| **Apprentissage** | Il veut apprendre un sujet | Un projet (le sien, ou un projet type qui forme sur le sujet demandé) |
| **Rappels** | Il a oublié une techno, ou elle a bien changé | Une remise à niveau ciblée |
| **Révisions** | Il a une évaluation à venir | Un projet éclair sur le sujet, calé sur le barème s'il en fournit un |
| **Coaching** | Il prépare un entretien | Rappels + révisions, après une phase de recherche préalable |

## Ce qui existe déjà

- Apprentissage depuis le projet de l'utilisateur : modes `cadrer`, `decouverte`, `debug`, `revue`. Les projets types n'existent pas encore.
- Suivi par notion (`Déclaré`, `Vu`, `Confirmé`, `Infirmé`) dans `.professeur/progression.md` : base des rappels et des révisions.
- `cheatsheet` : fiche réutilisable, utile en sortie de rappel ou de révision.

## Pistes par intention

### Apprentissage : projets types

- Quand l'utilisateur n'a pas de projet, ou demande un sujet précis, le Professeur propose un projet type court qui fait rencontrer les notions voulues, dans un ordre pédagogique.
- Le reste du fonctionnement (une notion à la fois, c'est l'utilisateur qui fait) ne change pas.
- À trancher : où vit le projet type (dossier créé dans le répertoire courant, catalogue embarqué dans le plugin, ou généré à la demande) ?

### Rappels

- Entrée : une techno ou une notion, et le fait qu'elle est ancienne. Les notions `Confirmé` depuis longtemps ou `Infirmé` sont les candidates naturelles.
- Point nouveau : détecter ce qui a **changé** depuis la dernière fois (version de la techno, API dépréciée). Suppose de comparer la date `Mis à jour` à la version courante, et peut-être une recherche web.
- À trancher : un statut « à rafraîchir » dans `progression.md`, ou un calcul à partir de la date ?

### Révisions

- Entrée : un sujet, et éventuellement un barème (fichier, texte collé, PDF).
- Sortie : un projet éclair qui couvre les critères du barème, en priorisant les notions fragiles d'après `progression.md`.
- À trancher : forme du barème accepté, et comment la couverture des critères est suivie et restituée à la fin.

### Coaching

- Mélange de rappels et de révisions, avec un travail de recherche en amont : offre d'emploi, stack de l'entreprise, questions fréquentes pour ce poste.
- La recherche passe par des outils web : demander une permission explicite, citer les sources, ne rien présenter comme certain sans source.
- À trancher : format de restitution (plan de préparation, simulation d'entretien, ou les deux) et durée type.

## Impact sur l'architecture

- Le routeur choisit aujourd'hui une posture d'après le contexte. Avec 4 intentions, il faut décider si l'intention est un argument explicite (`/professeur revision`), déduite, ou les deux.
- Chaque intention devient un ou plusieurs fichiers dans `skills/professeur/modes/`, avec leurs évals dans `evals/`.
- `etat.md` devra décrire ce qu'on stocke en plus (barèmes, préparations en cours).
