# Décisions et valeurs de référence

Dernière mise à jour : 8 décembre 2026. Ce fichier est la source des décisions datées et des valeurs chiffrées du projet. Les autres documents citent ces valeurs sans les redéfinir. En cas de différence, ce fichier l'emporte.

Marqueurs : `[À MESURER]`, `[À VÉRIFIER]`, `[À DÉCIDER]` signalent une valeur non établie. Aucune valeur n'est inventée.

## 1. Décisions

### 1.1 Décisions du 30 novembre 2026 (réorientation)

| Id | Date | Décision | Motif | État |
|---|---|---|---|---|
| D-09 | 30 nov. 2026 | Nouveau scénario : compagnon du quotidien à domicile avec IA. Une application permet de le surveiller, de le réparer et de le gérer. L'IA est une fonctionnalité, pas le projet entier. Remplace D-01. | Orientation validée par la candidate le 30 nov. (11 h 41) pour un produit plus réaliste à démontrer qu'une téléprésence entre deux villes. | En vigueur |
| D-10 | 30 nov. 2026 | IA hybride : locale par défaut, API en ligne à coût plafonné et justifié en secours. Les mouvements appris en simulation sont exclus. | Données gardées au domicile et coût nul par défaut ; l'API ne sert que si le PC est indisponible. L'apprentissage en simulation dépasse le périmètre. | En vigueur |
| D-11 | 30 nov. 2026 | Robot et poste de calcul au même endroit ; démonstration à Ynov avec les deux sur place ; accès à distance secondaire. Remplace D-08. | La téléprésence à distance est abandonnée avec D-09 ; le calcul de l'IA se fait sur le PC, près du robot. | En vigueur |
| D-12 | 30 nov. 2026 | La cliente (fictive) reste commanditaire et future utilisatrice ; l'entretien est à mettre à jour avec le nouveau scénario. | Continuité du travail déjà fait avec la cliente ; le scénario a changé, pas l'acteur. | En vigueur |

### 1.2 Décisions du 2 décembre 2026

Les numéros D-13 à D-19 sont attribués dans ce fichier ; le journal de bord les consigne sans numéro `[À VÉRIFIER]`.

| Id | Date | Décision | Motif | État |
|---|---|---|---|---|
| D-13 | 2 déc. 2026 | Jumeau 3D conservé avec trois rôles (voir section 2.1). | Garder l'atout visuel du modèle 3D sans jamais afficher de valeur simulée. | En vigueur |
| D-14 | 2 déc. 2026 | API de secours : Scaleway retenu, fournisseur unique, désactivée par défaut, avec plafond appliqué par le logiciel (voir section 2.2). | Aucun des trois fournisseurs lus ne propose d'arrêt automatique de la facturation : la limite doit être imposée par PeeWee, avec une alerte de facturation chez le fournisseur en contrôle croisé. | En vigueur |
| D-15 | 2 déc. 2026 | L'IA ne déclenche que des émotions (postures sur place). Les déplacements viennent de l'application seulement. | Sécurité : l'IA ne pilote jamais les servos ; le code choisit la posture dans une liste blanche. | En vigueur |
| D-16 | 2 déc. 2026 | Écoute par mot d'éveil traité en local, avec un bouton de secours ; aucune conservation audio ou vidéo ; silence de 22 h à 7 h. | Minimisation des données (RGPD) : des proches et des visiteurs sont entendus sans être utilisateurs. | En vigueur |
| D-17 | 2 déc. 2026 | Tout reste en local ; aucun hébergement externe ; seule sortie : l'API de secours. | Données au domicile ; réduction du coût et de la surface d'attaque. | En vigueur |
| D-18 | 2 déc. 2026 | Licence SunFounder du STEP et du `.glb` : vérifiée par la candidate ; aucun nouveau commit du STEP en attendant. | Le dépôt `picrawler-frontend` est public et la licence n'a pas été vérifiée `[À VÉRIFIER]`. | En vigueur |
| D-19 | 2 déc. 2026 | Seuils d'alerte : valeurs provisoires du journal conservées, seuil batterie à fixer par mesure (voir section 2.6). | L'extinction du 30 nov. contredit le seuil provisoire de 7,2 V. | En vigueur, valeurs provisoires |

### 1.3 Décisions antérieures maintenues

| Id | Date | Décision | Motif | État |
|---|---|---|---|---|
| D-02 | 5 nov. 2026 | La cliente est la commanditaire. | — | — |
| D-04 | 5 nov. 2026 | La cliente n'est pas nommée à l'oral ni dans les supports. | — | — |
| D-07 | 5 nov. 2026 | Gratuit par défaut ; API payante seulement à coût plafonné et justifié (assouplie le 30 nov.). | — | — |
| D-B2-01 à D-B2-05 | nov. 2026 | Backend Python + FastAPI ; frontend React ; CI GitHub Actions ; RGAA 4.1.2 (7 nov.) ; dépôts `picrawler-backend` et `picrawler-frontend` publics (7 nov.). | — | — |
| D-20 | 17 nov. 2026 | Barème de criticité des risques : probabilité × impact, chacun de 1 à 4 (valeurs en section 2.8). Conservé le 30 nov. pour le nouveau scénario. | Décidé avec le questionnaire de validation du 17 nov., avec la relecture des risques à chaque fin de lot ; motif exact non consigné au journal `[À VÉRIFIER]`. | En vigueur |
| — | 30 nov. 2026 | Commandes clavier principales Z, Q, S, D. | — | — |

### 1.4 Décisions du 4 décembre 2026

Tant qu'une ligne est « Proposée », les livrables qui la citent la signalent `[À CONFIRMER]`. D-25 reste à confirmer par la candidate.

| Id | Date | Décision | Motif | État |
|---|---|---|---|---|
| D-21 | 4 déc. 2026 | Dépense matérielle réelle confirmée : 241,38 € TTC (section 2.9). Le micro USB de réemploi et le PC de la candidate sont du matériel existant, non valorisé. Les factures sont à joindre. | Base du coût réellement dépensé du budget prévisionnel. | En vigueur |
| D-22 | 4 déc. 2026 | Budget prévisionnel chiffré en deux variantes (Must seuls ; Must et Should). Le coût réellement dépensé et le coût valorisé (jours-homme × taux) sont distingués. Les coûts récurrents et les aléas sont présentés à part. Enveloppe retenue le 4 déc. 2026 : variante B (Must et Should), aléas de 20 %, avec engagement ferme sur les Must et Should conditionnels à l'avancement des Must. Les montants sont fixés par D-28. Le taux d'aléas de 20 % est une hypothèse, justifiée par le risque de surcharge (R-26) et par l'IA locale non mesurée. | Permettre à la candidate de choisir l'enveloppe avec les écarts visibles. | En vigueur ; montants remplacés par D-28 |
| D-23 | 4 déc. 2026 | L'entretien simulé du 18 nov. 2026 (téléprésence) est archivé. Ses réponses servent d'hypothèses de départ, reconfirmées ou retirées après l'entretien simulé sur le compagnon. Les données techniques du logement restent valables. | Le scénario a changé (D-09, D-11) : les réponses de l'ancien entretien ne peuvent pas être présentées comme des besoins établis pour le compagnon. | Proposée [À CONFIRMER] |
| D-24 | 4 déc. 2026 | Référentiels de sécurité : OWASP Top 10:2025 pour l'application ; OWASP Top 10 pour les applications à modèle de langage, édition 2026. | Éditions les plus récentes publiées sur les sites de l'OWASP, consultées le 4 déc. 2026. Le statut final de l'édition 2026 n'est pas indiqué sur sa page `[À VÉRIFIER]`. | En vigueur |
| D-25 | 4 déc. 2026 | Protection des données : les principes du RGPD sont appliqués dès la conception, même si l'exclusion des usages domestiques (article 2, paragraphe 2, point c) pouvait s'appliquer. | Des proches et des visiteurs sont entendus et filmés sans être utilisateurs ; PeeWee est conçu comme un produit livré à un client. Applicabilité exacte `[À VÉRIFIER]`. | Proposée |
| D-26 | 4 déc. 2026 | Méthode de gestion de projet : Kanban avec jalons mensuels et limite de deux cartes en cours. Outils : tableau GitHub Projects, rétroplanning, `docs/rncp/suivi.md`. | Projet mené seule, périmètre qui a déjà changé (D-09) et mesures encore à faire : Scrum suppose une équipe et des itérations fixes, le cycle en V un périmètre figé. | Proposée |
| D-27 | 4 déc. 2026 | Indicateurs de pilotage et seuils d'alerte (section 2.10). | Rendre les écarts de délai, de charge, de coût et de risque mesurables, avec un seuil qui déclenche un arbitrage. Les seuils de charge reprennent les niveaux d'aléas du budget `[À DÉCIDER]`. | Proposée |
| D-28 | 4 déc. 2026 | Arbitrage de priorité (MoSCoW) après le questionnaire d'entretien simulé du 4 déc. 2026 : la vue caméra dans l'application (F-01, désactivée par défaut, voyant, accord explicite) et le jumeau 3D en temps réel (F-09) passent en Should ; la vision locale (F-21, détection de visage déclenchant la posture « curieux », sans flux ni conservation d'images) et l'aide au montage et à la réparation (F-22) sont en Must ; la mainteneuse est une partie prenante dont les besoins justifient les Must de supervision, d'arrêt et de mode dégradé. Effet chiffré, qui remplace les montants de D-22 : charge de 96 j-h (Must seuls) et 120 j-h (Must et Should) ; engagement ferme sur les Must de 34 801,38 € ; enveloppe de 43 441,38 € TTC valorisé (aléas de 20 %). | Aligner le périmètre sur les réponses de la cliente fictive et sur les besoins de la maintenance. Tailles par fonction : estimations `[À CONFIRMER]`. | En vigueur (4 déc. 2026) |

### 1.5 Décision du 4 décembre 2026 (entretien simulé sur le compagnon)

| Id | Date | Décision | Motif | État |
|---|---|---|---|---|
| D-29 | 4 déc. 2026 | Définition de « bouger » : un déplacement est une commande `walk` ou `turn` ; une posture sur place n'en est pas un ; un déplacement n'a lieu que sur commande explicite d'un utilisateur authentifié. Cibles de réactivité et d'immobilité en section 2.11. | La cliente fictive exige que le robot ne bouge que sur sa demande et qu'il soit réactif (questionnaire du 4 déc. 2026, Q8 et commentaire libre) : sans définition ni cible, ces exigences ne se vérifient pas. | En vigueur (validée le 7 déc. 2026) ; les cibles de latence sont des objectifs à mesurer `[À MESURER]`, non des performances constatées |

### 1.6 Décision du 8 décembre 2026 (règles de l'API)

Tant que la ligne est « Proposée », les documents qui la citent la signalent `[À CONFIRMER]`. Le contrat OpenAPI 3.1 est rédigé d'abord (revue du 10 déc. 2026) ; aucune route du code ne change avant lui.

| Id | Date | Décision | Motif | État |
|---|---|---|---|---|
| D-30 | 8 déc. 2026 | L'API de PeeWee suit les règles du cours Web services : niveau 2 du modèle de Richardson, préfixe `/v1`, chemins en noms au pluriel et en anglais, erreurs en `application/problem+json` (RFC 9457). Routes cibles : `GET /v1/telemetry`, `PUT /v1/posture`, `POST /v1/movements`, `PUT /v1/emergency-stop`, `PUT /v1/heartbeat`. Les limites de `SafeRobot` (vitesse 20 à 70, 0,25 s, une commande à la fois, arrêt d'urgence immédiat, assis à la perte de liaison) et le chien de garde ne changent pas. L'historique des mouvements sert aussi de journal d'audit : une seule écriture, dans un fichier journal, sans secret. Ordre du travail : contrat OpenAPI, puis code du backend, puis client du frontend, puis documents. | Rendre l'API prévisible pour ses clients (application, essais) et évaluable par la revue du contrat du 10 déc. 2026 ; éviter un second mécanisme d'écriture pour l'audit. Les corps exacts, les codes non tranchés et le contenu de l'historique sont `[À DÉCIDER]` dans le contrat (`picrawler-backend`, `docs/web-services/openapi.yaml`). | Proposée |

## 2. Valeurs de référence

Chaque valeur est définie ici une seule fois.

### 2.1 Jumeau 3D

Trois rôles :
1. État réel : posture et angles reçus du robot ; « — » si la valeur est absente ; modèle grisé si le robot est injoignable.
2. Aide à la réparation : servo ou patte en défaut surlignée, ports du Robot HAT par patte.
3. Aperçu d'un mouvement de la liste blanche avant envoi, étiqueté « Aperçu ».

Aucune valeur simulée n'est affichée. Les doubles (robot, IA) restent dans les tests.

### 2.2 API de secours

- Fournisseur : Scaleway (retenu le 2 déc. 2026), seul fournisseur.
- État par défaut : désactivée.
- Plafond : 5 € par mois, plafond appliqué par le logiciel.
- Blocage : à 4 € par PeeWee.
- Alerte de facturation configurée chez le fournisseur.
- Aucun compte ni clé n'existe. La candidate lit le contrat de traitement des données avant toute création de compte.

### 2.3 Rôle de l'IA et émotions

- L'IA renvoie {texte, émotion} et ne commande jamais un déplacement.
- Liste fermée proposée de 6 émotions : neutre, content, triste, surpris, curieux, endormi `[À DÉCIDER]` jusqu'à la vérification des actions réelles de `picrawler`. Le code actuel ne contient que `stand`, `sit`, `walk` et `turn`.

### 2.4 Écoute et données

- Mot d'éveil traité en local ; bouton en secours.
- Aucune conservation audio ou vidéo.
- Silence de 22 h à 7 h.

### 2.5 Licence et hébergement

- Licence SunFounder (STEP, `.glb`) : vérifiée par la candidate ; aucun nouveau commit du STEP.
- Tout en local ; seule sortie : l'API de secours.

### 2.6 Seuils d'alerte

- Batterie : 7,2 V, provisoire (journal de bord, 16 nov. 2026). Le robot s'est éteint le 30 nov. 2026 après des relevés de 7,40 V puis 7,48 V (mesure indicative) : une alerte à 7,2 V n'aurait rien prévenu. Seuil `[À MESURER]` par une mesure d'autonomie.
- Température : 65 °C, provisoire (journal de bord, 16 nov. 2026).
- Seuil de bridage thermique du Raspberry Pi 4 : `[À VÉRIFIER]` dans la documentation officielle.

### 2.7 Cadre du projet

- Projet mené seule par la candidate ; aucune équipe.
- Client fictif.
- Taux journalier : 300 € (17 nov. 2026).
- Journée de travail : 7 h par jour-homme.
- Rythme de travail : 3 à 4 jours par semaine (questionnaire du 17 nov. 2026).

### 2.8 Barème de criticité des risques

- Probabilité : 1 à 4. Impact : 1 à 4. Criticité = probabilité × impact.
- Niveaux : 1 à 3, 4 à 8, 9 à 16.

### 2.9 Dépense matérielle et coûts récurrents

Dépense matérielle réelle (D-21), TTC, factures `[PREUVE À JOINDRE : factures]` :

| Poste | Montant |
|---|---|
| Kit robot SunFounder PiCrawler | 129,99 € |
| Raspberry Pi 4 | 79,99 € |
| Kit de tournevis | 7,50 € |
| Carte microSD 64 Go | 23,90 € |
| **Total** | **241,38 €** |

- Matériel existant, non valorisé : micro USB de réemploi, PC de la candidate.
- Coûts récurrents : API de secours : plafond de 5 € par mois appliqué par le logiciel, blocage à 4 € (section 2.2), sans garantie du fournisseur ; électricité du PC `[À MESURER]`.
- Enveloppe du client (D-22, montants de D-28) : 43 441,38 € TTC valorisé (variante B, aléas de 20 %) ; engagement ferme sur les Must : 34 801,38 €.

### 2.10 Pilotage du projet

Valeurs proposées (D-26, D-27), à confirmer.

- Méthode : Kanban, limite de 2 cartes en cours, revue hebdomadaire, revue à chaque jalon.
- Écart de jalon : orange au-delà de 1 semaine, rouge au-delà de 2 semaines.
- Écart de charge d'un lot : orange au-delà de 10 %, rouge au-delà de 20 %.
- Jours travaillés par semaine : orange sous 3 jours, rouge sous 3 jours deux semaines de suite.
- Coût de l'API de secours : orange au blocage de 4 €, rouge au plafond de 5 € (section 2.2).
- Deux indicateurs orange sur le même lot comptent comme un rouge.

### 2.11 Cibles de réactivité et d'immobilité

Objectifs de la décision D-29 (validée le 7 déc. 2026), à mesurer. Aucune valeur n'est mesurée `[À MESURER]` et aucune ne repose sur une source externe : ce sont des objectifs, non des performances constatées.

- Latence de bout en bout (fin de la phrase prononcée, début de la réponse vocale), chemin local : 3 secondes au plus en médiane, 6 secondes au plus au pire cas, sur un jeu de phrases fixes.
- Accusé de réception après le mot d'éveil (voyant ou posture) : 1 seconde au plus.
- Immobilité pendant une posture sur place : déplacement du centre du robot de 2 cm au plus, relevé au sol.
