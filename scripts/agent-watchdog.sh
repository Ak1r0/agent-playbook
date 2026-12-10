#!/bin/bash
# Chien de garde d'un exécutant (ou de tout processus long) : sort dès qu'il FINIT ou qu'il N'AVANCE PLUS,
# pour réveiller la session qui l'a lancé au lieu de la laisser attendre un processus bloqué (règle VIT-8).
#
# Usage : agent-watchdog.sh <PID> <silence_max_s> <chemin> [<chemin>...] [-- <conteneur_pg> <requete_max_s>]
#   <PID>            processus surveillé (l'exécutant, lancé détaché, par exemple avec setsid nohup).
#                    Le prendre avec $! au lancement, jamais avec pgrep -f.
#   <silence_max_s>  durée sans AUCUN fichier modifié sous les chemins = blocage.
#                    À tirer d'une mesure : plus que la plus longue commande attendue
#                    (ex. durée mesurée de la suite de tests lancée par l'exécutant).
#   <chemin>...      journal de l'exécutant, worktree, dossier de sorties de test
#   -- <conteneur_pg> <requete_max_s>  optionnel : signale une requête PostgreSQL active plus longtemps
#                    que <requete_max_s> (à tirer du test le plus long mesuré).
# Sorties : 0 « TERMINÉ », 2 requête bloquée, 3 silence. Vérification toutes les 60 s.
set -u
PID=$1; SILENCE=$2; shift 2
PATHS=(); PG=""; QMAX=""
while [ $# -gt 0 ]; do
  if [ "$1" = "--" ]; then PG=$2; QMAX=$3; break; fi
  PATHS+=("$1"); shift
done
while kill -0 "$PID" 2>/dev/null; do
  sleep 60
  kill -0 "$PID" 2>/dev/null || break
  if [ -n "$PG" ] && docker ps --format '{{.Names}}' | grep -qx "$PG"; then
    LONG=$(docker exec --user postgres "$PG" psql -Atc "SELECT round(extract(epoch FROM now()-query_start)) || 's ' || left(query,160) FROM pg_stat_activity WHERE state='active' AND pid<>pg_backend_pid() AND now()-query_start > interval '$QMAX seconds' LIMIT 1" 2>/dev/null)
    [ -n "$LONG" ] && { echo "BLOQUÉ : requête active depuis $LONG"; exit 2; }
  fi
  RECENT=$(find "${PATHS[@]}" -newermt "-$SILENCE seconds" -type f -not -path '*/node_modules/*' -not -path '*/.git/*' 2>/dev/null | head -1)
  [ -z "$RECENT" ] && { echo "BLOQUÉ : aucun fichier modifié depuis $SILENCE s sous ${PATHS[*]}"; exit 3; }
done
echo "TERMINÉ"
