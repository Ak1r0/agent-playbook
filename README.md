# agent-playbook

Règles personnelles d'utilisation des agents d'IA de développement : comment
communiquer, vérifier avant d'affirmer, répartir le travail entre modèles, relire,
tester, et ne jamais fusionner ni publier sans accord. Elles sont écrites **par rôle** (agent
principal, exécutant de développement, analyste, relecteur indépendant, modèle rapide,
modèle fort), pas par outil, pour servir à n'importe quel outil d'agent.

## Règle n° 1 de ce dépôt : aucune information d'entreprise

Ce dépôt est **public**. Il ne contient, et ne doit jamais contenir :
- aucun nom d'entreprise, de client, de projet interne, d'hébergeur ou de personne ;
- aucun chemin, aucune URL, aucun nom de serveur internes ;
- aucun récit d'incident, même anonymisé (pour l'instant) ;
- aucun secret, jeton ou identifiant.

Tout ce qui est propre à une installation ou à une entreprise vit dans une **couche
locale privée**, hors de ce dépôt. Chaque commit est relu avant le push avec cette
règle en tête.

## Contenu

| Chemin | Rôle |
| --- | --- |
| `CLAUDE.md` | point d'entrée par imports `@fichier` des règles |
| `AGENTS.md` | point d'entrée générique : liste des mêmes fichiers à lire |
| `roles.example.md` | rôles décrits par ce qu'on attend d'eux, moteurs, et guide de première utilisation (ROL-1) |
| `rules/` | les règles, chacune avec un identifiant (`COM-1`, `VIT-3`…), son « pourquoi » en une ligne, et un renvoi au journal des leçons |
| `notes-par-outil/` | ce qui ne vaut que pour un outil précis (pièges de lancement, options) |
| `agents/` | définition du pilote de l'exécutant de développement |
| `commands/` | déroulé « exécutant dans un worktree isolé » |
| `scripts/agent-watchdog.sh` | chien de garde qui réveille la session quand un exécutant n'avance plus (VIT-8) |

## Trois outils génériques, jamais bloquants

Les règles s'appuient sur trois outils, tous **facultatifs**. Absents ou non
configurés, les règles qui s'en servent se sautent sans erreur.

- **Journal des travaux** : le « second cerveau » qui garde l'état de chaque chantier
  pour la session suivante (règles JDT).
- **Outil support** : la gestion des tickets d'assistance, d'anomalie et d'évolution
  (servie par des agents spécialisés qui vivent hors de ce dépôt).
- **Journal des leçons** : les récits d'incidents réels qui prouvent chaque règle,
  rangés par identifiant (LEC-5). Privé par défaut.

Leur branchement réel (outil, commandes, emplacements) se déclare dans la couche locale.

## La couche locale

Un dossier privé, hors de ce dépôt, qui contient au minimum un fichier `local.md` :
- la correspondance entre rôles et modèles réels, et la façon de lancer chacun ;
- le branchement des outils génériques (ou « aucun ») ;
- l'emplacement du journal des leçons ;
- la liste des chemins sensibles de chaque projet (REL-3).

Le choix des modèles par rôle vit dans un fichier local distinct, créé à la première
utilisation (ROL-1).

D'autres agents spécialisés (stratégie de test, ergonomie, analyse de tickets)
existent hors de ce dépôt, dans la couche locale.

## Installation

1. Cloner ce dépôt où l'on veut.
2. Créer la couche locale, hors du dépôt.
3. Faire charger les règles par l'outil d'agent : par le point d'entrée `CLAUDE.md`
   (imports `@fichier`) ou `AGENTS.md` (liste de fichiers à lire), selon l'outil. Le
   détail par outil est dans `notes-par-outil/`.
4. À la première session, l'agent demande quel modèle tient chaque rôle et enregistre
   la réponse hors du dépôt (ROL-1).

Après installation, une modification des règles se fait dans ce dépôt, se commite et
se relit avant le push (règle n° 1 ci-dessus).

## Ajouter ou modifier une règle

- Ranger la règle dans le fichier de son sujet, avec un identifiant neuf (jamais
  réutiliser un identifiant retiré).
- Garder son « pourquoi » en une ligne générique dans son texte.
- Raccourcir ou fusionner est permis ; perdre le sens ou l'importance d'une règle,
  jamais. L'intensité d'une mise en garde fait partie de son sens.
- Le récit de l'incident qui la motive va dans le journal des leçons privé, sous son
  identifiant, jamais ici.
