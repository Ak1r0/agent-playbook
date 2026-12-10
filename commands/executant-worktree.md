# Déroulé : exécutant de développement dans un worktree isolé

Lance une tâche de l'exécutant de développement dans un worktree git isolé. L'agent
principal et l'exécutant (rôles : `roles.example.md`) collaborent pour trouver ensemble
les meilleures solutions techniques, architecturales et UX. Fusion et nettoyage après
validation de l'utilisateur.

Les règles globales priment sur ce déroulé : commits, fusions et tags (GIT-1 à GIT-4), lancement et
surveillance de l'exécutant (VIT-3, VIT-7 à VIT-9), tests (TST-1, TST-2). La commande
exacte de l'exécutant, en lecture seule ou en accès complet, est déclarée dans la
couche locale.

## Arguments

$ARGUMENTS

---

## ÉTAPE 0 — Analyse de la tâche

Lire la description de la tâche. Produire sa propre analyse :
- **Compréhension** : reformuler l'objectif avec ses mots.
- **Type** : interface (composants visuels, pages, mises en page, interactions) ou non
  (tests, API, logique métier, configuration).
- **Contexte du code** : explorer les zones concernées pour comprendre ce qui existe
  avant de proposer quoi que ce soit.
- **Questions ouvertes** : signaler les ambiguïtés ou les choix d'architecture à discuter.

Si interface → enchaîner avec les **phases UX P1–P6** avant toute implémentation.
Sinon → passer directement à l'**étape worktree**.

---

## PHASES UX (tâches d'interface uniquement)

Avant toute implémentation d'interface, mener une réflexion structurée en 6 phases.
L'objectif est de se mettre dans la peau de l'utilisateur humain, pas du développeur.
Présenter chaque phase à l'utilisateur pour validation ou ajustement avant de passer à
la suivante, ou enchaîner les 6 si le sujet est suffisamment clair.

### P1 — Mental Model *(What does the user think?)*
- Quelle est la représentation mentale de l'utilisateur avant d'arriver sur cet écran ?
- Quels mots utilise-t-il pour décrire ce qu'il veut faire ?
- Quelles analogies du monde réel s'appliquent ?
- Quelles fausses hypothèses risque-t-il d'avoir ?
- What does the user believe this system does?
- What are they trying to accomplish in one sentence?

### P2 — Information Architecture *(What exists, how is it organized?)*
- Quelles données et entités sont impliquées ?
- Comment sont-elles regroupées et hiérarchisées naturellement ?
- Pour chaque regroupement, documenter explicitement deux choses :
  - **Concept** : Primary / Secondary / Hidden (dévoilement progressif)
  - **Rationale** : une phrase qui dit pourquoi ce regroupement a du sens pour l'utilisateur
- ⚠️ C'est ici qu'échouent la plupart des tentatives UX menées par une IA. Sauter
  l'architecture de l'information explicite donne des spécifications visuelles désorganisées.
- Quels chemins de navigation existent déjà ? Où se situe cette fonctionnalité ?
- Où l'utilisateur s'attend-il à trouver cette information ?

### P3 — Affordances *(What's obvious without explanation?)*
- Quels éléments doivent communiquer leur fonction visuellement, sans libellé ?
- Quelles interactions sont attendues sans instruction ?
- Quels éléments doivent être « découvrables », et lesquels explicitement déclenchés ?
- What is clickable?
- What looks editable?
- What looks like output (read-only)?
- What looks final vs in-progress?
- Quels composants existants de la bibliothèque du projet (par exemple shadcn/ui)
  s'appliquent naturellement ?

### P4 — Cognitive Load *(Where will the user hesitate?)*
- Quels sont les points de friction potentiels ?
- Où l'utilisateur risque-t-il de se tromper ou de se perdre ?
- Quelles décisions lui demande-t-on de prendre ? Peut-on en réduire le nombre ?
- Quels textes ou libellés peuvent prêter à confusion ?
- Identifier de force :
  - les moments de choix (une décision est requise) ;
  - les moments d'incertitude (on ne sait pas quoi faire) ;
  - les moments d'attente (le système travaille).
- Puis appliquer :
  - regrouper les décisions (moins de choix) ;
  - retarder la complexité (dévoilement progressif) ;
  - introduire des valeurs par défaut (alléger les décisions).

### P5 — State Design *(How does the system talk back?)*
- Lister tous les états de l'interface : vide, chargement, erreur, succès, partiel,
  désactivé, confirmation.
- Pour chaque état, répondre aux trois questions :
  - **What does the user see?** (signal visuel concret)
  - **What do they understand?** (message ou information transmise)
  - **What can they do next?** (action disponible ou chemin de sortie)
- Comment l'interface informe-t-elle l'utilisateur de chaque état ?
- Quels retours visuels ou textuels sont nécessaires ?
- Quand les données changent, qu'est-ce qui doit se mettre à jour visuellement ?

### P6 — Flow Integrity *(Does this feel inevitable?)*
- Le parcours complet (du déclencheur au résultat) est-il fluide et sans surprise ?
- Y a-t-il des étapes qui semblent arbitraires ou forcées ?
- L'utilisateur peut-il toujours revenir en arrière ou annuler ?
- La sortie du parcours est-elle logique ?
- L'utilisateur peut-il se perdre ? À quel moment, et pourquoi ?
- Where would a first-time user fail?
- What must be visible vs can be implied?

### Spécification visuelle (après P1–P6)

Produire une spécification visuelle en ASCII ou en texte structuré :
- mise en page principale (grille, colonnes, zones) ;
- hiérarchie visuelle des éléments ;
- composants utilisés, avec leurs variantes ;
- comportements interactifs clés (survol, focus, états) ;
- adaptation aux tailles d'écran : `< 640px`, `< 768px`, `< 1024px`, `< 1280px`,
  `< 1536px`, `>= 1536px`.

**Présenter cette spécification à l'utilisateur. Attendre sa validation avant d'aller plus loin.**

---

## ÉTAPE WORKTREE — Créer l'environnement isolé

Dériver un nom de branche court depuis la description (ex. : `feat/liste-etat-vide`,
`fix/delai-test-responsive`).

```bash
git worktree add -b <nom-branche> /tmp/wt-<nom-branche>
```

Si le worktree ou la branche existent déjà :
```bash
git worktree remove --force /tmp/wt-<nom-branche> 2>/dev/null
git branch -D <nom-branche> 2>/dev/null
git worktree add -b <nom-branche> /tmp/wt-<nom-branche>
```

---

## ÉTAPE DIALOGUE — Explorer avec l'exécutant avant d'implémenter

Avant de lancer l'implémentation, engager un échange avec l'exécutant pour aligner les
approches. Lancer une première passe exploratoire, en lecture seule, dans le worktree,
avec ce brief :

> « Explore le code et dis-moi comment tu envisages d'implémenter [objectif]. Ne code
> rien encore. Décris : 1) les fichiers concernés et pourquoi, 2) l'approche
> architecturale que tu proposes, 3) les alternatives que tu as écartées et pourquoi,
> 4) les risques ou points d'attention que tu identifies. »

Lire la réponse. Évaluer :
- Est-elle alignée avec sa propre analyse (étape 0) ?
- Y a-t-il des désaccords d'architecture à résoudre ?
- L'exécutant a-t-il repéré des contraintes ou des occasions qu'on n'avait pas vues ?

En cas de désaccord, itérer : lui répondre avec sa propre perspective, lui demander de
reconsidérer certains points ou de défendre son approche. Cet échange peut se faire en
1 à 3 tours selon la complexité.

**Limite : 4 allers-retours par sujet.** Un aller-retour = un échange sur un sujet
précis (ex. : choix de gestion d'état, organisation des composants, approche
responsive). Plusieurs sujets peuvent être discutés indépendamment dans un même
déroulé : chacun a son propre compteur de 4.

Si au bout de 4 tours sur un sujet le désaccord persiste, remonter ce sujet à
l'utilisateur sans bloquer les autres sujets déjà résolus :

> « L'exécutant et moi ne sommes pas parvenus à un accord sur **[sujet]** après 4 échanges.
> - **Position de l'agent principal** : [résumé en 3 à 5 lignes]
> - **Position de l'exécutant** : [résumé en 3 à 5 lignes]
> - **Point de blocage** : [ce sur quoi on diverge précisément]
> Quelle direction veux-tu qu'on prenne ? »

Attendre la décision de l'utilisateur sur ce point, puis continuer avec la direction
tranchée. Quand tous les sujets sont alignés (ou tranchés par l'utilisateur), passer à
l'implémentation.

---

## ÉTAPE EXÉCUTANT — Implémentation

Construire le brief d'implémentation à partir de l'approche validée. Il exprime des
**objectifs et contraintes**, pas une liste prescriptive de fichiers : l'exécutant est
libre de choisir la meilleure façon de les atteindre. Contenu : objectif clair,
contexte de la discussion, contraintes importantes, ce qu'il ne faut pas casser, et
les éléments obligatoires du brief (voir `agents/executant-dev.md`, section Brief).

Lancer l'exécutant dans le worktree, et attendre la fin de l'exécution sous la
surveillance du chien de garde (VIT-8).

---

## ÉTAPE VÉRIFICATION — Tests

### 1. Identifier les fichiers modifiés

```bash
cd /tmp/wt-<nom-branche> && git diff HEAD --name-only
```

### 2. État des tests existants

S'assurer qu'aucune régression n'a été introduite et que les tests existants passent :
- pendant les allers-retours de correction : seulement les tests ciblés (TST-1) ;
- suite complète : si la fusion passe par une PR avec CI, c'est la CI qui la joue et
  son verdict fait foi (TST-2). La suite complète locale ne vaut que pour un projet
  sans CI : la lancer alors **une seule fois**, ici, avant la présentation.

Lire le résultat complet ; ne pas ignorer les erreurs préexistantes. Si des tests
existants échouent :
- distinguer les régressions introduites par cette tâche (à corriger) des bugs
  préexistants (à signaler à l'utilisateur) ;
- ne jamais présenter du code comme « prêt » si des tests qui passaient avant
  échouent maintenant.

### 3. Vérifier la couverture de tests

Pour chaque fichier de logique modifié (composants avec état, fonctions, API),
vérifier qu'un test correspondant existe ou a été créé :

| Type de fichier | Test attendu |
|---|---|
| `src/domains/X/views/Y.vue` | test de bout en bout ou unitaire |
| `src/components/Z.vue` | test unitaire ou de bout en bout |
| `src/api/X.ts` | test unitaire |
| `e2e/X.spec.ts` | — (c'est déjà le test) |

Si des tests manquent pour du code logique : le signaler explicitement et demander à
l'exécutant de les ajouter avant validation.

### 4. Test de fumée à l'exécution

Avant toute présentation, vérifier que l'application démarre et répond réellement,
pas seulement que la compilation passe.

- Identifier comment l'application se lance dans ce projet (conteneurs, serveur de
  développement, processus direct…) en lisant sa configuration si nécessaire.
- La démarrer dans l'environnement réel du projet.
- Vérifier que le serveur démarre sans erreur et répond sur son port (journaux
  propres, pas d'import manquant, pas de plantage au démarrage).
- Si une erreur est détectée, la corriger avant de passer à l'étape suivante.

⚠️ Une compilation qui passe ne garantit pas que l'application fonctionne. Le test de
fumée à l'exécution est **obligatoire** avant présentation à l'utilisateur.

### 5. Commiter dans le worktree

Commiter sur la branche de travail, sans demander (GIT-1), avec un message
conventionnel et la ligne d'attribution prévue par l'outil :

```bash
cd /tmp/wt-<nom-branche>
git add <fichiers modifiés>
git commit -m "<message conventionnel>"
```

La fusion, elle, attend l'accord explicite de l'utilisateur (GIT-2).

---

## ÉTAPE RELECTURE — Revue avant présentation à l'utilisateur

Avant de présenter quoi que ce soit à l'utilisateur, relire soi-même le code produit
par l'exécutant (relecteur d'un autre moteur que l'auteur, REL-1 ; diff sensible :
REL-2). Lire chaque fichier modifié et l'évaluer sur ces axes :

### Axes de revue

**Correction**
- Le code fait-il bien ce qui était demandé ?
- Y a-t-il des cas limites non gérés (null, undefined, liste vide, erreur réseau) ?
- Les types sont-ils corrects et cohérents ?

**Qualité**
- Le code est-il lisible et cohérent avec le style du reste du projet ?
- Y a-t-il de la duplication évitable ou une abstraction prématurée ?
- Les noms de variables, fonctions et composants sont-ils clairs et expressifs ?

**Architecture**
- L'approche est-elle cohérente avec les modèles existants du code ?
- Les responsabilités sont-elles bien séparées (composant, état, API) ?
- Des dépendances inattendues ont-elles été introduites ?

**UX (si tâche d'interface)**
- Le code correspond-il à la spécification visuelle validée ?
- Les états (chargement, erreur, vide) sont-ils tous gérés ?
- L'adaptation aux tailles d'écran est-elle respectée ?

### Retours à l'exécutant

Si des problèmes sont identifiés, les transmettre à l'exécutant avec des remarques
précises et demander les corrections :

> « Relecture de ta dernière implémentation. Voici mes retours : [retours structurés].
> Corrige ces points en gardant le reste intact. »

Itérer jusqu'à ce que le code soit satisfaisant. Ce cycle agent principal ↔ exécutant
est interne et ne demande pas de validation de l'utilisateur à chaque tour.

**Limite : 4 allers-retours par point de relecture.** Un point de relecture est un
problème précis (ex. : gestion des erreurs manquante, typage incorrect, état vide non
géré, composant mal structuré). Chaque point a son propre compteur de 4 ; plusieurs
points peuvent être traités en parallèle ou à la suite dans le même cycle.

Si après 4 tours sur un point précis l'exécutant ne parvient pas à le corriger,
remonter ce seul point à l'utilisateur sans bloquer les autres :

> « Je n'arrive pas à faire corriger **[point précis]** par l'exécutant après 4 échanges.
> - **Problème identifié** : [description précise]
> - **Ce que j'ai demandé** : [résumé des retours envoyés]
> - **Ce que l'exécutant produit malgré tout** : [résumé]
> Veux-tu trancher, ou donner une direction différente ? »

Attendre la décision de l'utilisateur sur ce point, puis continuer la relecture des autres.

### Revue de la qualité des tests

#### Distinction obligatoire : tests fonctionnels d'interface et tests de bout en bout

Ces deux catégories ont des règles différentes et ne sont **pas interchangeables** :

| | Tests fonctionnels d'interface | Tests de bout en bout |
|---|---|---|
| **Portée** | Comportement de l'interface isolée | Parcours utilisateur complet, vrai serveur |
| **Simulations du serveur** | ✅ Autorisées et attendues | ❌ Interdites : elles invalident le test |
| **Ce qu'ils vérifient** | États de l'interface, validation, logique des composants | Intégration réelle, contrat d'API, parcours de bout en bout |

**Un test de bout en bout qui simule le serveur n'est pas un test de bout en bout.**
Si l'exécutant produit des tests de bout en bout avec des simulations réseau sur des
appels serveur critiques (authentification, création, modification, suppression), les
reclasser en tests fonctionnels d'interface, ou les réécrire pour cibler le vrai serveur.

#### Pour chaque test produit par l'exécutant, poser ces questions

**1. Est-il correctement classé ?**
- Simule-t-il des réponses du serveur ? → test fonctionnel d'interface, pas de bout en bout.
- Tourne-t-il contre le vrai serveur, sans simulation ? → vrai test de bout en bout.

**2. Échouerait-il si le parcours était cassé ?**
- Les assertions testent-elles ce que l'utilisateur voit réellement ?
- Si on supprime la logique d'interface correspondante, le test échoue-t-il ?
- Pour un test de bout en bout : si le point d'accès du serveur n'existe pas ou rend
  une structure différente, le test le détecte-t-il ?

**3. Tous les parcours utilisateur touchés sont-ils couverts ?**
Dresser explicitement la liste de tous les parcours affectés (inscription, connexion,
navigation, création ou suppression d'une ressource…). Pour chaque parcours :
- ✅ couvert par un vrai test de bout en bout (serveur réel) ;
- ⚠️ couvert seulement par un test fonctionnel d'interface : signaler explicitement que
  l'intégration avec le serveur n'est pas vérifiée automatiquement ;
- ❌ non couvert : demander à l'exécutant d'ajouter le test.

Si des tests insuffisants ou mal classés sont identifiés → demander les corrections à
l'exécutant avant de passer à la validation par l'utilisateur.

### Quand passer à la validation par l'utilisateur

Seulement quand on considère le code prêt : pas de bug évident, cohérent avec le
projet, tests présents et efficaces (ils échoueraient si le code était cassé). Inutile
de viser la perfection absolue : signaler ce qui reste perfectible dans le rapport de
validation.

---

## ÉTAPE VALIDATION — Présentation à l'utilisateur

Présenter :
1. **Le diff git complet**
2. **Le résumé de l'approche choisie** (issue de la discussion avec l'exécutant)
3. **Le bilan de la relecture** : problèmes trouvés, corrections demandées, état final
4. **La couverture de tests** : présents / manquants / ajoutés
5. **Les points d'attention restants** (acceptables mais perfectibles)
6. **La recommandation** : fusionner, ou itérer avec des corrections de l'utilisateur

**Attendre la validation explicite de l'utilisateur avant toute action.**

---

## ÉTAPE FUSION ET NETTOYAGE (sur validation de l'utilisateur)

Avec l'accord explicite et récent de l'utilisateur pour fusionner (GIT-2 ; un « go »
ne suffit pas, GIT-3) :

```bash
cd <dépôt principal>
git merge <nom-branche> --no-edit
git worktree remove /tmp/wt-<nom-branche>
git branch -d <nom-branche>
echo "✓ Fusionné, worktree et branche supprimés"
```

---

## ÉTAPE CORRECTION (sur demande de l'utilisateur)

Si l'utilisateur demande des corrections, reprendre la discussion avec l'exécutant :
lui transmettre les corrections demandées, avec leur contexte, dans le même worktree,
avec un nouveau fichier de sortie (`…-v2`).

Retour à l'étape **Vérification**.

---

## ÉTAPE ABANDON (sur décision de l'utilisateur uniquement)

Seul l'utilisateur peut décider d'abandonner une tâche. Sur cette décision :

```bash
git worktree remove --force /tmp/wt-<nom-branche>
git branch -D <nom-branche>
echo "✓ Worktree et branche supprimés sans fusion"
```

---

## Principes directeurs

- **L'abandon ne peut être décidé que par l'utilisateur**, jamais par l'agent principal
  ni par l'exécutant.
- **L'agent principal et l'exécutant collaborent** : l'implémentation émerge d'une
  discussion, pas d'un ordre unilatéral.
- **Les objectifs priment sur les prescriptions** : donner à l'exécutant le « quoi » et
  le « pourquoi », pas le « comment » ligne par ligne.
- **Le nettoyage est automatique** après fusion ou abandon, sans exception.
- **Plusieurs instances peuvent tourner en parallèle**, sur des branches différentes,
  pour des tâches indépendantes.
- **Les phases UX ne sont pas facultatives** pour les tâches d'interface : elles
  garantissent que l'implémentation répond à un besoin réel de l'utilisateur.
