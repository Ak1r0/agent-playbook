# Tests autonomes sur les environnements de développement locaux

> Chaque règle porte un identifiant. La ligne « Preuves » renvoie au journal des
> leçons ; s'il n'est pas configuré, ignorer cette ligne sans erreur (voir LEC-5).

## AUT-1 — Le fait à connaître : l'agent ne s'authentifie pas avec un mot de passe

Certains agents ne peuvent pas saisir de mot de passe dans un champ, ni s'authentifier
avec un mot de passe, y compris un compte de test trivial sur `localhost`, y compris si
l'utilisateur fournit les identifiants et l'y autorise : c'est une interdiction de leur
outil, non levable par une autorisation de l'utilisateur (voir OUT-10).
Ces règles ne la lèvent pas et n'essaient pas de la lever.

Si c'est le cas de l'agent : ne pas perdre de tours à en débattre avec l'utilisateur,
et ne pas lui proposer de pré-remplir l'identifiant : ça ne l'avance à rien.

*Pourquoi :* débattre d'une interdiction non levable fait perdre des tours sans rien débloquer.
*Preuves :* journal des leçons, entrée AUT-1.

## AUT-2 — L'absence de connexion ne bloque pas la tâche entière

Concrètement :

1. Faire d'abord tout ce qui ne dépend pas d'une session authentifiée : lire le code,
   appliquer le correctif, démarrer l'environnement, ouvrir l'onglet, préparer le
   parcours à dérouler.
2. Vérifier si un onglet déjà connecté existe : l'utilisateur laisse souvent une
   session ouverte dans son navigateur, et les sessions de développement survivent
   longtemps. Dans ce cas, enchaîner sans rien demander.
3. Sinon, demander la connexion **en une ligne**, avec l'URL exacte, puis reprendre
   toute la suite en autonomie : parcours, captures avant/après, vérifications.

Une demande de connexion, c'est une phrase, pas un paragraphe d'explication sur les
limites de l'agent.

*Pourquoi :* la connexion n'est qu'une étape ; tout le reste peut et doit avancer sans elle.
*Preuves :* journal des leçons, entrée AUT-2.

## AUT-3 — Piste de fond, à ne pas implémenter sans décision de l'utilisateur

La bonne solution est de supprimer l'authentification du parcours de test en
développement, pas de contourner la règle : une connexion automatique de développement
côté application, armée uniquement par une variable d'environnement présente dans le
conteneur de développement et gardée pour être inopérante ailleurs. Là, aucun secret
n'est manipulé par personne. Si un tel mécanisme existe déjà dans un projet, l'utiliser
et le dire à l'utilisateur.

*Pourquoi :* supprimer le besoin d'un secret vaut mieux que d'organiser sa manipulation.
*Preuves :* journal des leçons, entrée AUT-3.

## AUT-4 — Ce qui reste hors de question, quoi qu'il arrive

Production, préproduction, recette, démo publique, comptes nominatifs, SSO, secrets
d'un gestionnaire de mots de passe ou d'un `.env` de production. Et jamais de mot de
passe, même de développement, dans un message, un commit, une PR ou un ticket.

*Pourquoi :* ces accès touchent des données et des comptes réels ; un mot de passe
écrit quelque part y reste.
*Preuves :* journal des leçons, entrée AUT-4.
