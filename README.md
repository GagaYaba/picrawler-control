# picrawler-control

Dépôt racine du projet PiCrawler : pilotage et maintenance du robot SunFounder PiCrawler.
Il regroupe les composants en sous-modules Git et contient la documentation du projet.

| Dossier | Contenu |
|---|---|
| `picrawler-robot/` | Programmes du robot (marche, audio, pilotage clavier) et outils WiFi en ligne de commande |
| `picrawler-backend/` | API du robot (FastAPI) |
| `picrawler-frontend/` | Application web de supervision (React) |
| `picrawler-infra/` | Service d'IA du PC (dépôt à renommer `picrawler-ai`) |
| `docs/` | Documentation et livrables datés (ex. `wifi-scoping.md`) |

## Cloner

```
git clone https://github.com/GagaYaba/picrawler-control.git --recurse-submodules
```

Tous les dépôts du projet sont publics : aucune connexion n'est nécessaire pour les cloner.
Mise à jour : `git submodule update --remote`.

## Règles de travail

Dans `picrawler-control`, `main` est la seule branche. Dans les autres dépôts : branches `feat/…`, `fix/…`, `docs/…` créées depuis `develop`, commits en anglais (Conventional Commits),
fusion par pull request. Aucun mot de passe, clé ou fichier `.env` dans les dépôts.
