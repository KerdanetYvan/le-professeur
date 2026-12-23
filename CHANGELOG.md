# Changelog

Toutes les évolutions notables du plugin sont consignées ici.

Le format suit [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/), et le projet respecte le [versionnage sémantique](https://semver.org/lang/fr/). Tant que la version commence par `0.`, le comportement peut encore changer d'une version mineure à l'autre.

**Pour chaque release** : incrémenter `version` dans `.claude-plugin/plugin.json`, sinon les utilisateurs ne reçoivent pas la mise à jour.

## [Non publié]

### Ajouté (autres IA)

- Adaptateur **AGENTS.md** (expérimental) pour les IA qui lisent ce fichier : court bloc d'activation (mot-clé `professeur`), instructions complètes dans `.professeur-mentor/`, script d'installation `scripts/installer-agents-md.sh`. Pas encore essayé avec une autre IA.
- `scripts/preparer-eval.sh` : prépare un cas d'éval à rejouer à la main avec une autre IA.

### Modifié

- Structure interne : la pédagogie vit dans `noyau/`, indépendante de Claude Code ; `skills/professeur/` est généré par `scripts/generer.sh` à partir du noyau et de `adaptateurs/claude-code/`. Aucun changement de comportement. Prépare l'ouverture à d'autres IA.

### Ajouté

- Mode **Coaching** (`/professeur coaching`) : prépare un entretien d'après l'offre, le site et l'entreprise (recherche web en complément, sources citées), croise les attendus avec la progression, propose un plan puis des exercices techniques et, si utile, un mini-entretien de 5 à 10 questions sur les termes. Le suivi est dans `~/.claude/professeur/coaching/<entreprise>.md`. Pour une ESN ou un prestataire, il précise que la stack de l'offre n'est pas forcément celle de la mission chez le client, et prépare à parler de la façon dont on apprend une techno nouvelle.
- Mode **Rappels** (`/professeur rappel`) : remise à niveau sur une techno oubliée ou qui a changé. Repère ce qui est à rafraîchir d'après le statut, la date et la version notée, sépare ce qui est resté vrai de ce qui a changé, puis fait pratiquer. Nouveau champ optionnel `Version` dans `progression.md`, renseigné par tous les modes à chaque écriture d'une notion spécifique à une techno.
- Mode **Apprendre** (`/professeur apprendre <sujet>`) : quand l'utilisateur n'a pas de projet, le Professeur propose trois projets type orientés portfolio, avec une quatrième option pour décrire sa propre idée, puis découpe le projet retenu en étapes (`.professeur/parcours.md`), puis on avance avec les modes habituels.
- Mode **Révisions** (`/professeur revision`) : projet éclair pour préparer une évaluation, calé sur le barème fourni, en commençant par les notions les plus fragiles. Le suivi est dans `.professeur/revisions/<sujet>.md`.

## [0.1.0] - 2026-11-04

Première version publique.

### Ajouté

- Routeur `/professeur` : lit l'état de l'apprenant, choisit la posture d'après le contexte (erreur récente, exercice terminé, sinon découverte).
- Règle « c'est l'utilisateur qui fait » : guidage progressif (but, question, indice, exemple analogue, forme générale, solution), rien d'exécuté à sa place sauf demande explicite.
- Modes :
  - **Cadrer** : calibration du profil au premier lancement, temps de recul avant un nouveau bout de projet.
  - **Découverte** : une notion à la fois, en partant d'une question.
  - **Debug expliqué** : lire l'erreur ensemble, trouver la cause, laisser corriger.
  - **Revue pédagogique** : revue d'exercice automatique après chaque mise en pratique, revue d'étape proposée avant le commit en autonomie, ou à la demande.
  - **Cheatsheet** : fiches récap réutilisables dans `~/.claude/professeur/cheatsheets/`, avec les points clés pas encore vus signalés.
- Suivi de progression par notion dans `.professeur/` (statuts Déclaré, Vu, Confirmé, Infirmé) et index des projets dans `~/.claude/professeur/`.
- Hook `SessionStart` qui charge le profil et un résumé de la progression sans activer le mentor.
- Option « Versionner la progression » pour ignorer `.professeur/` dans les repos partagés.
- Tests du hook, suite d'évals `claude plugin eval`, CI de validation.

[Non publié]: https://github.com/KerdanetYvan/le-professeur/compare/professeur--v0.1.0...HEAD
[0.1.0]: https://github.com/KerdanetYvan/le-professeur/releases/tag/professeur--v0.1.0
