# Tests et validation

> Chaque règle porte un identifiant. La ligne « Preuves » renvoie au journal des
> leçons ; s'il n'est pas configuré, ignorer cette ligne sans erreur (voir LEC-5).

Un projet peut détailler ces règles dans sa propre documentation ; ce fichier reste la
règle commune.

## Quand lancer quels tests

### TST-1 — Pendant le travail : seulement les tests ciblés

Pendant le travail, ne lancer que les tests ciblés par la modification (lint,
compilation, tests qui couvrent les fichiers modifiés).

*Pourquoi :* relancer toute la suite à chaque passage coûte des dizaines de minutes
sans signal supplémentaire.
*Preuves :* journal des leçons, entrée TST-1.

### TST-2 — La suite complète est jouée par la CI sur la PR, pas en local

- On ne rejoue pas la suite complète sur la machine avant d'ouvrir la PR : la CI la
  joue de toute façon, et **c'est son verdict qui fait foi**.
- Une PR n'est annoncée prête **qu'après lecture de ce verdict**.
- Le prix accepté : un rouge se découvre après le push et coûte un aller-retour de
  correction.
- Seule exception : un projet sans CI qui joue la suite complète. La suite tourne
  alors **une seule fois**, juste avant la PR, jamais à chaque passage de correction.

Décision du propriétaire, qui remplace une décision antérieure de jouer la suite
complète en local avant la PR.

*Pourquoi :* la suite locale coûtait de longues minutes par PR pour un résultat que la
CI donne de toute façon.
*Preuves :* journal des leçons, entrée TST-2.

### TST-3 — Un test se voit rouge une fois avant d'être cru

Un nouveau test se voit rouge **une seule fois, à sa création** : neutraliser la ligne
qu'il protège, constater l'échec, restaurer. Ne pas refaire ces neutralisations à
chaque revalidation.

*Pourquoi :* un test jamais vu rouge peut ne rien vérifier ; refaire la preuve à
chaque passage coûte sans rien apprendre.
*Preuves :* journal des leçons, entrée TST-3.

## Quels tests écrire

### TST-4 — Une règle métier = un test, par le chemin réel

Une règle métier = un test, passé par le chemin réel (route, commande, script,
interface publique), avec ses refus de droits. Les tests unitaires sont réservés à la
logique pure.

*Pourquoi :* seul le chemin réel prouve ce que l'utilisateur obtiendra (TRA-4).
*Preuves :* journal des leçons, entrée TST-4.

### TST-5 — Pas de recherche de texte dans le code source pour prouver un comportement

On exécute le code. Un garde-fou d'architecture qui vérifie une structure reste permis.

*Pourquoi :* un test qui cherche une chaîne reste vert quand le comportement disparaît,
et devient rouge sur un simple renommage.
*Preuves :* journal des leçons, entrée TST-5.

### TST-6 — Pas de test qui vérifie qu'une fonction supprimée a disparu

*Pourquoi :* ce qui n'existe plus n'a rien à protéger.
*Preuves :* journal des leçons, entrée TST-6.

### TST-7 — Accélérer un test ne doit jamais le fausser

« Tester un truc qu'on a prévu à l'avance ne vaut pas tester le code du projet. »
Avant de retirer une attente :
- si le test attend une sortie du projet, attendre l'événement réellement émis par le
  code, que le test n'injecte jamais ;
- si la lenteur est imitée par une doublure, la réduire seulement si le code n'en
  dépend pas ;
- si l'attente est le comportement testé (délai, échéance, pause), la garder réelle.

Pas de code produit ajouté pour les tests. **Dans le doute, ne pas y toucher.**

*Pourquoi :* un test plus rapide qui ne vérifie plus le code du projet est pire qu'un
test lent : il donne une fausse confiance.
*Preuves :* journal des leçons, entrée TST-7.

### TST-8 — Un test qui attend un processus ou un événement échoue vite et clairement

- Un processus lancé par le test (worker, serveur, script) qui meurt fait échouer le
  test tout de suite, au lieu d'attendre le délai maximal du lanceur de tests.
- Toute attente d'événement garde un délai de garde, avec un message d'échec qui dit
  ce qui n'est pas arrivé.

*Pourquoi :* un test bloqué jusqu'au délai maximal coûte du temps, et son échec
n'explique rien.
*Preuves :* journal des leçons, entrée TST-8.

### TST-9 — Un budget de durée par suite, tiré d'une mesure

- Chaque suite a un budget de durée fixé à partir d'une mesure (VAL-1).
- Un test de plus de 2 s se justifie.
- Les tests lents par nature vont dans un groupe exclu des passes rapides locales, et
  joué par la CI avec le reste de la suite.

*Pourquoi :* la durée d'une suite se fixe d'après une mesure, pas au jugé (VAL-1).
*Preuves :* journal des leçons, entrée TST-9.

### TST-10 — Une suite lente se soigne d'abord par son socle

Une suite lente se soigne d'abord par son socle (base recréée à chaque test,
processus relancés), avant de supprimer des tests.

*Pourquoi :* supprimer des tests rapporte souvent presque rien, quand le socle peut
coûter la moitié de la suite.
*Preuves :* journal des leçons, entrée TST-10.
