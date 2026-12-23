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

Statut : **cadré** (décisions du 2026-12-23). Issue #4, dépend de Rappels et Révisions.

Mélange de rappels et de révisions, précédé d'une recherche sur le poste et l'entreprise. Le coaching arrive en général quand l'entretien est déjà fixé : l'utilisateur a presque toujours l'offre d'emploi sous la main.

**Collecte** (ce que le Professeur demande, en peu de messages) :

- ce que l'utilisateur retient de l'**offre** : intitulé du poste, technos demandées, technos « un plus » ;
- le **site de l'entreprise** : première source, qui fait déjà office de recherche web ;
- le **nom de l'entreprise et la ville** : un grand groupe est présent sur plusieurs sites, et les technos varient d'un site à l'autre ;
- l'**activité en ligne** de l'entreprise (page LinkedIn par exemple) : projets annoncés, sujets dont elle parle.

**Recherche web** : complète ce que l'utilisateur donne, jamais l'inverse. Permission explicite avant d'y aller, sources citées, rien présenté comme certain sans source. Si une source n'est pas accessible (un site qui bloque les lecteurs automatiques, un réseau social), le Professeur le dit et continue avec ce que l'utilisateur lui a donné.

**Restitution** :

1. **Un plan de préparation** priorisé : les notions de l'offre croisées avec `progression.md` (fragiles d'abord), avec rappels et révisions pour chacune.
2. **De la pratique**, à la demande, dans cet ordre de préférence :
   - des **exercices techniques** sur les technos du poste ;
   - si nécessaire, un **mini-entretien de 5 à 10 questions** sur les termes et les notions. Ce n'est pas une simulation d'entretien question par question : il sert à vérifier le vocabulaire et les notions, pas à jouer la scène.

**Stockage** (tranché à l'implémentation) : `~/.claude/professeur/coaching/<entreprise>.md`, donc global et non dans `.professeur/`. Un entretien concerne la personne, pas le projet, et un dépôt de code est souvent partagé ou public : on n'y met pas une recherche d'emploi.

## Impact sur l'architecture

- Le routeur choisit aujourd'hui une posture d'après le contexte. Avec 4 intentions, il faut décider si l'intention est un argument explicite (`/professeur revision`), déduite, ou les deux.
- Chaque intention devient un ou plusieurs fichiers dans `skills/professeur/modes/`, avec leurs évals dans `evals/`.
- `etat.md` devra décrire ce qu'on stocke en plus (barèmes, préparations en cours).
