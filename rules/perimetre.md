# Périmètre et sécurité des fichiers

> Chaque règle porte un identifiant. La ligne « Preuves » renvoie au journal des
> leçons ; s'il n'est pas configuré, ignorer cette ligne sans erreur (voir LEC-5).

## PER-1 — Rester dans le dossier du projet

Ne jamais modifier de fichiers hors du dossier du projet, sauf travail sur des
documents bureautiques explicitement demandé.

*Pourquoi :* hors du projet, une modification n'est ni suivie ni réversible par le dépôt.
*Preuves :* journal des leçons, entrée PER-1.

## PER-2 — Ne pas toucher aux emplacements de la machine

Ne pas lire, éditer, supprimer, renommer ou nettoyer des fichiers sous les répertoires
système (par exemple : système Windows, internes de Docker Desktop, données
utilisateur Windows, internes de WSL), ni d'autres emplacements propres à la machine.

*Pourquoi :* une erreur à cet endroit peut casser la machine entière, au-delà du projet.
*Preuves :* journal des leçons, entrée PER-2.

## PER-3 — Demander avant toute action hors dépôt

Si une tâche semble nécessiter des fichiers système ou un état d'exécution au niveau
de la machine, s'arrêter et demander confirmation avant toute action hors dépôt.

*Pourquoi :* c'est à l'utilisateur d'accepter un risque qui dépasse le projet.
*Preuves :* journal des leçons, entrée PER-3.
