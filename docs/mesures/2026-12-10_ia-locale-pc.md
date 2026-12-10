# Mesures de l'IA locale sur le PC (fiche à remplir)

Statut : fiche vide `[À RÉALISER]`. Aucune valeur n'est mesurée à ce jour. Les cases vides restent vides tant que la mesure n'est pas faite.

## Objectif

Choisir la taille du modèle de reconnaissance vocale, le modèle de langage quantifié et la voix de synthèse, d'après des mesures sur le PC du projet (carte graphique de 4 Go). Les trois composants doivent tenir ensemble en mémoire, et le délai de la première phrase doit être comparé aux cibles de la section 2.11 de `docs/decisions.md` (objectifs à mesurer, pas des performances constatées). Aucun mouvement du robot.

## Matériel et conditions

| Élément | Valeur |
|---|---|
| Date de la mesure | `[À RÉALISER]` |
| Processeur | `[À RÉALISER]` |
| Mémoire vive | `[À RÉALISER]` |
| Carte graphique, mémoire, pilote | `[À RÉALISER]` |
| Système et version de Python | `[À RÉALISER]` |
| Alimentation (secteur) et mode d'alimentation | `[À RÉALISER]` |
| Applications fermées (navigateur, jeux, autres) | `[À RÉALISER]` |
| Fichier `system.csv` (commande `system`) | `[À RÉALISER]` |

## Jeu fixe

Le même jeu sert à tous les candidats. Les enregistrements et les transcriptions ne sont pas versionnés.

| Jeu | Contenu | Taille |
|---|---|---|
| Phrases enregistrées | phrases françaises dites par la candidate, WAV mono 16 bits, avec transcription de référence (`phrases.csv`) | `[À DÉCIDER]` |
| Demandes écrites | demandes pour le modèle, dont certaines hors sujet (`prompts.txt`) | `[À DÉCIDER]` |
| Phrases à synthétiser | phrases courtes et longues (`sentences.txt`) | `[À DÉCIDER]` |

## Candidats

Licence, taille et source sont lues sur la page du modèle à la date indiquée.

| Composant | Candidat | Taille ou quantification | Licence | Source et date de lecture |
|---|---|---|---|---|
| Reconnaissance vocale | `[À DÉCIDER]` | `[À DÉCIDER]` | `[À VÉRIFIER]` | `[À RÉALISER]` |
| Modèle de langage | `[À DÉCIDER]` | `[À DÉCIDER]` | `[À VÉRIFIER]` | `[À RÉALISER]` |
| Voix de synthèse | `[À DÉCIDER]` | `[À DÉCIDER]` | `[À VÉRIFIER]` | `[À RÉALISER]` |

## Méthode

- Script : `tools/bench/bench.py` du dépôt `picrawler-ai` (commandes `system`, `stt`, `llm`, `tts`, `e2e`). Le protocole est dans son en-tête.
- Pour chaque couple (candidat, élément du jeu) : un premier passage à froid, noté à part, puis cinq passages à chaud. Résultats : médiane et pire cas.
- Mémoire du processus, mémoire de la carte graphique et température de la carte graphique : relevées chaque seconde par le script (fichiers `*_memory.csv`).
- Le délai de bout en bout va de la fin de la phrase enregistrée à la première phrase de réponse prête en audio. Le début de la lecture sur le haut-parleur n'est pas inclus.
- Les résultats bruts ne sont pas modifiés. Dossier : `docs/mesures/2026-12-10_ia-locale-pc/` `[À RÉALISER]`.

## Résultats

### Mémoire

| Configuration | Mémoire vive, pic | Mémoire de la carte graphique, pic | Tient dans 4 Go |
|---|---|---|---|
| Reconnaissance seule | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` |
| Modèle de langage seul | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` |
| Voix seule | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` |
| Les trois chargés ensemble | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` |
| Répartition processeur et carte graphique (couches déchargées) | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` |

### Reconnaissance vocale

| Candidat | Passage à froid | Médiane (chaud) | Pire cas (chaud) | Taux d'erreur de mots |
|---|---|---|---|---|
| `[À DÉCIDER]` | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` |

### Modèle de langage

| Candidat, couches sur la carte graphique, grammaire | Premier morceau (médiane) | Première phrase (médiane) | Première phrase (pire cas) | Morceaux par seconde | Lignes d'émotion valides |
|---|---|---|---|---|---|
| `[À DÉCIDER]` sans grammaire | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` |
| `[À DÉCIDER]` avec grammaire | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` |

### Voix de synthèse

| Voix | Délai par phrase (médiane) | Délai par phrase (pire cas) | Durée de calcul sur durée du son |
|---|---|---|---|
| `[À DÉCIDER]` | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` |

### Bout en bout (chemin local)

| Configuration | Première phrase prête, médiane | Première phrase prête, pire cas | Comparaison aux cibles de la section 2.11 de `docs/decisions.md` |
|---|---|---|---|
| `[À DÉCIDER]` | `[À MESURER]` | `[À MESURER]` | `[À MESURER]` |

### Stabilité

| Essai | Résultat |
|---|---|
| 20 enchaînements, température de la carte graphique | `[À MESURER]` |
| Baisse de débit ou arrêt constaté | `[À MESURER]` |

### Qualité ressentie (sans chiffre)

| Élément | Observation de la candidate |
|---|---|
| Naturel du français des réponses | `[À RÉALISER]` |
| Voix de synthèse | `[À RÉALISER]` |

## Journal des commandes

| # | Heure | Commande exacte | Résultat brut | Conclusion |
|---|---|---|---|---|
| 1 | `[À RÉALISER]` | `[À RÉALISER]` | `[À RÉALISER]` | `[À RÉALISER]` |

## Conclusion

Critères de choix du modèle : `[À DÉCIDER]`.
Choix retenu et motif : `[À RÉALISER]` après les mesures.
Limites de la mesure : `[À RÉALISER]`.
