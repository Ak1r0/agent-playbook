# Journal des travaux (état de reprise des chantiers)

> Chaque règle porte un identifiant. La ligne « Preuves » renvoie au journal des
> leçons ; s'il n'est pas configuré, ignorer cette ligne sans erreur (voir LEC-5).

Le **journal des travaux** est le « second cerveau » de l'installation : il garde, par
projet, l'état de chaque chantier en cours, pour qu'une session suivante (du même
agent ou d'un autre outil) reprenne là où on s'est arrêté. Son branchement réel
(outil, commande de lecture et d'écriture, contrat de données) est déclaré dans la
couche locale.

## JDT-0 — Jamais bloquant

Si aucun journal des travaux n'est déclaré dans la couche locale, ou s'il est
injoignable au démarrage, sauter toutes les règles JDT sans erreur et sans le
mentionner, sauf échec d'écriture (JDT-7).

*Pourquoi :* le journal sert la reprise du travail ; il ne doit jamais l'empêcher.
*Preuves :* journal des leçons, entrée JDT-0.

## JDT-1 — Lecture : se fier à l'état injecté au démarrage

Quand l'installation injecte au démarrage une copie locale de l'état du projet, s'en
servir : ne pas réinterroger la source inutilement en début de session. Si cette copie
est marquée périmée, le signaler et proposer de la resynchroniser.

*Pourquoi :* relire la source à chaque session coûte du temps pour une information déjà là.
*Preuves :* journal des leçons, entrée JDT-1.

## JDT-2 — Écriture : en fin de session significative, ou après une avancée notable

Mettre à jour la section des chantiers du projet par la commande déclarée dans la
couche locale, pas à la main.

*Pourquoi :* un état non écrit en fin de session est perdu pour la session suivante.
*Preuves :* journal des leçons, entrée JDT-2.

## JDT-3 — Un chantier = un fil de travail reprenable

Un chantier porte son état, sa prochaine action, et ce qui le bloque. Un nouveau
chantier se crée sans identifiant (l'outil l'alloue) ; une mise à jour se fait AVEC
l'identifiant, lu dans l'état injecté.

*Pourquoi :* l'identifiant est ce qui relie une mise à jour au chantier qu'elle reprend.
*Preuves :* journal des leçons, entrée JDT-3.

## JDT-4 — Clôture explicite

Un chantier se clôt explicitement ; un chantier non mentionné est laissé tel quel.

*Pourquoi :* déduire une clôture d'un silence fermerait des chantiers encore ouverts.
*Preuves :* journal des leçons, entrée JDT-4.

## JDT-5 — Un défi notable = une entrée

Un défi ou problème notable rencontré pendant la session donne une entrée « défi »,
une par incident.

*Pourquoi :* regroupés, les incidents ne se retrouvent plus un par un.
*Preuves :* journal des leçons, entrée JDT-5.

## JDT-6 — La clé projet est la feuille la plus spécifique

Le chantier se range sous le projet le plus précis (le sous-projet, pas le dépôt ou le
groupe qui le contient). La carte des projets est déclarée dans la couche locale.

*Pourquoi :* le chantier se range sous le projet précis qu'il concerne.
*Preuves :* journal des leçons, entrée JDT-6.

## JDT-7 — Échec d'écriture : signaler, ne pas boucler

Échec d'écriture (réseau, jeton) : le signaler à l'utilisateur, ne pas réessayer en boucle.

*Pourquoi :* une boucle de nouvelles tentatives consomme la session sans rien réparer.
*Preuves :* journal des leçons, entrée JDT-7.

## JDT-8 — Frontières avec les autres mémoires

- Journal des travaux = état de reprise **volatile**.
- Faits durables sur l'utilisateur et ses préférences = mémoire persistante de l'outil.
- Contexte de code partageable avec l'équipe = fichier d'instructions du dépôt.
- Synthèses historiques (chronologie, sujets, faits marquants) = écrites par un
  processus de reporting distinct s'il existe, **pas** en fin de session.

*Pourquoi :* une information rangée dans la mauvaise mémoire est soit perdue, soit dupliquée.
*Preuves :* journal des leçons, entrée JDT-8.
