# Rôles, moteurs et première utilisation

Les règles de ce dépôt nomment des **rôles** et des **outils génériques**, jamais un
modèle ou un produit. Ce fichier décrit chaque rôle par ce qu'on attend de lui, et
dit comment une installation choisit le modèle qui tient chaque rôle.

## Rôles

| Rôle | Ce qu'on attend de lui | Choix par défaut | Règles |
| --- | --- | --- | --- |
| **agent principal** | dialogue avec l'utilisateur, clarifie, prépare les briefs, délègue, vérifie, restitue ; ne code pas | le plus fort disponible | VIT-1 |
| **modèle rapide** | rapide et économique pour exécuter : lecture, recherche, relevé, tests, fusion simple, second contrôle des tests, relecture ordinaire | le plus rapide disponible | VIT-2, VIT-4, REL-2 |
| **analyste** | tâches annexes en arrière-plan, en lecture seule : analyse, enquête, seconde lecture, relecture ordinaire | le plus rapide disponible du moteur secondaire, sinon du moteur principal | VIT-2, REL-2 |
| **exécutant de développement** | rapide et économique pour écrire : développement dans un worktree dédié, en accès complet, tests compris | le plus rapide disponible du moteur secondaire, sinon du moteur principal | VIT-2, VIT-3, VIT-5 |
| **modèle fort** | conception (architecture, sécurité, base de données, infrastructure), relecture sensible, second avis ; un par moteur | le plus fort disponible de chaque moteur | VIT-2, REL-2, REL-5 |
| **relecteur indépendant** | relit un diff qu'il n'a pas écrit : le relecteur n'est jamais l'auteur | choisi selon REL-2 | REL-1, REL-2 |

## Moteurs

Un **moteur** est une famille de modèles indépendante : un fournisseur, ou un outil
d'agent, avec ses propres modèles.
- Le **moteur principal** est celui de l'agent principal ; il fournit aussi le modèle
  rapide et un modèle fort.
- Le **moteur secondaire** est facultatif. Quand il existe, il fournit l'analyste,
  l'exécutant de développement et un second modèle fort.

L'expression « un autre moteur que celui de l'auteur » (REL-1, REL-2) est relative :
elle désigne celui des deux moteurs qui n'a pas écrit le code. Avec un seul moteur :
REL-7.

## ROL-1 — Première utilisation : demander les choix, puis les enregistrer hors du dépôt

- L'agent cherche le **fichier local de choix** : par défaut
  `~/.config/agent-playbook/choix.md`, ou le chemin déclaré dans la couche locale.
- S'il n'existe pas, l'agent demande à l'utilisateur quel modèle il met derrière
  chaque rôle du tableau ci-dessus. Pour chaque rôle, il propose le choix par défaut
  décrit par le profil (« le plus fort disponible », « le plus rapide disponible »).
- Il enregistre la réponse dans ce fichier local, **hors de ce dépôt**.
- **Jamais bloquant** : tant que le fichier n'existe pas, l'agent applique les choix
  par défaut et le signale en une ligne.

*Pourquoi :* les modèles disponibles changent d'une installation à l'autre ; le dépôt
décrit des profils, l'utilisateur choisit les modèles.
*Preuves :* journal des leçons, entrée ROL-1.

Contenu type du fichier de choix :

```markdown
# Choix des modèles

| Rôle | Moteur | Modèle | Comment le lancer |
| --- | --- | --- | --- |
| agent principal | <moteur> | <modèle> | <session interactive> |
| modèle rapide | <moteur> | <modèle> | <sous-agent, paramètre de modèle> |
| analyste | <moteur> | <modèle> | <commande, lecture seule> |
| exécutant de développement | <moteur> | <modèle> | <commande, accès complet, dans le worktree> |
| modèle fort (moteur principal) | <moteur> | <modèle> | <…> |
| modèle fort (moteur secondaire) | <moteur> | <modèle> | <…> |
```

## Outils génériques (tous facultatifs, jamais bloquants)

| Outil | Rôle | Si absent |
| --- | --- | --- |
| **journal des travaux** | état de reprise de chaque chantier, par projet | sauter les règles JDT (JDT-0) |
| **outil support** | gestion des tickets d'assistance, d'anomalie et d'évolution | les agents spécialisés qui s'en servent ne s'utilisent pas |
| **journal des leçons** | récits d'incidents qui prouvent les règles, par identifiant | ignorer les lignes « Preuves » (LEC-5) |

Leur branchement réel, l'emplacement du journal des leçons et la liste des chemins
sensibles de chaque projet (REL-3) se déclarent dans la couche locale, hors de ce dépôt.
