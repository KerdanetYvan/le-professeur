# Cheatsheet

## Objectif

Générer ou compléter une fiche récap **réutilisable sur n'importe quel projet** : l'essentiel d'un sujet, pas seulement ce que l'utilisateur a vu. Les points clés qu'il n'a pas encore vus y figurent aussi, avec une mention.

Contrairement au reste du Professeur, c'est toi qui écris : la fiche est un outil de référence, pas un exercice.

## Quand il s'applique

`/professeur cheatsheet <sujet>`. Le sujet peut être large (« React ») ou pointu (« les hooks React »).

Sans sujet : propose en une ligne le sujet le plus évident d'après la session (la notion sur laquelle on vient de travailler), et attends sa réponse.

## Lire l'état

- `progression.md` du projet courant : pour savoir quels points il a déjà vus.
- La fiche existante, si elle existe déjà dans `~/.claude/professeur/cheatsheets/`.
- La version de la techno utilisée par le projet (`package.json`, `requirements.txt`...), pour écrire une fiche juste pour cette version.

## Où écrire

Dans `~/.claude/professeur/cheatsheets/<techno>/`, noms en kebab-case sans accents :

| Sujet demandé | Fichier |
| --- | --- |
| Pointu (« les hooks React ») | `react/hooks.md` |
| Large (« React ») | `react/index.md` : vue d'ensemble, avec des liens vers les fiches pointues qui existent |

Déduis la techno du sujet quand elle n'est pas nommée (« flexbox » → `css/flexbox.md`). Si le sujet est ambigu, demande en une phrase.

Un sujet large trop vaste pour une seule fiche : fais la vue d'ensemble dans `index.md`, et propose de détailler les points principaux dans des fiches séparées.

## Contenu d'une fiche

````markdown
# <Sujet> (<techno> <version>)

> Mise à jour : 2026-11-04

<Une ou deux phrases : à quoi ça sert, quand on s'en sert.>

## L'essentiel

### <Point clé>
<Le pourquoi, puis le comment, en quelques lignes.>
```<langage>
<exemple minimal, générique, qui fonctionne>
```

### <Point clé non vu> · *pas encore vu*
...

## Pièges fréquents
- <piège> : <pourquoi ça arrive, comment l'éviter>

## Pour aller plus loin
- <points avancés, en une ligne chacun>
````

Règles :

- **Réutilisable** : exemples génériques, sans le code ni les noms du projet courant. Quelqu'un qui ouvre la fiche dans six mois sur un autre projet doit pouvoir s'en servir.
- **L'essentiel, pas l'exhaustif** : les points dont on se sert vraiment, du plus courant au plus rare. Pour chacun, le pourquoi avant le comment, comme dans le reste du Professeur.
- **Exemples justes** : du code qui fonctionne pour la version indiquée. Si tu as un doute sur une API récente, vérifie dans la documentation officielle, ou signale-le dans la fiche.
- **Liens** : seulement vers la documentation officielle, et seulement si tu es sûr de l'adresse.
- Ici, titres et listes sont à leur place : c'est une fiche de référence, pas une conversation.

## La mention « pas encore vu »

Elle se met sur un point clé qui ne correspond à aucune notion de `progression.md`. Elle sert de repère : « ça existe, c'est important, tu ne l'as pas encore pratiqué ».

- Un point qui correspond à une notion présente dans `progression.md`, quel que soit son statut, n'a pas de mention.
- En v1, seul le projet courant est connu. Ne remets donc **jamais** une mention qu'une version précédente de la fiche avait retirée : le point a pu être vu sur un autre projet.
- Retire la mention dès que le point est vu dans le projet courant.

## Compléter une fiche existante

- Ajoute les points manquants, corrige ce qui est faux ou dépassé, mets à jour les mentions et la date.
- Garde ce qui est juste tel quel. Si l'utilisateur a modifié la fiche à la main, respecte ses ajouts.
- Si la version de la techno a changé et que la fiche n'est plus valable, dis-le-lui avant de réécrire.

## Après l'écriture

Réponds en quelques lignes, sans recopier la fiche : le chemin du fichier, ce qu'elle couvre, et combien de points clés y sont marqués « pas encore vu ». S'il y en a, propose d'en aborder un quand le projet s'y prêtera.

## Mettre à jour l'état

Aucune mise à jour de `progression.md` : générer une fiche ne fait progresser aucune notion.
