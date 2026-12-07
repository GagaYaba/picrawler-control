# picrawler-control

Dépôt racine de PeeWee, robot compagnon à domicile construit sur le SunFounder PiCrawler (Raspberry Pi 4).
Il regroupe les composants du projet en sous-modules Git et contient la documentation, les décisions et les livrables de certification.

| Dossier | Contenu |
|---|---|
| `picrawler-robot/` | Programmes du robot (marche, audio, pilotage clavier) et outils WiFi en ligne de commande |
| `picrawler-backend/` | API de pilotage et de supervision du robot (FastAPI) |
| `picrawler-frontend/` | Application web de supervision, de réparation et de gestion (React) |
| `picrawler-ai/` | Service d'IA du PC (reconnaissance vocale, modèle de langage, synthèse vocale) : dépôt sans code pour l'instant |
| `docs/` | Décisions datées (`decisions.md`), livrables de certification (`rncp/`) et notes (ex. `wifi-scoping.md`) |

## Cloner

```
git clone https://github.com/GagaYaba/picrawler-control.git --recurse-submodules
```

Tous les dépôts du projet sont publics : aucune connexion n'est nécessaire pour les cloner.

Les sous-modules sont enregistrés à un commit précis. Leur développement a lieu sur la branche `develop` de chaque dépôt, alors que la branche par défaut affichée par GitHub est `main`. `git submodule update --remote` suit la branche par défaut (`main`) : les pointeurs sont à mettre à jour avec soin `[À VÉRIFIER]`.

## Documentation

- `docs/decisions.md` : décisions datées et valeurs de référence (seuils, plafond, taux). Il fait foi en cas d'écart avec un autre document.
- `docs/rncp/` : livrables du titre RNCP 39583, un fichier par compétence, et leur suivi.
- `docs/wifi-scoping.md` : note de cadrage du changement de réseau WiFi du robot. Elle date du 6 novembre 2026 et décrit encore un widget supprimé depuis `[À VÉRIFIER]`.
- Les mesures iront dans `docs/mesures/` (aucune pour l'instant).

## Règles de travail

- `picrawler-control` : `main` est la seule branche. Les modifications passent par une pull request en brouillon, jamais par un push direct.
- Autres dépôts : branches `feat/…`, `fix/…`, `docs/…` créées depuis `develop`, fusion par pull request (squash) avec une intégration continue verte.
- Commits et pull requests en anglais (Conventional Commits).
- Aucun mot de passe, clé d'API ni fichier `.env` dans les dépôts.
- Les scripts de mouvement du robot sont lancés par la responsable du projet, robot sous les yeux.
