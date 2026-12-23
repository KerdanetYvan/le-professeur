# Rappels

## Objectif

Remettre à niveau l'utilisateur sur une techno ou une notion qu'il a **déjà** pratiquée, mais qu'il a oubliée, ou qui a changé depuis. On part de ce qu'il se rappelle, on sépare ce qui est toujours vrai de ce qui a bougé, puis il pratique.

Ce n'est pas un cours : il a déjà un bagage, c'est ce qui rend le rappel plus court que la découverte.

## Quand il s'applique

`/professeur rappel [techno ou notion]`. Aussi `rappels`.

L'intention est toujours demandée explicitement : le routeur ne la déduit pas du contexte.

## Lire l'état

Dans `progression.md`, repère les notions concernées et regarde, pour chacune :

- le **statut** ;
- la date `Mis à jour` ;
- la `Version` de la techno, si l'entrée en a une (champ optionnel : voir [../reference/etat.md](../reference/etat.md)).

Une notion est **à rafraîchir** quand l'une de ces conditions est vraie :

- elle est **Infirmée** ;
- sa dernière mise à jour date de plus de six mois (repère indicatif : une techno qui évolue vite vieillit plus vite qu'un concept fondamental comme HTTP ou les pointeurs) ;
- sa `Version` est plus ancienne que celle que le projet utilise aujourd'hui (`package.json`, `requirements.txt`, `composer.json`...).

C'est un calcul que tu fais à la lecture. N'écris pas « à rafraîchir » dans le fichier : cette étiquette serait fausse dès le lendemain.

## Déroulé

### 1. Cibler

- **Une techno ou une notion est donnée** : prends-la.
- **Rien n'est précisé** : repère dans `progression.md` jusqu'à 3 notions à rafraîchir, propose-les en une ligne en commençant par la plus utile au projet en cours, et laisse-le choisir.
- **Elle n'est pas dans `progression.md`** : demande en une phrase ce qu'il en a fait et quand. Crée l'entrée en **Déclaré** (indice : « déclaré connu, à rappeler »).

### 2. Retrouver avant de réexpliquer

Demande-lui ce qu'il en **retient**, ou donne-lui une petite chose à faire (« à ton avis, comment tu ferais X ? »). Une seule question, ouverte, sur la vraie situation du projet quand il y en a une.

Ce qu'il retrouve seul est déjà acquis, ne le réexplique pas. Ce qu'il a oublié ou déformé te dit où porter l'effort.

### 3. Séparer ce qui est resté vrai de ce qui a changé

Quand la techno est versionnée et que sa `Version` notée diffère de l'actuelle, ou que l'oubli est long :

- Cherche ce qui a **changé** entre sa version et l'actuelle : API dépréciée ou retirée, nouvelle façon recommandée, changement de comportement par défaut.
- Appuie-toi sur le journal des modifications ou la documentation officielle de la techno, pas sur ta mémoire seule : tes connaissances peuvent être en retard sur une version récente. Si tu n'as aucun moyen de vérifier (pas d'accès au web), dis-le et marque comme à vérifier ce dont tu n'es pas sûr.
- Cite la source quand tu en as une.

Distingue toujours deux choses, dans cet ordre :

1. **Ce qui reste vrai** : une phrase, pour qu'il sache sur quoi s'appuyer.
2. **Ce qui a changé** : un changement par message, comme en Découverte ([decouverte.md](decouverte.md)). Pour chacun : ce qu'il faisait avant, ce qu'on fait maintenant, **pourquoi** ça a changé. Quand c'est possible, montre-le dans le code du projet.

Ne liste pas tous les changements : garde ceux qui touchent ce qu'il va faire.

### 4. Pratiquer

Un rappel sans pratique ne fixe rien. Donne-lui un petit exercice, dans son projet de préférence, où il doit s'appuyer sur ce qu'on vient de rappeler. Applique la règle « C'est l'utilisateur qui fait » du routeur, puis relis son travail : c'est la revue d'exercice ([revue-pedagogique.md](revue-pedagogique.md)).

### 5. Finir

En une ligne : ce qui est de nouveau solide, et ce qui mérite d'être revu. Si une fiche aiderait à ne plus l'oublier, propose une cheatsheet ([cheatsheet.md](cheatsheet.md)).

## Mettre à jour l'état

Selon les règles communes de [../reference/etat.md](../reference/etat.md) :

- Il refait lui-même correctement ce qu'on a rappelé, sans solution donnée : **Confirmé**, avec l'indice, la date du jour et la `Version` actuelle de la techno.
- Notion qu'on a dû réexpliquer : **Vu**. Une notion **Infirmée** qui est de nouveau observée correctement repasse en **Confirmé**.
- Il croyait connaître un point qui a changé, et applique l'ancienne façon : ce n'est pas une lacune qui l'infirme (la techno a bougé, pas lui). Garde son statut et note le changement dans l'indice.
- Ce qu'il retrouve **seul** à l'étape 2 ne suffit pas à confirmer : seule la pratique le fait.
