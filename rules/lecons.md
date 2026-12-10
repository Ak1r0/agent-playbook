# Leçons et journal des leçons

> Chaque règle porte un identifiant. La ligne « Preuves » renvoie au journal des
> leçons ; s'il n'est pas configuré, ignorer cette ligne sans erreur (voir LEC-5).

Deux choses distinctes portent le nom de « leçon » :
- les **leçons de travail** : ce qu'on apprend d'une correction de l'utilisateur et
  qu'on transforme en règle (LEC-1 à LEC-4) ;
- le **journal des leçons** : les récits d'incidents qui prouvent les règles de ce
  dépôt, rangés par identifiant de règle (LEC-5).

## LEC-1 — Capturer la leçon d'une erreur corrigée

- Quand l'utilisateur corrige une erreur récurrente, capturer la leçon dans une note
  persistante.
- Capturer les leçons durables après des corrections significatives ou des post-mortems.

*Pourquoi :* une correction non consignée est oubliée à la session suivante, et l'erreur revient.
*Preuves :* journal des leçons, entrée LEC-1.

## LEC-2 — Où ranger une leçon

- Leçon valable pour tous les projets : dans la mémoire persistante de l'outil, ou
  dans le fichier de leçons global de l'installation (voir les notes par outil et la
  couche locale).
- Leçon propre à un projet : dans `tasks/lessons.md` du dépôt (ou la convention
  équivalente du dépôt).

*Pourquoi :* une leçon rangée au mauvais niveau n'est pas lue là où elle sert.
*Preuves :* journal des leçons, entrée LEC-2.

## LEC-3 — Une leçon devient une règle concrète

Transformer les leçons en règles concrètes qui préviennent la même cause d'échec.

*Pourquoi :* un récit ne guide pas l'action ; une règle formulée sur la cause, si.
*Preuves :* journal des leçons, entrée LEC-3.

## LEC-4 — Relire les leçons avant une tâche semblable

Consulter les leçons pertinentes au début des tâches similaires.

*Pourquoi :* une leçon non relue ne protège de rien.
*Preuves :* journal des leçons, entrée LEC-4.

## LEC-5 — Le journal des leçons : preuves des règles, facultatif

- Chaque règle de ce dépôt se termine par « Preuves : journal des leçons, entrée <ID> ».
  Le journal des leçons range, par identifiant de règle, les incidents réels qui l'ont
  motivée.
- Son emplacement est déclaré dans la couche locale de l'installation, jamais dans ce
  dépôt. Il est privé par défaut.
- Le lire quand une règle paraît arbitraire, quand on hésite à l'appliquer, ou avant
  de proposer de la modifier.
- **Jamais bloquant** : si aucun journal n'est déclaré, si l'emplacement n'existe pas,
  ou si l'entrée est absente, continuer sans erreur ; la règle s'applique telle
  qu'écrite.
- Un nouvel incident qui prouve une règle s'ajoute au journal sous l'identifiant de
  cette règle ; il n'entre pas dans le texte de la règle.

*Pourquoi :* un agent applique mal une règle dont il ne voit pas la raison, mais les
récits d'incidents alourdissent les règles et contiennent des informations privées.
*Preuves :* journal des leçons, entrée LEC-5.
