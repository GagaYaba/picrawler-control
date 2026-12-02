# Suivi des compétences RNCP 39583

Version du 2 décembre 2026. Les critères sont ceux des grilles officielles d'évaluation des blocs 1 à 4, qui font foi. Chaque puce d'une grille compte pour un critère : 146 critères pour 34 compétences, dont 15 éliminatoires (★).

## Lecture du tableau

- **Statut** : `à faire` (aucun livrable), `en cours` (livrable commencé, non fusionné), `brouillon` (livrable fusionné avec des marqueurs [À …] ou des critères partiels), `prêt jury`.
- **Critères atteints** : critères du livrable déclarés « couverts » dans son auto-contrôle grille, sur le total de la grille. Un critère dont un marqueur [À …] reste ouvert compte comme « partiel », pas comme atteint.
- **Preuve** : chemin du fichier présent sur `main`, sinon [À PRODUIRE].
- **Règle de passage à `prêt jury`** : aucun marqueur [À …] non assumé (`grep -rn "\[À " docs/rncp`), aucune preuve dépendant d'un test sur le robot, de l'entretien simulé ou d'une mesure non faite, et, pour une compétence ★, relecture du livrable contre la grille par un relecteur qui ne l'a pas rédigé.
- Aucune compétence n'est `prêt jury` à ce jour.

## Synthèse

| Indicateur | Valeur |
|---|---|
| Compétences avec un livrable fusionné (brouillon) | 4 sur 34 : C1.2.1, C1.2.2, C1.2.3, C1.3.1 |
| Compétences en cours | 1 sur 34 : C1.1.2 |
| Compétences à faire | 29 sur 34 |
| Compétences prêt jury | 0 sur 34 |
| Critères atteints | 20 sur 146 |
| Éliminatoires avec un livrable | 1 sur 15 (C1.2.2, brouillon, 5 critères sur 8) |

## Suivi par compétence

### Bloc 1

| Code | ★ | Livrable attendu | Statut | Critères atteints | Preuve | Remarque |
|---|---|---|---|---|---|---|
| C1.1.1 | ★ | Cartographie des parties prenantes | à faire | 0 sur 2 | [À PRODUIRE] | Aucune preuve : l'ancien document est perdu. |
| C1.1.2 |  | Analyse de la demande, objectifs et enjeux par partie prenante | en cours | 0 sur 4 | [À PRODUIRE] | Guide d'entretien en PR 11, non fusionnée. Dépend de la candidate : entretien simulé sur le compagnon à mener. Le compte rendu du 18 nov. concerne l'ancien scénario. |
| C1.2.1 |  | Cartographie opportunités et menaces | brouillon | 5 sur 7 | `docs/rncp/C1.2.1_swot.md` | Critères partiels : impact environnemental (consommations [À MESURER]) et interactions avec d'autres projets (licences GPL [À VÉRIFIER]). Dépend de la candidate : relevés de consommation. |
| C1.2.2 | ★ | Démarche d'audit + diagnostic des infrastructures existantes | brouillon | 5 sur 8 | `docs/rncp/C1.2.2_audit-existant.md` | Partiels : contraintes techniques (autonomie [À MESURER], bridage du Pi 4 [À VÉRIFIER]), contraintes financières (enveloppe [À DÉCIDER], TTC [À CONFIRMER]) et avis de faisabilité, qui attend la mesure de l'IA locale et de l'autonomie. Dépend de la candidate : ces deux mesures. |
| C1.2.3 |  | Cartographie des risques + référentiel d'évaluation et de suivi des incidents + indicateurs de contrôle | brouillon | 6 sur 10 | `docs/rncp/C1.2.3_risk-register.md` | Critères partiels : priorisation (cotations [À CONFIRMER]), référentiel de suivi des incidents (outil d'issue [À RÉALISER]), indicateurs (seuils [À DÉCIDER] ou [À MESURER]) et indicateurs reliés aux sondes (peu de sondes codées). |
| C1.3.1 |  | Méthodologie de veille + sources et outils | brouillon | 4 sur 7 | `docs/rncp/C1.3.1_watch-plan.md` | Critères partiels : synthèse des sources (W-05 et W-06 [À RÉALISER]), outils de veille (abonnements [À CONFIRMER]) et impact environnemental (chiffres [À MESURER]). |
| C1.3.2 | ★ | Étude comparative des solutions + ressources matérielles nécessaires | à faire | 0 sur 7 | [À PRODUIRE] | Dépend de la candidate : mesures réelles de l'IA locale (latence, mémoire GPU, CPU, qualité). Fournisseur de secours retenu : voir docs/decisions.md (D-14). |
| C1.4.1 | ★ | Diagramme de fonctionnalités ou cahier des charges fonctionnel + charge de travail | à faire | 0 sur 5 | [À PRODUIRE] | Aucune preuve. |
| C1.4.2 |  | Estimation des coûts + budget prévisionnel | à faire | 0 sur 3 | [À PRODUIRE] | Aucune preuve. Dépense matérielle : TTC [À CONFIRMER]. |
| C1.5 |  | Schémas de l'architecture logicielle | à faire | 0 sur 8 | [À PRODUIRE] | Aucune preuve. Estimation énergétique [À MESURER]. |
| C1.6 | ★ | Préconisation des axes de solutions + argumentaire | à faire | 0 sur 5 | [À PRODUIRE] | Aucune preuve. Dépend des comparatifs et mesures de C1.3.2. |

### Bloc 2

| Code | ★ | Livrable attendu | Statut | Critères atteints | Preuve | Remarque |
|---|---|---|---|---|---|---|
| C2.1.1 |  | Protocole de déploiement continu + critères de qualité et de performance | à faire | 0 sur 5 | [À PRODUIRE] | Aucun déploiement en place. |
| C2.1.2 |  | Protocole d'intégration continue | à faire | 0 sur 2 | [À PRODUIRE] | CI existantes sur le backend et le frontend ; description non rédigée. |
| C2.2.1 | ★ | Architecture structurée + présentation d'un prototype + frameworks et paradigmes | à faire | 0 sur 5 | [À PRODUIRE] | Code existant dans picrawler-backend et picrawler-frontend, mais aucun document de preuve. Dépend de la candidate : prototype validé sur le robot. |
| C2.2.2 | ★ | Jeu de tests unitaires couvrant une fonctionnalité | à faire | 0 sur 1 | [À PRODUIRE] | Tests existants dans picrawler-backend et picrawler-frontend ; document de preuve et couverture [À MESURER]. |
| C2.2.3 | ★ | Mesures de sécurité + actions d'accessibilité | à faire | 0 sur 3 | [À PRODUIRE] | Version du Top 10 OWASP [À VÉRIFIER]. Audit RGAA de la console à faire. |
| C2.2.4 |  | Historique des versions + dernière version fonctionnelle | à faire | 0 sur 3 | [À PRODUIRE] | Aucune version publiée ; tags à poser par la candidate. Test de prise en main par la cliente à faire. |
| C2.3.1 | ★ | Cahier de recettes | à faire | 0 sur 2 | [À PRODUIRE] | Dépend de la candidate : exécution des scénarios sur le robot. |
| C2.3.2 |  | Plan de correction des bogues | à faire | 0 sur 3 | [À PRODUIRE] | Dépend des échecs constatés à la recette. |
| C2.4.1 |  | Manuels de déploiement, d'utilisation et de mise à jour | à faire | 0 sur 2 | [À PRODUIRE] | Seuls des README techniques partiels existent dans les dépôts. |

### Bloc 3

| Code | ★ | Livrable attendu | Statut | Critères atteints | Preuve | Remarque |
|---|---|---|---|---|---|---|
| C3.1 | ★ | Méthodologie + planning détaillé + ressources | à faire | 0 sur 7 | [À PRODUIRE] | Aucune preuve. La phase de mesure doit apparaître explicitement. |
| C3.2.1 | ★ | Outil de suivi | à faire | 0 sur 3 | [À PRODUIRE] | Le présent fichier alimentera le tableau de bord ; indicateurs de coûts et délais à définir. |
| C3.2.2 |  | Cas d'arbitrage | à faire | 0 sur 3 | [À PRODUIRE] | Cas retenu : changement de scénario du 30 nov. 2026, décision D-09 dans docs/decisions.md. Logigramme à produire. |
| C3.3.1 |  | Affectation des missions + style managérial + outils de communication | à faire | 0 sur 8 | [À PRODUIRE] | Projet mené seule : aucune équipe à inventer. |
| C3.3.2 |  | Évaluation des besoins en compétences + plan de développement | à faire | 0 sur 5 | [À PRODUIRE] | Aucune preuve. |
| C3.4.1 |  | Comptes rendus + points de validation + indicateurs de satisfaction | à faire | 0 sur 4 | [À PRODUIRE] | Les propos de la cliente fictive sont des simulations, jamais des preuves d'entretien réel. |
| C3.4.2 | ★ | Démonstration devant le jury | à faire | 0 sur 4 | [À PRODUIRE] | Dépend de la candidate : prototype démontrable sur le robot, plan B en mode dégradé testé. |

### Bloc 4

| Code | ★ | Livrable attendu | Statut | Critères atteints | Preuve | Remarque |
|---|---|---|---|---|---|---|
| C4.1.1 |  | Processus de mise à jour des dépendances | à faire | 0 sur 3 | [À PRODUIRE] | Dependabot actif sur le frontend et la racine ; processus non rédigé. |
| C4.1.2 | ★ | Système de supervision | à faire | 0 sur 4 | [À PRODUIRE] | Sondes partielles dans le code (pulsation, télémétrie). Seuils [À MESURER]. Dépend de la candidate : relevés sur le robot. |
| C4.2.1 | ★ | Processus de collecte des anomalies + une fiche de consignation réelle | à faire | 0 sur 3 | [À PRODUIRE] | Anomalies A-24 à A-27 relevées le 30 nov. 2026 ; fiche réelle à rédiger au format de la grille. Modèle d'issue [À RÉALISER]. |
| C4.2.2 |  | Traitement d'une anomalie | à faire | 0 sur 2 | [À PRODUIRE] | Un correctif réel passé par la chaîne CI/CD est à choisir. |
| C4.3.1 |  | Recommandations d'amélioration | à faire | 0 sur 3 | [À PRODUIRE] | Dépend des indicateurs mesurés et des retours de la cliente. |
| C4.3.2 | ★ | Journal des versions | à faire | 0 sur 2 | [À PRODUIRE] | Aucun CHANGELOG ni version publiée. |
| C4.3.3 |  | Problème résolu avec le support | à faire | 0 sur 3 | [À PRODUIRE] | Matière disponible : docs/wifi-scoping.md (réseau d'un nouveau site). Question au support SunFounder non posée. |

## Autres pièces sur `main`

- `docs/decisions.md` : registre des décisions, cité par les livrables.
- `docs/wifi-scoping.md` : cadrage Wi-Fi, matière pour C1.2.3 et C4.3.3.

## Points ouverts par la candidate

- Mesure de l'IA locale (latence, mémoire GPU, CPU, qualité) et mesure d'autonomie : bloquent C1.2.2 et C1.3.2.
- Entretien simulé sur le compagnon : bloque C1.1.2.
- Tests sur le robot : bloquent C2.2.1, C2.3.1, C3.4.2 et C4.1.2.
