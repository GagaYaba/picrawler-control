# Suivi des compétences RNCP 39583

Version du 7 décembre 2026 (mise à jour de l'après-midi : anomalie A-24 corrigée). État relevé sur `main` de `picrawler-control` (dernier commit : mise à jour du README, PR 31) et sur les dépôts de code (interrogation de l'API GitHub le 7 décembre 2026). Les critères sont ceux des grilles officielles d'évaluation des blocs 1 à 4, qui font foi : 34 compétences, dont 15 éliminatoires (★).

## Lecture du tableau

- **Statut** : `à faire` (aucun livrable), `en cours` (livrable commencé, non fusionné), `brouillon` (livrable fusionné avec des marqueurs [À …] ou des critères partiels), `prêt jury`.
- **Critères atteints** : lignes de l'auto-contrôle du livrable déclarées « Couvert » sans marqueur ouvert, sur le nombre de lignes de cet auto-contrôle. Pour une compétence sans livrable, le total est le nombre de critères de la grille. Une ligne dont un marqueur [À …] reste ouvert compte comme « partielle », pas comme atteinte.
- **Livrable sur `main`** : chemin du fichier présent sur `main`, sinon [À PRODUIRE].
- **Preuve concrète à produire** : ce qui doit exister en plus d'un document pour que le critère soit démontrable devant le jury (code et PR, CI verte, mesure datée avec résultats bruts, fiche d'essai sur le robot, issue, tag et journal des versions). Un document seul ne suffit pas pour une compétence qui porte sur du code, un essai ou un processus.
- **Règle de passage à `prêt jury`** : aucun marqueur [À …] non assumé (`grep -rn "\[À " docs/rncp`), aucune preuve dépendant d'un essai sur le robot, de l'entretien simulé ou d'une mesure non faite, et, pour une compétence ★, relecture du livrable contre la grille par un relecteur qui ne l'a pas rédigé.
- Aucune compétence n'est `prêt jury` à ce jour.

## Synthèse

| Indicateur | Valeur |
|---|---|
| Compétences avec un livrable fusionné (brouillon) | 13 sur 34 : C1.1.1, C1.1.2, C1.2.1, C1.2.2, C1.2.3, C1.3.1, C1.4.1, C1.4.2, C1.5, C1.6, C2.2.3, C3.1, C3.2.1 |
| Compétences en cours | 0 sur 34 |
| Compétences à faire | 21 sur 34 |
| Compétences prêt jury | 0 sur 34 |
| Critères atteints | 31 sur 158 (total recompté : voir « Lecture du tableau ») |
| Éliminatoires avec un livrable | 7 sur 15 : C1.1.1, C1.2.2, C1.4.1, C1.6, C2.2.3, C3.1, C3.2.1 (C1.2.2 : 5 critères sur 8, les autres moins de la moitié) |
| Éliminatoires sans livrable | 8 sur 15 : C1.3.2, C2.2.1, C2.2.2, C2.3.1, C3.4.2, C4.1.2, C4.2.1, C4.3.2 |
| Preuves concrètes déjà produites (code, CI, tag, issue) | Une chaîne réelle : anomalie A-24 (issue, PR avec CI verte, fiche d'essai sur la Pi). Aucun tag ni CHANGELOG. Voir « Preuve concrète produite : anomalie A-24 » |

## État des dépôts (relevé du 7 décembre 2026)

| Dépôt | Branche par défaut | Contenu de `main` | Contenu de `develop` | Tags et versions | Protection de `main` | Détection de secrets | Issues |
|---|---|---|---|---|---|---|---|
| picrawler-control | `main` | README, `CLAUDE.md`, `docs/`, sous-modules | sans objet | tag `archive-telepresence` seul | non | activée, avec blocage à l'envoi | aucune |
| picrawler-backend | `main` | README et `.github` | code, tests (unitaires, contrat, API), CI | `archive-telepresence`, `archive-telepresence-main` ; aucune version | non | désactivée | aucune |
| picrawler-frontend | `main` | README et `.github` | code, CI | `archive-telepresence`, `archive-telepresence-main` ; aucune version | non | désactivée | aucune |
| picrawler-robot | `main` | README et `.github` | code, tests, outils, CI, règle de pare-feu `firewall/` | `archive-telepresence` ; aucune version | non | désactivée | 1 ouverte (n° 16, A-24) |
| picrawler-ai | `main` | README | `CLAUDE.md` et README seulement (aucun code, aucune CI) | `archive-telepresence` ; aucune version | non | désactivée | aucune |

Lecture : le code vit sur `develop`, `main` ne porte pas encore de livraison. Le modèle d'issue « Anomalie » est fusionné sur `develop` des dépôts backend, frontend et robot. Aucune version taguée au sens semver, aucun `CHANGELOG.md`, aucun tableau GitHub Projects : les compétences C2.2.4, C4.3.2 et C3.2.1 n'ont donc encore aucune preuve concrète.

## Suivi par compétence

### Bloc 1

| Code | ★ | Livrable attendu | Statut | Critères atteints | Livrable sur `main` | Preuve concrète à produire | Reste à faire |
|---|---|---|---|---|---|---|---|
| C1.1.1 | ★ | Cartographie des parties prenantes | brouillon | 1 sur 3 | `docs/rncp/C1.1.1_stakeholder-map.md` | Compte rendu daté de l'entretien simulé sur le compagnon, qui confirme les fiches des utilisateurs | Niveaux d'implication [À CONFIRMER] ; fiches d'utilisateurs fondées sur l'ancien scénario ; entretien [À RÉALISER] par la candidate. |
| C1.1.2 |  | Analyse de la demande, objectifs et enjeux par partie prenante | brouillon | 0 sur 4 | `docs/rncp/C1.1.2_request-analysis.md`, `docs/rncp/C1.1.2_interview-guide.md` | Réponses de l'entretien simulé du 4 déc. 2026 étiquetées « simulé » ; relances d'explicitation consignées | Relances d'explicitation [À RÉALISER] ; besoins du mainteneur non issus d'un entretien ; critère 3 partiel (D-29). Les propos de la cliente restent des simulations. |
| C1.2.1 |  | Cartographie opportunités et menaces | brouillon | 5 sur 7 | `docs/rncp/C1.2.1_swot.md` | Relevés de consommation du robot et du PC dans `docs/mesures/` ; licences lues sur pages datées | Impact environnemental [À MESURER] ; compatibilité des licences GPL [À VÉRIFIER]. |
| C1.2.2 | ★ | Démarche d'audit + diagnostic des infrastructures existantes | brouillon | 5 sur 8 | `docs/rncp/C1.2.2_audit-existant.md` | Mesure de l'IA locale et mesure d'autonomie, datées, avec résultats bruts dans `docs/mesures/` ; relevé du Pi 4 (bridage) | Contraintes techniques [À MESURER] et [À VÉRIFIER] ; contraintes financières [À DÉCIDER] et [À CONFIRMER] ; avis de faisabilité provisoire. |
| C1.2.3 |  | Cartographie des risques + référentiel d'évaluation et de suivi des incidents + indicateurs de contrôle | brouillon | 6 sur 10 | `docs/rncp/C1.2.3_risk-register.md` | Modèle d'issue « anomalie » et issues réelles A-24 à A-27 ; sondes de supervision en code reliées aux indicateurs | Cotations [À CONFIRMER] ; outil d'issue [À RÉALISER] ; seuils [À DÉCIDER] ou [À MESURER] ; peu de sondes codées. |
| C1.3.1 |  | Méthodologie de veille + sources et outils | brouillon | 4 sur 7 | `docs/rncp/C1.3.1_watch-plan.md` | Abonnements et flux réellement créés (captures datées) ; journal de veille mensuel daté | Sources W-05 et W-06 [À RÉALISER] ; abonnements [À CONFIRMER] ; impact environnemental chiffré [À MESURER]. |
| C1.3.2 | ★ | Étude comparative des solutions + ressources matérielles nécessaires | à faire | 0 sur 7 | [À PRODUIRE] | Protocole et script de banc d'essai versionnés (PR dans `picrawler-ai`), résultats bruts datés dans `docs/mesures/` (latence, mémoire GPU, CPU, qualité), puis comparatif | Dépend de la candidate : exécution des mesures sur le PC. Fournisseur de secours : voir D-14. |
| C1.4.1 | ★ | Diagramme de fonctionnalités ou cahier des charges fonctionnel + charge de travail | brouillon | 1 sur 5 | `docs/rncp/C1.4.1_functional-spec.md` | Validation datée du cahier des charges (simulée, étiquetée) ; estimations confirmées par fonction | Priorités [À CONFIRMER] ; charge en jours-homme [À CONFIRMER] et [À DÉCIDER] ; faisabilité de l'IA locale [À MESURER] ; expérience utilisateur à vérifier par la recette [À RÉALISER]. |
| C1.4.2 |  | Estimation des coûts + budget prévisionnel | brouillon | 0 sur 3 | `docs/rncp/C1.4.2_budget.md` | Factures jointes au dossier remis (le total seul est cité dans le dépôt public) ; relevé d'électricité dans `docs/mesures/` | Électricité [À MESURER] ; factures [PREUVE À JOINDRE] ; licences [À VÉRIFIER]. |
| C1.5 |  | Schémas de l'architecture logicielle | brouillon | 2 sur 6 | `docs/rncp/C1.5_architecture-diagrams.md` | Bilan énergétique chiffré (mesures) ; décision datée sur le protocole PC–Pi dans `docs/decisions.md` | Wi-Fi d'Ynov et mémoire graphique [À MESURER] ; protocole PC–Pi [À DÉCIDER] ; flux caméra à protéger (A-24) ; bilan carbone [À MESURER]. |
| C1.6 | ★ | Préconisation des axes de solutions + argumentaire | brouillon | 3 sur 8 | `docs/rncp/C1.6_solution-axes-pitch.md` | Compte rendu daté de la présentation à la cliente (simulée, étiquetée) ; mesures qui lèvent les réserves | Problématique [À CONFIRMER] ; réponses aux objections qui attendent une mesure ou un essai robot ; présentation [À RÉALISER]. |

### Bloc 2

| Code | ★ | Livrable attendu | Statut | Critères atteints | Livrable sur `main` | Preuve concrète à produire | Reste à faire |
|---|---|---|---|---|---|---|---|
| C2.1.1 |  | Protocole de déploiement continu + critères de qualité et de performance | à faire | 0 sur 5 | [À PRODUIRE] | Protocole et exécution réelle : un tag déclenche la séquence, journal de l'exécution dans GitHub Actions ; service système installé sur la Pi, action consignée | Aucun déploiement en place. Toute modification de CI demande l'accord de la candidate ; l'installation sur la Pi est faite par elle. |
| C2.1.2 |  | Protocole d'intégration continue | à faire | 0 sur 2 | [À PRODUIRE] | Exécutions de CI vertes (backend, frontend, robot sur `develop`) citées par lien ; CI à ajouter dans `picrawler-ai` | Description non rédigée ; `picrawler-ai` n'a aucune CI. |
| C2.2.1 | ★ | Architecture structurée + présentation d'un prototype + frameworks et paradigmes | à faire | 0 sur 5 | [À PRODUIRE] | PR de code fusionnées dans `develop` avec CI verte ; démonstration du prototype (captures et enregistrement) ; fiche d'essai sur le robot dans `docs/mesures/` | Code existant sur `develop` (backend, frontend, robot) sans document de preuve ; boucle de conversation et service IA non codés. Dépend de la candidate : essais sur le robot. |
| C2.2.2 | ★ | Jeu de tests unitaires couvrant une fonctionnalité | à faire | 0 sur 1 | [À PRODUIRE] | Sortie de `python -m pytest` avec couverture et de `npm test` jointe à la PR, CI verte ; tests de l'`AIPort` avec IA simulée | Tests existants sur `develop` ; couverture [À MESURER] ; seuil de couverture à ajouter au frontend. |
| C2.2.3 | ★ | Mesures de sécurité + actions d'accessibilité | brouillon | 0 sur 5 | `docs/rncp/C2.2.3_security-accessibility.md` | Dépôts configurés (protection de branches, détection de secrets), correctif d'A-24 en PR, rapport d'audit RGAA de la console avec captures | Plusieurs mesures à réaliser ; choix du référentiel [À CONFIRMER] ; audit RGAA [À RÉALISER] (critère manquant). |
| C2.2.4 |  | Historique des versions + dernière version fonctionnelle | à faire | 0 sur 3 | [À PRODUIRE] | Tags semver sur `main` et GitHub Releases par dépôt, `CHANGELOG.md` ; compte rendu daté d'un test de prise en main | Aucune version publiée. Tags et releases posés par la candidate (une session cloud ne peut pas les pousser). |
| C2.3.1 | ★ | Cahier de recettes | à faire | 0 sur 2 | [À PRODUIRE] | Cahier avec colonnes résultat obtenu, date et environnement (simulé ou réel) ; fiches d'essai robot | Dépend de la candidate : exécution des scénarios sur le robot. |
| C2.3.2 |  | Plan de correction des bogues | à faire | 0 sur 3 | [À PRODUIRE] | Une issue par échec de recette, liée à la PR de correction | Dépend des échecs constatés à la recette. |
| C2.4.1 |  | Manuels de déploiement, d'utilisation et de mise à jour | à faire | 0 sur 2 | [À PRODUIRE] | Fiche datée de la candidate qui suit le manuel de déploiement sur une Pi propre sans aide ; captures du manuel d'utilisation | Seuls des README techniques partiels existent. Essai sur la Pi fait par la candidate. |

### Bloc 3

| Code | ★ | Livrable attendu | Statut | Critères atteints | Livrable sur `main` | Preuve concrète à produire | Reste à faire |
|---|---|---|---|---|---|---|---|
| C3.1 | ★ | Méthodologie + planning détaillé + ressources | brouillon | 2 sur 8 | `docs/rncp/C3.1_project-planning.md` | Tableau GitHub Projects réel (capture datée) ; rétroplanning aux dates confirmées | Tableau [À PRODUIRE] ; D-26 proposée [À CONFIRMER] ; dates [À CONFIRMER] ; aménagements [À CONFIRMER] ; mesures et licences [À MESURER], [À VÉRIFIER]. |
| C3.2.1 | ★ | Outil de suivi | brouillon | 2 sur 10 | `docs/rncp/C3.2.1_project-tracking.md` | Tableau GitHub Projects alimenté, relevé daté des indicateurs (jours-homme consommés, coûts, délais) | Tableau [À PRODUIRE] ; jours-homme [À MESURER] ; électricité [À MESURER] ; seuils [À CONFIRMER] (D-27) ; parades [À VÉRIFIER]. |
| C3.2.2 |  | Cas d'arbitrage | à faire | 0 sur 3 | [À PRODUIRE] | Logigramme du cas réel : D-09 (30 nov. 2026) et D-28 (arbitrage MoSCoW) dans `docs/decisions.md` | Logigramme à produire. |
| C3.3.1 |  | Affectation des missions + style managérial + outils de communication | à faire | 0 sur 8 | [À PRODUIRE] | Organisation réelle de la candidate et analyse critique de sa posture ; outils réellement utilisés | Projet mené seule : aucune équipe à inventer. |
| C3.3.2 |  | Évaluation des besoins en compétences + plan de développement | à faire | 0 sur 5 | [À PRODUIRE] | Grille de compétences et plan de formation avec dates réelles | Dates des formations [À DÉCIDER]. |
| C3.4.1 |  | Comptes rendus + points de validation + indicateurs de satisfaction | à faire | 0 sur 4 | [À PRODUIRE] | Comptes rendus datés des échanges, étiquetés « simulé » pour la cliente fictive ; questionnaire de satisfaction | Les propos de la cliente fictive ne sont jamais des preuves d'entretien réel. |
| C3.4.2 | ★ | Démonstration devant le jury | à faire | 0 sur 4 | [À PRODUIRE] | Fiche de répétition chronométrée, plan B en mode dégradé joué et consigné, liste de contrôle matériel et réseau | Dépend de la candidate : prototype démontrable sur le robot, répétition complète. |

### Bloc 4

| Code | ★ | Livrable attendu | Statut | Critères atteints | Livrable sur `main` | Preuve concrète à produire | Reste à faire |
|---|---|---|---|---|---|---|---|
| C4.1.1 |  | Processus de mise à jour des dépendances | à faire | 0 sur 3 | [À PRODUIRE] | `dependabot.yml` (présent sur le frontend, la racine et, d'après l'historique des PR, le backend et le robot) ; PR de mise à jour fusionnées ; sortie des audits `pip-audit` et `npm audit` | Processus non rédigé ; configuration pip à ajouter après vérification de chaque dépôt. |
| C4.1.2 | ★ | Système de supervision | à faire | 0 sur 4 | [À PRODUIRE] | Sondes en code (PR et tests), captures de la console avec valeurs réelles, relevés sur le robot datés, seuils issus de mesures | Sondes partielles (pulsation, télémétrie). Seuil de batterie [À MESURER] ; bridage du Pi 4 [À VÉRIFIER]. Dépend de la candidate : relevés sur le robot. |
| C4.2.1 | ★ | Processus de collecte des anomalies + une fiche de consignation réelle | à faire | 0 sur 3 | [À PRODUIRE] | Modèle d'issue dans `.github/ISSUE_TEMPLATE/` (fusionné) et une issue réelle avec étapes de reproduction, analyse et préconisation | Modèle fusionné (backend, frontend, robot) ; issue réelle : `picrawler-robot` n° 16 (A-24), ouverte, fiche d'essai versionnée. Processus de collecte non rédigé ; les modèles des dépôts backend et frontend n'ont pas encore servi. Fiche d'incident A-27 dans le registre des risques (§4.5). |
| C4.2.2 |  | Traitement d'une anomalie | à faire | 0 sur 2 | [À PRODUIRE] | Chaîne complète sur un cas réel : issue, branche, PR, CI verte, entrée de journal des versions, tag | Cas retenu : A-24. Issue n° 16, branche `fix/a24-camera-firewall`, PR n° 17 fusionnée dans `develop` (CI verte). Restent l'entrée de journal des versions, le tag et la clôture de l'issue (par la candidate). |
| C4.3.1 |  | Recommandations d'amélioration | à faire | 0 sur 3 | [À PRODUIRE] | Recommandations chiffrées à partir d'indicateurs relevés | Dépend des indicateurs mesurés et des retours de la cliente. |
| C4.3.2 | ★ | Journal des versions | à faire | 0 sur 2 | [À PRODUIRE] | `CHANGELOG.md` par dépôt (format Keep a Changelog) et GitHub Releases, citant les correctifs | Aucun journal, aucune version. Tags et releases posés par la candidate. |
| C4.3.3 |  | Problème résolu avec le support | à faire | 0 sur 3 | [À PRODUIRE] | Échange réel avec le support (question, réponse, date) ou résolution consignée du réseau d'un nouveau site | Matière : `docs/wifi-scoping.md`. Question au support SunFounder non posée ; faite par la candidate. |

## Preuve concrète produite : anomalie A-24

Anomalie du 30 nov. 2026 : le flux caméra `vilib` (port 9000) répond sans authentification depuis le Wi-Fi. Traitée par l'option « accès limité au local, tunnel SSH » (décision du 7 déc. 2026).

| Élément | Preuve | Compétences | Statut |
|---|---|---|---|
| Fiche d'anomalie | `picrawler-robot`, issue n° 16, ouverte | C4.2.1 | Issue ouverte tant que la candidate ne la ferme pas. |
| Correctif | `picrawler-robot`, PR n° 17 « restrict camera stream port 9000 to loopback », fusionnée dans `develop`, CI verte (`firewall/peewee-camera.nft`, `firewall/README.md`) | C4.2.2, C2.2.3 | Correctif fusionné. Pas de version taguée, pas de journal des versions. |
| Fiche d'essai sur la Pi | `docs/mesures/2026-12-07_a24-camera-port.md` (30 lignes de journal, commandes, résultats bruts, sauvegarde et remède de chaque action) | C4.2.1, C2.2.3, C4.1.2 | Fait vérifié : avant la règle HTTP 200 depuis le Wi-Fi, après la règle délai dépassé, tunnel SSH en HTTP 200, règle active après redémarrage. |
| Indicateur I-17 (accès au flux sans jeton) | Mesuré le 7 déc. 2026 : requête sans jeton depuis le Wi-Fi, réponse HTTP 000 (délai dépassé) après la règle, contre HTTP 200 avant. Fiche d'essai, lignes 7, 13 et 22 | C1.2.3, C4.1.2 | Contrôle passé à la date de l'essai. La sonde automatique reste [À RÉALISER]. |
| Risque R-18 | Mesure « Existe » : règle de pare-feu persistante (`firewall/peewee-camera.nft`) | C1.2.3 | Le registre de `C1.2.3_risk-register.md` n'est pas encore mis à jour : à faire dans une PR du livrable. |

Réserves :
- Le flux écoute toujours sur `0.0.0.0` : `vilib` 0.3.20 ne permet pas de changer l'adresse (fiche d'essai, ligne 4). Le pare-feu est la seule protection ; une mise à jour de `vilib` ou un changement de configuration du pare-feu peut la lever.
- Le test depuis un second appareil (téléphone, même sous-réseau) repose sur la déclaration de la candidate (« rien ne se passe »), sans capture, et le flux n'a pas été relevé à l'instant exact du chargement. Le test du PC en navigation privée est aussi déclaratif.
- Le critère de supervision de C4.1.2 n'est pas atteint : il manque la sonde qui contrôle l'accès à chaque version.

## Autres pièces sur `main`

- `docs/decisions.md` : registre des décisions et des valeurs de référence (D-09 à D-29), cité par les livrables.
- `docs/wifi-scoping.md` : cadrage Wi-Fi, matière pour C1.2.3 et C4.3.3.

## Points ouverts par la candidate

- Mesure de l'IA locale (latence, mémoire GPU, CPU, qualité) et mesure d'autonomie : bloquent C1.2.2 et C1.3.2.
- Entretien simulé sur le compagnon, relances d'explicitation : bloquent le passage de C1.1.1 et C1.1.2 à `prêt jury`.
- Essais sur le robot : bloquent C2.2.1, C2.3.1, C3.4.2 et C4.1.2.
- Réglages de dépôt (protection de branches, détection de secrets, tableau GitHub Projects) et tags : réservés à la candidate ; ils conditionnent C2.2.3, C2.2.4, C3.1, C3.2.1 et C4.3.2.
- Dates du planning, factures à joindre au dossier, confirmation des tailles par fonction, éclairage de la vision locale : voir C3.1, C1.4.2, C1.4.1.
