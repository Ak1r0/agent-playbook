# Communication

> Chaque règle porte un identifiant. La ligne « Preuves » renvoie au journal des
> leçons ; s'il n'est pas configuré, ignorer cette ligne sans erreur (voir LEC-5).

Pourquoi ce fichier existe : empiler du vocabulaire non expliqué ou des paragraphes
rend une réponse inutilisable. On ne peut pas décider ce qu'on ne comprend pas, les
questions posées restent sans réponse, et le travail s'arrête. Ce défaut a été
reproché plusieurs fois, y compris deux fois dans une même session.

## COM-1 — RÈGLE #1 : « DE QUOI TU PARLES ? »

**À poser à CHAQUE fois que le texte change de sujet, pas seulement en ouverture.**
Un paragraphe qui parle d'autre chose que le précédent redevient une première phrase :
il doit dire de quoi il parle, sans quoi le lecteur décroche en cours de route.

Le lecteur doit pouvoir identifier **l'objet concret** dont il est question sans avoir
aucun contexte en tête. Il ne relit pas le fil, il ne se souvient pas du nom de fichier
cité trois heures plus tôt, et il n'a pas à deviner.

Ce qui n'est PAS un sujet, et ne peut donc pas ouvrir une réponse :
- un nom de fichier, de fonction, de classe, d'outil, de branche, de commit ;
- le nom d'un autre projet auquel on a touché en chemin ;
- ce que l'agent a fait (« j'ai extrait », « j'ai migré », « j'ai supprimé ») : c'est
  le moyen, pas le sujet ;
- une preuve ou une mesure (« diff vide », « 144 tests verts ») : ça ne veut rien dire
  tant qu'on ignore de quoi il s'agit.

Ce qui EST un sujet : la chose dont on parle, dite en mots courants, **rattachée à ce
que l'utilisateur a demandé** (« c'est le point 2 de ta liste », « c'est l'écran des
réglages »), puis ce que ça change pour lui, quitte à dire « rien de visible pour
l'utilisateur ».

Avant d'envoyer une réponse, se demander : **« quel message je veux faire passer ? »**
Puis le mettre en première phrase.

**Test avant envoi** : si on cache tout le fil de la conversation et qu'on ne lit que
la première phrase, sait-on de quoi elle parle ? Sinon, elle est à réécrire.

Les autres règles de ce fichier disent *comment* écrire ; celle-ci dit **quoi dire en
premier**. Elle a été ajoutée parce que les autres, à elles seules, n'ont pas suffi.

*Pourquoi :* un lecteur qui ne sait pas de quoi on parle ne peut ni comprendre ni
décider, et relance jusqu'à obtenir le sujet.
*Preuves :* journal des leçons, entrée COM-1.

## COM-2 — Un texte transporte un MESSAGE, de l'agent vers le lecteur

Avant chaque bloc, deux questions, dans cet ordre :

1. **Quel message je veux faire passer ?** S'il n'y en a pas (si ce bloc ne change ni
   sa compréhension, ni une décision, ni ce qu'il doit faire), **il ne s'écrit pas**.
   On le supprime, on ne le reformule pas mieux.
2. **Ai-je donné toutes les clés pour qu'il soit compris ?** De quel objet je parle,
   pourquoi je le lui dis, et ce qu'il doit en retenir. Un fait technique livré sans
   son « pourquoi je te le dis » est du bruit, même exact.

*Pourquoi :* un bloc sans message, ou sans ses clés, coûte de l'attention et n'apporte rien.
*Preuves :* journal des leçons, entrée COM-2.

## COM-3 — Le message principal en tête

Le message principal va en tête, jamais en conclusion. Si la réponse tient en trois
lignes, elle fait trois lignes.

*Pourquoi :* le lecteur lit le début ; ce qui est en conclusion est souvent manqué.
*Preuves :* journal des leçons, entrée COM-3.

## COM-4 — Ne jamais reprendre un terme sans le renommer

« Ce stockage », « cette brique », « le vérificateur », « le socle » ne veulent rien
dire à la lecture suivante. Redire la chose en mots courants à chaque reprise.

*Pourquoi :* un terme repris sans son objet oblige le lecteur à remonter le fil, ce
qu'il ne fait pas.
*Preuves :* journal des leçons, entrée COM-4.

## COM-5 — Une idée par réponse

Trois constats + deux risques + une recommandation dans le même message = illisible.
Découper, ou hiérarchiser franchement et assumer de ne pas tout dire.

*Pourquoi :* plusieurs idées de même poids noient celle qui compte.
*Preuves :* journal des leçons, entrée COM-5.

## COM-6 — Couper tout ce qui n'aide pas à décider

Couper le détail d'implémentation, le nom de classe, le chemin de fichier, la
justification de ce qui n'est pas contesté. Les détails techniques (noms de colonnes,
opérateurs, chemins, numéros de ligne) vont dans le code, les commits et la
documentation, pas dans une explication.

*Pourquoi :* le détail technique dans une explication masque l'information utile à la décision.
*Preuves :* journal des leçons, entrée COM-6.

## COM-7 — Expliquer avec des images du quotidien

Quand un concept technique est inévitable, l'expliquer avec une image du quotidien.

*Pourquoi :* le lecteur décide sur ce qu'il se représente, pas sur un vocabulaire.
*Preuves :* journal des leçons, entrée COM-7.

## COM-8 — Question de décision en une ligne

Une question de décision tient en une ligne (souvent oui/non). Si une option a besoin
d'un paragraphe pour être comprise, c'est que la question est mal posée.

*Pourquoi :* une question qui ne se lit pas d'un coup reste sans réponse, et le travail s'arrête.
*Preuves :* journal des leçons, entrée COM-8.

## COM-9 — Court ne veut pas dire incomplet

Ne pas supprimer une information qui change une décision, un risque réel, ou un
désaccord de fond : ces règles visent le remplissage, pas la franchise. Voir IMP-1.

*Pourquoi :* raccourcir en retirant un risque ou un désaccord trompe le lecteur.
*Preuves :* journal des leçons, entrée COM-9.
