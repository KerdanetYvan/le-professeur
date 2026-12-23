# Ouvrir le plugin à d'autres IA

Statut : **direction choisie** (2026-12-23). Issue #5.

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

## Décisions

1. **Direction : noyau commun + adaptateurs.** Le noyau pédagogique (les modes, le format de l'état) est écrit sans rien de propre à Claude Code. Chaque IA a un adaptateur : point d'entrée, chargement de l'état, configuration. On écarte « AGENTS.md seul » (pas de commandes ni de hook, le choix du mode serait approximatif) et « documentation seule » (trop fragile).
2. **Première cible : une IA qui lit déjà `AGENTS.md`.** C'est le moins de développement spécifique et ça couvre plusieurs outils d'un coup. Quels outils le lisent vraiment est à **vérifier dans leur documentation** avant de les nommer dans le README : ne pas se fier à la mémoire.

## Questions encore ouvertes

Elles se tranchent dans l'implémentation, le choix par défaut étant documenté dans la PR :

- **Charger l'état sans hook.** Piste : l'adaptateur donne comme première consigne de lire `.professeur/` au démarrage.
- **Découper le noyau.** Aujourd'hui `skills/professeur/` mêle règles pédagogiques et détails de Claude Code (frontmatter, `${user_config.*}`, `allowed-tools`). Piste : séparer ce qui est commun, et que l'adaptateur Claude Code reste fin.
- **Éviter la divergence.** Les adaptateurs sont générés depuis le noyau (un script), pas copiés à la main, et la CI vérifie que le généré est à jour.
- **Tester hors de `claude plugin eval`.** Les graders sont déjà des fichiers Markdown : voir s'ils se réutilisent tels quels.
- **Les commandes.** `/professeur <mode>` est propre à Claude Code. Ailleurs, le mode se choisit en langage naturel (« révision de mon TP ») : il faut le décrire dans le noyau.

## Avancement

1. **Noyau séparé : fait.** `noyau/` contient la pédagogie, `adaptateurs/claude-code/` ce qui est propre à Claude Code (en-tête du skill, valeurs des marqueurs `{{...}}`), `scripts/generer.sh` produit `skills/professeur/`. Le résultat est identique octet pour octet à l'état d'avant, sauf une phrase du mode Coaching rendue neutre. La CI vérifie que le généré est à jour, et un test garantit que le noyau ne mentionne rien de propre à Claude Code.
2. **Premier adaptateur pour une IA qui lit `AGENTS.md` : à faire.** Il faudra décider de la forme du fichier généré (un seul `AGENTS.md` qui regroupe le routeur et les modes, ou un fichier court qui renvoie vers les fichiers du noyau), et du texte qui remplace le hook (lire `.professeur/` au démarrage).
3. **Documenter les outils compatibles : à faire**, après vérification dans leur documentation.
