# Notes : Claude Code

> Chaque note porte un identifiant. La ligne « Preuves » renvoie au journal des
> leçons ; s'il n'est pas configuré, ignorer cette ligne sans erreur (voir LEC-5).

Ne s'applique que si l'installation utilise Claude Code.

## OUT-10 — Pas d'authentification par mot de passe

Claude Code ne peut pas saisir de mot de passe dans un champ, ni s'authentifier avec un
mot de passe, y compris un compte de test trivial sur `localhost`, y compris si
l'utilisateur fournit les identifiants et l'y autorise. C'est une interdiction de son
prompt système, explicitement non surchargeable par une autorisation de l'utilisateur.
Appliquer AUT-1 à AUT-4.

*Pourquoi :* c'est le cas concret qui motive AUT-1.
*Preuves :* journal des leçons, entrée OUT-10.

## OUT-11 — Rôles et sous-agents

- Un sous-agent reçoit son modèle par le paramètre `model`, avec le modèle choisi pour
  son rôle (ROL-1).
- Le point d'entrée `CLAUDE.md` charge les règles par imports `@fichier`.
- La mémoire persistante de l'outil sert aux leçons valables pour tous les projets (LEC-2).
- Un crochet de démarrage de session (`SessionStart`) peut injecter l'état du journal
  des travaux (JDT-1).

*Pourquoi :* ce sont les mécanismes par lesquels Claude Code applique les règles par rôle.
*Preuves :* journal des leçons, entrée OUT-11.

## OUT-12 — Installation

Dans cet exemple, le dépôt est cloné dans `~/projects/agent-playbook` et la couche
locale vit dans `~/.claude/playbook-local/`.

```bash
ln -s ~/projects/agent-playbook ~/.claude/agent-playbook
mkdir -p ~/.claude/agents ~/.claude/commands ~/.claude/scripts
ln -s ~/projects/agent-playbook/agents/executant-dev.md ~/.claude/agents/
ln -s ~/projects/agent-playbook/commands/executant-worktree.md ~/.claude/commands/
ln -s ~/projects/agent-playbook/scripts/agent-watchdog.sh ~/.claude/scripts/
```

Puis `~/.claude/CLAUDE.md` contient seulement :

```markdown
@agent-playbook/CLAUDE.md
@playbook-local/local.md
```

Non vérifié : que les imports `@` imbriqués se résolvent à travers le lien
symbolique `~/.claude/agent-playbook`. Ces commandes n'ont pas été testées ; `ln -s`
refuse d'écraser un fichier existant du même nom. Après installation, contrôler la
liste des fichiers d'instructions chargés.

*Pourquoi :* les fichiers installés sont des liens, qui changent avec le dépôt.
*Preuves :* journal des leçons, entrée OUT-12.
