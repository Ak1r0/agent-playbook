# Notes : Codex CLI

> Chaque note porte un identifiant. La ligne « Preuves » renvoie au journal des
> leçons ; s'il n'est pas configuré, ignorer cette ligne sans erreur (voir LEC-5).

Ne s'applique que si l'installation utilise Codex CLI pour un rôle (voir la couche locale).

## OUT-1 — Toujours `</dev/null` sur `codex exec`

`codex exec` lit l'entrée standard (« Reading additional input from stdin… ») : si
elle reste ouverte, il attend indéfiniment. Toujours rediriger l'entrée standard
depuis `/dev/null`.

*Pourquoi :* sans cela, le processus semble planté jusqu'à sa limite de durée.
*Preuves :* journal des leçons, entrée OUT-1.

## OUT-2 — Sortie visible et limite de durée (application de VIT-7)

```bash
timeout <durée> codex exec -m <modèle> -C <dossier> -o <fichier-réponse> "<brief>" \
  </dev/null > <journal> 2>&1
```

- `> <journal> 2>&1` et `-o <fichier de réponse>`, jamais `>/dev/null`.
- L'en-tête du journal (`model:`, `session id`, `workdir`) doit apparaître dans les
  premières secondes.

*Pourquoi :* c'est le seul moyen de voir tout de suite qu'un lancement est parti, et où.
*Preuves :* journal des leçons, entrée OUT-2.

## OUT-3 — Une reprise (`resume`) exige `-C <worktree>`

Une reprise de session sans `-C <worktree>` repart dans le dépôt principal. Toujours
passer `-C`, puis vérifier `workdir` dans l'en-tête du journal (VIT-3).

*Pourquoi :* l'exécutant modifierait alors le dépôt principal au lieu de son worktree.
*Preuves :* journal des leçons, entrée OUT-3.

## OUT-4 — Modes d'accès

- Exécutant de développement (VIT-3) : accès complet, `-c sandbox_mode="danger-full-access"`.
- Analyse et relecture : lecture seule (`--sandbox read-only`, option vérifiée dans `codex exec --help`).
- L'effort de raisonnement se règle par `-c model_reasoning_effort=<low|medium|high>`.

*Pourquoi :* l'accès se règle par rôle, pas au cas par cas.
*Preuves :* journal des leçons, entrée OUT-4.

## OUT-5 — Crédits épuisés

Le message « Your workspace is out of credits » signale un moteur indisponible :
appliquer VIT-6 immédiatement.

*Pourquoi :* attendre la recharge arrête le travail.
*Preuves :* journal des leçons, entrée OUT-5.

## OUT-6 — Vérifier que la CLI répond avant de lancer

`codex --version` doit répondre avant tout lancement ; sinon le moteur est
indisponible (VIT-6).

*Pourquoi :* sans réponse de la CLI, le moteur est indisponible et VIT-6 s'applique.
*Preuves :* journal des leçons, entrée OUT-6.

## OUT-7 — Leçons et instructions globales de Codex

- Leçons valables pour tous les projets (LEC-2) : `$CODEX_HOME/lessons.md`.
- Instructions globales : `AGENTS.md` de `$CODEX_HOME` (emplacement non vérifié dans la
  documentation de Codex). Que Codex suive les imports `@fichier` n'est pas vérifié
  non plus ; le point d'entrée `AGENTS.md` de ce dépôt liste donc les fichiers à lire.

*Pourquoi :* chaque outil a son propre emplacement de mémoire globale.
*Preuves :* journal des leçons, entrée OUT-7.

## OUT-8 — Installation

Le fichier d'instructions global de Codex (a priori `AGENTS.md` dans `$CODEX_HOME`,
non vérifié dans sa documentation) demande de lire le `AGENTS.md` de ce dépôt, puis
le `local.md` de la couche locale, avec leurs chemins absolus. Non vérifié : que
Codex suive une consigne de lecture de fichiers ; sinon, concaténer les fichiers
listés dans `AGENTS.md`.

*Pourquoi :* Codex ne lit qu'un fichier d'instructions global.
*Preuves :* journal des leçons, entrée OUT-8.
