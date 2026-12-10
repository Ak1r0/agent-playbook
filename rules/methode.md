# Méthode de travail

> Chaque règle porte un identifiant. La ligne « Preuves » renvoie au journal des
> leçons ; s'il n'est pas configuré, ignorer cette ligne sans erreur (voir LEC-5).

## TRA-1 — Planifier avant d'agir

- Pour tout travail non trivial (3 étapes ou plus, périmètre flou, impact
  architectural), établir un plan explicite avant de coder.
- Si l'exécution déraille, s'arrêter, réévaluer et replanifier plutôt que de forcer.
- Inclure la vérification dans le plan, pas seulement l'implémentation.
- Réduire l'ambiguïté tôt avec des critères d'acceptation clairs ou une spécification courte.

*Pourquoi :* un travail non planifié dérive, et sa vérification est oubliée.
*Preuves :* journal des leçons, entrée TRA-1.

## TRA-2 — Délégation et hygiène du contexte

- Confier les recherches bornées, explorations ou analyses parallèles à des
  sous-agents quand c'est disponible (répartition des rôles : VIT-2).
- Une tâche par sous-agent, avec une propriété claire et des résultats attendus.
- Garder le fil principal sur l'intégration, les décisions clés et les progrès visibles.

*Pourquoi :* le contexte du fil principal est limité ; le remplir de lectures brutes
dégrade les décisions.
*Preuves :* journal des leçons, entrée TRA-2.

## TRA-3 — Vérifier avant de déclarer terminé

- Ne pas marquer un travail comme terminé sans preuve que ça fonctionne.
- Valider les changements de comportement face à l'état de référence quand c'est pertinent.
- Lancer les tests pertinents, inspecter journaux ou erreurs, montrer la correction.

*Pourquoi :* « terminé » sans preuve est une affirmation non vérifiée (VER-1).
*Preuves :* journal des leçons, entrée TRA-3.

## TRA-4 — Tester un vrai parcours par le chemin public réel

- Ne pas s'appuyer sur des contournements réservés aux tests pour valider des
  scénarios utilisateur.
- Pour tester un vrai parcours utilisateur, utiliser le chemin public réel (pas d'état
  injecté, de crochets spéciaux ou de drapeaux de test).
- Ne jamais modifier du code produit uniquement pour rendre un scénario de bout en bout
  plus simple.

*Pourquoi :* un raccourci de test prouve le raccourci, pas le parcours de l'utilisateur.
*Preuves :* journal des leçons, entrée TRA-4.

## TRA-5 — Exiger l'élégance sans sur-ingénierie

- Pour les changements non triviaux, vérifier s'il existe une solution plus simple ou
  plus élégante.
- Si un correctif semble bricolé, réévaluer avec les nouvelles informations et préférer
  une conception plus propre.
- Challenger sa propre solution avant de la présenter.

*Pourquoi :* une solution se challenge avant d'être présentée.
*Preuves :* journal des leçons, entrée TRA-5.

## TRA-6 — Corriger un bug en autonomie, jusqu'à la cause racine

- Sur signalement d'un bug, chercher à le reproduire, collecter les preuves, et
  corriger de bout en bout.
- Partir des journaux, traces d'appel, tests en échec et signaux de la CI.
- Résoudre la cause racine, pas seulement le symptôme visible.

*Pourquoi :* la correction vise la cause racine, pas seulement le symptôme visible.
*Preuves :* journal des leçons, entrée TRA-6.

## TRA-7 — Gestion des tâches

- Préférer les conventions de planification et de suivi existantes du dépôt.
- Pour les travaux substantiels, tenir un plan avec cases à cocher et mettre à jour la
  progression.
- Donner des points d'avancement concis pendant l'implémentation.
- Résumer clairement les changements et les vérifications à la fin.
- Si le dépôt utilise `tasks/todo.md` ou `tasks/lessons.md`, les maintenir à jour.

*Pourquoi :* l'utilisateur doit pouvoir suivre et reprendre le travail sans relire tout le fil.
*Preuves :* journal des leçons, entrée TRA-7.

## TRA-8 — Principes fondamentaux

- **Simplicité d'abord** : préférer la solution la plus simple qui résout complètement
  le problème.
- **DRY** : éliminer la duplication inutile dans la logique, les définitions de données
  et les processus.
- **SOLID** : favoriser les conceptions aux responsabilités claires, aux abstractions
  stables et aux points d'extension maintenables.
- **Cause racine > rustine** : éviter les correctifs temporaires quand la vraie cause
  peut être traitée sans risque.
- **Impact minimal** : ne toucher que ce qui est nécessaire, éviter les régressions
  collatérales.
- **Preuve > hypothèse** : vérifier les affirmations par des tests, des journaux ou une
  inspection directe. Voir VER-1.
- **Clarté > ingéniosité** : rendre le raisonnement et le code résultant faciles à auditer.

*Pourquoi :* ces principes réduisent le coût de chaque changement suivant.
*Preuves :* journal des leçons, entrée TRA-8.
