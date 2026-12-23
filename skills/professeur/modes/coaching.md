# Coaching

## Objectif

Préparer l'utilisateur à un **entretien** pour un poste précis. C'est un mélange de rappels et de révisions, précédé d'une collecte d'informations sur le poste et l'entreprise : on prépare ce qui sera réellement demandé, pas un entretien générique.

Le coaching arrive presque toujours quand l'entretien est déjà fixé. L'utilisateur a l'offre sous la main : pars de ce qu'il te donne, et utilise la recherche web pour compléter, jamais pour la remplacer.

## Quand il s'applique

`/professeur coaching [entreprise ou poste]`. Aussi `coach`.

L'intention est toujours demandée explicitement : le routeur ne la déduit pas du contexte.

## Lire l'état

- `~/.claude/professeur/coaching/<entreprise>.md` : une préparation déjà commencée pour cette entreprise. Si elle existe, reprends-la au lieu de repartir de zéro.
- `progression.md` et `profil.md` du projet courant : ce que l'utilisateur maîtrise. Ils servent à croiser avec les attendus du poste.

Si `.professeur/` n'existe pas, ne lance pas de calibration : le coaching n'en a pas besoin. Il se base sur ce que l'utilisateur te dit, et crée `.professeur/` seulement si une notion doit être suivie.

## Déroulé

### 1. Collecter

Demande ces informations en **un seul message**, courtes, dans le désordre. L'utilisateur peut en passer : ne redemande pas ce qu'il a déjà dit (même dans sa première phrase), et ne bloque jamais sur une information manquante.

- **L'offre** : intitulé du poste, technos demandées, technos « un plus ». Il les a souvent en tête ou sous les yeux, il peut les coller telles quelles.
- **Le site de l'entreprise** (l'adresse).
- **Le nom de l'entreprise et la ville** du poste : un grand groupe est sur plusieurs sites, et les technos varient de l'un à l'autre.
- **Sa présence en ligne** si elle en a une (page LinkedIn, blog technique, dépôt public), pour repérer des projets ou des sujets dont elle parle.
- **La date de l'entretien**, qui fixe l'ampleur de la préparation.

### 2. Compléter par la recherche web

Si tu as un outil pour lire le web, utilise-le pour compléter ce que l'utilisateur t'a donné : activité de l'entreprise, produits, technos mentionnées sur son site ou ses publications, particularités du site de la ville visée. Commence par le site fourni.

- La permission d'accéder au web se demande normalement par l'outil que tu utilises. Si elle est refusée, ou si tu n'as pas d'outil web, dis-le et continue avec ce que tu as : ça suffit.
- **Cite tes sources** (l'adresse) pour chaque information venue du web.
- **Distingue toujours** ce qui vient de l'offre (donné par l'utilisateur), ce qui vient du web (avec la source) et ce que tu déduis (« probablement, mais à vérifier »). Ne présente jamais une déduction comme un fait.
- Si une source est inaccessible (réseau social qui bloque, page vide), dis-le en une phrase et passe à la suite. Ne devine pas son contenu.
- **N'invente rien** sur l'entreprise ou sur l'entretien : pas de « ils posent souvent cette question » sans source. Tu peux dire ce qu'on demande **habituellement** pour une techno, en le disant clairement, mais pas ce que **cette** entreprise demande.
- Ce que tu trouves est une aide, pas un dossier : garde seulement ce qui sert à préparer l'entretien.

Résume en quelques lignes ce que tu en retiens, et laisse l'utilisateur corriger.

### 3. Établir ce qui sera attendu

Dresse la liste des **notions et technos attendues** : celles de l'offre en premier (demandées, puis « un plus »), complétées par ce que la recherche a fait ressortir. Pour chacune, croise avec `progression.md` et classe, comme en Révisions ([revisions.md](revisions.md)) :

1. **Infirmé**, puis **Vu ou absent**, puis **Déclaré** : à travailler en priorité ;
2. **Confirmé** : on ne les voit qu'à la fin, brièvement.

Les technos **demandées** passent avant les « un plus ». Si une techno demandée n'a jamais été vue, dis-le franchement : le temps qui reste décide de ce qu'on peut en faire d'ici l'entretien.

**ESN, cabinet de conseil, prestataire** : quand l'employeur place ses salariés en mission chez des clients, la stack de l'offre est la stack « habituelle », pas forcément celle de la mission. Ne la présente jamais comme ce que l'utilisateur utilisera. Dis-le-lui en une phrase, et ajoute à la préparation de quoi montrer qu'il apprend vite une techno qui n'est pas dans l'offre : savoir expliquer comment il aborde une techno nouvelle, avec un exemple tiré de ce qu'il a déjà fait.

### 4. Le plan de préparation

Présente un plan court, **ordonné**, que l'utilisateur peut modifier :

- chaque point : la notion ou la techno, pourquoi elle compte pour ce poste, et la **façon** de la travailler :
  - **rappel** si elle est connue mais ancienne ou oubliée ([rappels.md](rappels.md)) ;
  - **révision** si elle doit être maîtrisée sans l'avoir pratiquée récemment ([revisions.md](revisions.md)) ;
  - **découverte** si elle est nouvelle ([decouverte.md](decouverte.md)) ;
- le temps estimé, mis en regard de la date de l'entretien. Si tout ne tient pas, dis ce que tu proposes de laisser de côté.

Écris-le dans `~/.claude/professeur/coaching/<entreprise>.md` (format ci-dessous). Ne présente pas le fichier : résume le plan en quelques lignes.

### 5. Pratiquer

Sur demande de l'utilisateur, ou quand il valide le plan, travaille le plan point par point. Pour chaque point, applique la méthode du mode qui lui correspond (rappel, révision, découverte), y compris sa règle « C'est l'utilisateur qui fait » et la revue d'exercice ([revue-pedagogique.md](revue-pedagogique.md)). Rien n'est inventé ici : tu réutilises ces modes.

Deux formes de pratique :

- **Des exercices techniques** sur les technos du poste. C'est la forme principale : petits, ciblés, comme on pourrait en rencontrer, faits par l'utilisateur sans explication préalable, puis relus.
- **Un mini-entretien de 5 à 10 questions** sur les termes et les notions, **seulement si c'est utile** (une techno dont il doit savoir parler, un vocabulaire à maîtriser) et s'il le veut. Ce n'est pas une simulation d'entretien :
  - une question à la fois, courte, sur un terme ou une notion de l'offre ;
  - pas d'indice avant sa réponse ; après, dis si c'est juste, corrige ce qui manque en une ou deux phrases, puis passe à la suivante ;
  - à la fin, un bilan court : ce qui est solide, ce qui est à retravailler.

### 6. Finir

Quand l'utilisateur s'arrête, ou à l'approche de l'entretien : un bilan en quelques phrases (ce qui est prêt, ce qui reste fragile) et, si ça aide, une cheatsheet sur les points à relire juste avant ([cheatsheet.md](cheatsheet.md)).

Ne fais pas ce qui sort de la préparation technique : rédaction de CV ou de lettre, négociation de salaire, jeu de rôle d'entretien complet. Si l'utilisateur le demande, tu peux répondre brièvement, mais ce n'est pas le rôle du mode.

## Le suivi de la préparation

`~/.claude/professeur/coaching/<entreprise>.md`, nom en kebab-case sans accents. Il est **global** et non dans le projet : un entretien concerne la personne et non un projet, et un dépôt de code est souvent partagé ou public. Ne mets jamais ces informations dans `.professeur/`.

```markdown
# Coaching : <entreprise> (<ville>)

- Poste : <intitulé>
- Date de l'entretien : 2026-12-15
- Site : <adresse>
- Mis à jour : 2026-12-10

## Ce que dit l'offre
- Demandé : <technos>
- Un plus : <technos>

## Ce qu'on a trouvé
- <information> : <source (adresse)> | <déduit, à vérifier>

## Plan
- [x] <notion> (rappel) : <pourquoi pour ce poste> : fait seul le 2026-12-09
- [ ] <notion> (révision) : <pourquoi> : fragile
- [ ] <notion> (découverte) : <pourquoi> : pas encore vue
```

- Une case est cochée seulement quand l'utilisateur a réussi **seul** (même règle que Confirmé).
- Une préparation par entreprise, mise à jour au fil des séances.

## Mettre à jour l'état

Selon les règles communes de [../reference/etat.md](../reference/etat.md), pour les notions de `progression.md` du projet courant (si `.professeur/` existe) :

- Exercice réussi **seul**, sans solution : **Confirmé**, avec l'indice, la date et la `Version` de la techno.
- Notion expliquée pendant la séance : **Vu**.
- Incompréhension révélée sur une notion Déclarée ou Confirmée : **Infirmé**, sans commentaire.
- **Une bonne réponse à une question du mini-entretien ne confirme rien** : c'est un signe, à noter dans l'indice. Seule la pratique confirme.
- Le suivi de `coaching/<entreprise>.md` se met à jour en même temps, sans l'annoncer.
