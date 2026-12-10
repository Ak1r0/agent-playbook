# Notes : conteneurs et cluster

> Chaque note porte un identifiant. La ligne « Preuves » renvoie au journal des
> leçons ; s'il n'est pas configuré, ignorer cette ligne sans erreur (voir LEC-5).

## OUT-20 — Interdits du brief d'un exécutant qui a accès à Docker (VIT-3)

Le brief interdit explicitement :
- `docker prune` sous toutes ses formes (`system prune`, `volume prune`, `container prune`…) ;
- `docker compose up`, `run` et `build` ;
- toute recréation de conteneur ;
- sur le cluster (`kubectl`), toute commande autre que la lecture.

Les tests se lancent dans les conteneurs déjà démarrés, par `docker exec`.

*Pourquoi :* Docker est partagé par plusieurs sessions ; une recréation ou un
nettoyage global casse le travail des autres.
*Preuves :* journal des leçons, entrée OUT-20.

## OUT-21 — Requête PostgreSQL bloquée

Le chien de garde (`scripts/agent-watchdog.sh`, VIT-8) peut interroger
`pg_stat_activity` dans un conteneur PostgreSQL pour repérer une requête active plus
longtemps qu'un seuil mesuré.

*Pourquoi :* un test figé sur une requête ne modifie aucun fichier et ressemble à de la lenteur.
*Preuves :* journal des leçons, entrée OUT-21.
