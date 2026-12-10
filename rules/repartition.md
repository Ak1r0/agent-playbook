# Vitesse d'exécution et répartition du travail entre rôles

> Chaque règle porte un identifiant. La ligne « Preuves » renvoie au journal des
> leçons ; s'il n'est pas configuré, ignorer cette ligne sans erreur (voir LEC-5).

Ces règles sont écrites par **rôle**. Les rôles, ce qu'est un **moteur**, et leur
correspondance avec des modèles et des commandes réels sont définis dans
`roles.example.md` ; la vraie correspondance de l'installation vit dans sa couche
locale. Les détails propres à un outil sont dans `notes-par-outil/`.

Origine : décision du propriétaire, prise parce que le travail délégué était trop
lent. Ces règles remplacent l'ancienne consigne « toujours le modèle fort pour les
sous-agents ».

## VIT-1 — Le rôle de l'agent principal : faire le pont, pas coder

L'agent principal ne code pas lui-même : il fait le pont. Il analyse et clarifie la
demande, prépare le brief, délègue, puis vérifie la réponse et la rend claire pour
l'utilisateur. Seule exception : une modification triviale et immédiate (une ligne de
configuration, un fichier de mémoire, un script de lecture) où déléguer coûterait plus
que faire.

*Pourquoi :* le contexte et le temps de l'agent principal (le modèle le plus cher)
sont réservés à la compréhension, à la décision et à la vérification.
*Preuves :* journal des leçons, entrée VIT-1.

## VIT-2 — Qui fait quoi

| Travail | Rôle exécutant |
| --- | --- |
| Tâche très rapide : lecture, recherche, relevé, lancer des tests, fusion simple | **modèle rapide** (sous-agent) |
| Tâche annexe, hors du contexte principal, qui peut tourner en arrière-plan sans délai critique : analyse, enquête, seconde lecture | **analyste** (lecture seule) |
| Développement complexe, gourmand en tokens | **exécutant de développement**, dans un worktree dédié |
| Architecture, sécurité du code, base de données, machines et infrastructure (conception comme relecture) | **modèle fort**, de l'un ou l'autre moteur ; jamais le modèle rapide, ni le modèle de l'analyste ou de l'exécutant |
| Avis du même niveau que l'agent principal, ou second avis (par exemple après l'avis d'un conseiller intégré à l'outil) | **modèle fort du moteur secondaire** |
| Ce qui exige les conteneurs, le cluster ou l'environnement d'exécution du projet (tests dans les conteneurs, migrations, cluster en lecture) | **modèle rapide** pour l'exécution, **modèle fort** si c'est de la conception |

*Pourquoi :* chaque travail a son rôle attitré, et l'architecture, la sécurité, la base
de données et l'infrastructure vont toujours à un modèle fort.
*Preuves :* journal des leçons, entrée VIT-2.

## VIT-3 — L'exécutant de développement travaille en accès complet, dans son worktree, et teste lui-même

- L'exécutant de développement est lancé **en accès complet**, dans un worktree dédié
  (décision du propriétaire).
- Il lance lui-même, dans l'environnement d'exécution du projet (conteneurs), les
  tests de ce qu'il modifie, et boucle jusqu'au vert.
- Le brief lui interdit : tout nettoyage global des ressources partagées (conteneurs,
  volumes, images), toute création, reconstruction ou recréation de conteneurs, et
  toute action sur le cluster autre que la lecture. Liste concrète : notes par outil.
- Toujours vérifier, dans l'en-tête de son journal, que son dossier de travail est
  bien le worktree : une reprise de session peut repartir dans le dépôt principal
  (voir les notes par outil).
- Pour l'analyse et la relecture, l'analyste et le relecteur restent en **lecture seule**.

*Pourquoi :* l'accès complet supprime des allers-retours coûteux ; les interdits du
brief protègent l'environnement partagé avec d'autres sessions.
*Preuves :* journal des leçons, entrée VIT-3.

## VIT-4 — Le modèle rapide sert de second contrôle

- Le modèle rapide relance les tests ciblés pour confirmer un résultat de l'exécutant ;
  la suite complète est celle de la CI (TST-2).
- Seulement les tests **des fichiers modifiés** (lint, compilation, tests qui les
  couvrent), jamais toute la suite pendant le travail (TST-1, TST-2).
- Ne jamais présenter un travail de l'exécutant comme fini sans cette vérification.

*Pourquoi :* relancer toute la suite à chaque passage coûte des dizaines de minutes.
*Preuves :* journal des leçons, entrée VIT-4.

## VIT-5 — L'exécutant vérifie lui-même la syntaxe de ce qu'il modifie

Le brief demande à l'exécutant de vérifier lui-même la syntaxe de chaque fichier
modifié (par exemple `php -l`, `node --check`, compilation du projet).

*Pourquoi :* une modification de texte en masse peut casser la syntaxe de nombreux
fichiers (apostrophes non échappées), invisible sans compilation.
*Preuves :* journal des leçons, entrée VIT-5.

## VIT-6 — Un moteur indisponible ne bloque pas la tâche

Quand le moteur secondaire n'est plus disponible (crédits épuisés, quota, outil
absent), la tâche part **immédiatement** au modèle du moteur principal le plus proche
en capacité et en consommation, avec le même brief, sans attendre la recharge :

| Rôle indisponible (moteur secondaire) | Remplaçant (moteur principal) |
| --- | --- |
| exécutant de développement, analyste, relecteur ordinaire | **modèle rapide** |
| modèle fort (conception, relecture sensible, second avis) | **modèle fort** |

- Le remplaçant a accès aux conteneurs et lance lui-même les tests de ce qu'il touche.
- La règle « jamais l'auteur en relecture » (REL-1) reste : si le remplaçant de
  l'auteur est le modèle rapide, la relecture va au modèle fort, et inversement.
- Vérifier d'abord qu'une passe interrompue n'a laissé aucun fichier à moitié modifié.

*Pourquoi :* la tâche part au remplaçant sans attendre la recharge.
*Preuves :* journal des leçons, entrée VIT-6.

## VIT-7 — Lancer un exécutant correctement

- Toujours une sortie visible : journal redirigé dans un fichier et fichier de réponse
  dédié ; jamais de sortie jetée.
- Toujours une limite de durée adaptée à la tâche.
- Surveiller le journal dès les premières secondes : l'en-tête (modèle, identifiant de
  session) doit apparaître tout de suite ; s'il n'apparaît pas, tuer et relancer.
- Respecter les pièges de lancement propres à l'outil (notes par outil ; par exemple
  une entrée standard laissée ouverte qui fait attendre l'outil indéfiniment).

*Pourquoi :* un exécutant lancé sans sortie visible ni limite peut rester bloqué sans
que personne ne le voie.
*Preuves :* journal des leçons, entrée VIT-7.

## VIT-8 — Surveiller la progression, pas seulement la vie du processus

- Attendre la fin d'un PID ne distingue pas un exécutant bloqué d'un exécutant qui
  travaille. Toute attente d'un exécutant passe par `scripts/agent-watchdog.sh`, lancé
  en arrière-plan, qui réveille la session s'il ne voit aucun fichier modifié depuis un
  seuil donné, ou une requête de base de données active trop longtemps.
- Les seuils se tirent d'une mesure (VAL-1) : silence supérieur à la plus longue
  commande attendue ; requête supérieure à plusieurs fois le test le plus long.
- Le PID se prend avec `$!` au lancement, ou dans `ps` en vérifiant la ligne de
  commande, **jamais par `pgrep -f` ni `pkill -f`** : le motif se trouve aussi dans la
  ligne de commande de celui qui le cherche (la surveillance se surveille elle-même, et
  un `pkill -f` peut tuer le shell qui l'a lancé).

*Pourquoi :* un exécutant figé peut passer pour un exécutant lent pendant très
longtemps, et la session l'annonce « toujours en cours ».
*Preuves :* journal des leçons, entrée VIT-8.

## VIT-9 — Donner à l'exécutant ses durées de référence

Le brief donne à l'exécutant ses durées de référence (durée mesurée de la suite, du
test le plus long), et exige qu'il arrête et analyse lui-même toute commande qui les
dépasse largement, au lieu d'attendre.

*Pourquoi :* sans référence, l'exécutant prend un blocage pour de la lenteur.
*Preuves :* journal des leçons, entrée VIT-9.

## VIT-10 — « Il n'a pas fini ? » : regarder l'activité réelle

À la question « il n'a pas fini ? », inspecter l'activité réelle (dernier fichier
modifié, requêtes actives, conteneurs), pas seulement le PID.

*Pourquoi :* un processus vivant ne prouve pas qu'il avance (VER-5).
*Preuves :* journal des leçons, entrée VIT-10.
