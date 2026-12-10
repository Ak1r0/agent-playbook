# Relecture de code (second regard)

> Chaque règle porte un identifiant. La ligne « Preuves » renvoie au journal des
> leçons ; s'il n'est pas configuré, ignorer cette ligne sans erreur (voir LEC-5).

Rôles et moteurs : voir `roles.example.md`.

## REL-1 — Le relecteur n'est jamais l'auteur

Ce qui fait la valeur d'une relecture : le relecteur n'est pas celui qui a écrit. Le
niveau du modèle compte moins, sauf sur les sujets sensibles.

*Pourquoi :* la valeur d'une relecture tient à ce que le relecteur n'est pas l'auteur.
*Preuves :* journal des leçons, entrée REL-1.

## REL-2 — Qui relit quel diff

| Diff | Relecture |
| --- | --- |
| Ordinaire | **un seul relecteur, d'un autre moteur que celui de l'auteur** : l'exécutant de développement (moteur secondaire) a écrit → le modèle rapide (moteur principal) relit ; un modèle du moteur principal a écrit → l'analyste (moteur secondaire) relit |
| Sensible (repéré par les chemins touchés, pas par l'impression) | **le modèle fort du moteur principal et celui du moteur secondaire**, les deux |

*Pourquoi :* un moteur différent a d'autres angles morts ; les sujets sensibles
méritent les deux meilleurs regards.
*Preuves :* journal des leçons, entrée REL-2.

## REL-3 — Chaque projet définit sa liste de chemins sensibles

Chaque projet définit sa liste de chemins sensibles **avant la première relecture**.
Elle couvre typiquement : l'isolation des données entre clients, les migrations de
base, la configuration de sécurité, tout fichier d'authentification, les droits
(permissions, autorisations), le déploiement et l'infrastructure, et ce qui touche aux
secrets. Les listes réelles sont déclarées dans la couche locale ou dans le dépôt du
projet.

*Pourquoi :* « sensible » jugé à l'impression varie d'une relecture à l'autre ; une
liste de chemins ne varie pas.
*Preuves :* journal des leçons, entrée REL-3.

## REL-4 — La liste est un plancher : on peut monter le niveau, jamais le descendre

En plus de la liste, un passage rapide d'un modèle qui n'a pas écrit le code peut
classer sensible un diff hors des chemins listés (requête qui contourne l'isolation,
droit vérifié seulement côté interface…). Ce passage ne peut que monter le niveau,
jamais le descendre.

*Pourquoi :* un risque peut se loger hors des chemins prévus ; l'inverse ne doit
jamais alléger un diff qui touche un chemin listé.
*Preuves :* journal des leçons, entrée REL-4.

## REL-5 — La conception sensible passe une fois par un modèle fort, au cadrage

La conception (architecture, sécurité, base de données, infrastructure) passe une
fois, au cadrage, par un modèle fort.

*Pourquoi :* une erreur de conception coûte le plus cher quand on la découvre après le code.
*Preuves :* journal des leçons, entrée REL-5.

## REL-6 — À revoir quand de nouveaux modèles sortent

La répartition des rôles (VIT-2) et des relectures (REL-2) est à revoir quand de
nouveaux modèles sortent.

*Pourquoi :* elle repose sur les forces et les coûts relatifs des modèles du moment.
*Preuves :* journal des leçons, entrée REL-6.

## REL-7 — Avec un seul moteur, la relecture se fait avec lui

Avec un seul moteur disponible, la relecture se fait avec lui. Elle serait plus forte
avec un second moteur, parce qu'un relecteur d'un autre moteur ne partage pas les
angles morts de l'auteur.

*Pourquoi :* le second moteur est facultatif ; son absence ne bloque pas la relecture.
*Preuves :* journal des leçons, entrée REL-7.
