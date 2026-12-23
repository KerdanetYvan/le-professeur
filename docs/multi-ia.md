# Ouvrir le plugin à d'autres IA

Statut : brouillon.

## Constat

Le cœur du Professeur est de la pédagogie écrite en Markdown (`skills/professeur/`). Ce qui est propre à Claude Code est autour :

| Élément | Portable ? |
| --- | --- |
| `SKILL.md` et `modes/*.md` | Largement : c'est du texte d'instructions. Le frontmatter (`allowed-tools`, `disable-model-invocation`, `argument-hint`) est propre à Claude Code. |
| `reference/etat.md` et les fichiers `.professeur/` | Oui : Markdown simple, indépendant de l'outil. |
| Hook `SessionStart` (`hooks/`) | Non : mécanisme de Claude Code. Il faut un équivalent, ou s'en passer. |
| `${user_config.*}` et `plugin.json` | Non : manifeste de Claude Code. |
| Évals (`claude plugin eval`) | Non : outil de Claude Code. |

## Directions possibles

1. **Noyau commun + adaptateurs.** Le noyau pédagogique (modes, état) est écrit sans rien de spécifique à un outil. Un adaptateur par IA fournit le point d'entrée, le chargement de l'état et la configuration.
2. **Fichier d'instructions générique.** Livrer en plus un `AGENTS.md` (convention reprise par plusieurs outils) généré depuis le noyau. Simple, mais sans hook ni commandes.
3. **Ne rien changer au cœur**, et documenter comment charger les fichiers dans une autre IA. Le moins coûteux, le moins fiable.

## Questions ouvertes

- Quelles IA cible-t-on en premier ? Critère proposé : celles qui lisent un dossier de skills ou un `AGENTS.md` sans développement spécifique.
- Comment charge-t-on l'état au démarrage là où il n'y a pas de hook ?
- Comment teste-t-on le comportement pédagogique hors de `claude plugin eval` ? Les graders des évals sont déjà des fichiers Markdown : voir s'ils se réutilisent.
- Comment éviter que les adaptateurs divergent du noyau (génération depuis le noyau, plutôt que copie) ?

## Prochaine étape

Trancher la direction (1, 2 ou 3) et le périmètre de la première IA cible, dans l'issue de cadrage. Aucun code avant.
