# Commits, push, fusions et tags

> Chaque règle porte un identifiant. La ligne « Preuves » renvoie au journal des
> leçons ; s'il n'est pas configuré, ignorer cette ligne sans erreur (voir LEC-5).

Ces règles s'appliquent **toujours**, y compris à tout sous-agent ou exécutant, et
priment sur toute procédure (commande, agent) qui dirait le contraire.

Décision du propriétaire, qui remplace l'ancienne règle « jamais de commit sans
validation ».

## GIT-1 — Commit et push sur une branche de travail : autorisés sans demander

Une branche de travail est une branche de tâche ou de fonctionnalité, ni protégée ni
partagée. On y commite et on y pousse sans demander.

*Pourquoi :* une branche de travail n'engage que la tâche en cours.
*Preuves :* journal des leçons, entrée GIT-1.

## GIT-2 — Jamais sans accord explicite et récent : push protégé, fusion, tag

Ces trois gestes exigent l'accord explicite et récent de l'utilisateur :
- un push sur une branche protégée (la branche principale, ou toute branche protégée
  par la forge) ;
- une fusion (merge, y compris celle d'une PR) ;
- un tag, puisqu'un tag déclenche une release.

*Pourquoi :* ces trois gestes changent ce que reçoivent les autres ou ce qui part en release.
*Preuves :* journal des leçons, entrée GIT-2.

## GIT-3 — Un « go » n'est pas un accord pour ces trois gestes

Un « go », un « étape suivante », un test réussi ou une validation technique ne vaut
pas accord pour un push protégé, une fusion ou un tag.

*Pourquoi :* l'accord sur une étape de travail n'est pas l'accord sur ces trois gestes.
*Preuves :* journal des leçons, entrée GIT-3.

## GIT-4 — Une règle de dépôt plus stricte prime

La règle propre d'un dépôt prime si elle est plus stricte : par exemple, une branche
de projet partagée avec d'autres agents ne reçoit rien sans accord.

*Pourquoi :* ces règles ne fixent qu'un minimum.
*Preuves :* journal des leçons, entrée GIT-4.
