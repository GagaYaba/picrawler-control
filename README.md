# picrawler-control

Dépôt racine de PiWee, robot compagnon à domicile construit sur le SunFounder PiCrawler (Raspberry Pi 4). PiWee écoute, répond, réagit aux personnes et exprime des émotions par ses postures. Une application permet de le surveiller, de le réparer et de le gérer.

Ce dépôt regroupe les composants du projet en sous-modules Git et contient la documentation, les décisions et les livrables de certification.

## Composants

| Dossier | Contenu |
|---|---|
| `picrawler-robot/` | Programmes qui tournent sur le robot (marche, audio, pilotage clavier) et outils WiFi en ligne de commande |
| `picrawler-backend/` | API de pilotage et de supervision du robot (FastAPI) |
| `picrawler-frontend/` | Application web de supervision, de réparation et de gestion (React) |
| `picrawler-ai/` | Service d'IA du PC : reconnaissance vocale, modèle de langage, synthèse vocale |
| `docs/` | Décisions, livrables de certification et notes |

## Lancer l'application

Prérequis : Docker Desktop démarré.

```
git clone https://github.com/GagaYaba/picrawler-control.git --recurse-submodules
cd picrawler-control
start.bat
```

`start.bat` crée le fichier `.env` avec un jeton d'API aléatoire s'il n'existe pas, construit et démarre le backend et le frontend, puis ouvre `http://localhost:5173`. Le jeton à saisir dans l'application est affiché dans la console et copié dans le presse-papiers ; il se trouve aussi dans `API_TOKEN`, dans le fichier `.env`. `stop.bat` arrête tout ; l'historique des mouvements est conservé.

Sans `start.bat` : copier `.env.template` vers `.env`, renseigner `API_TOKEN`, puis `docker compose up --build`.

Si un sous-module est vide (pointeur ancien), `start.bat` récupère sa branche `develop`. Le code des sous-modules est monté dans les conteneurs : une modification est prise en compte sans reconstruire. Le backend tourne sur le simulateur tant que l'adaptateur du robot réel n'existe pas. Le service d'IA n'est pas encore dans `docker-compose.yml`.

## Principes de conception

- L'IA renvoie un texte et une émotion tirée d'une liste fermée. Elle ne commande jamais les servomoteurs : l'émotion correspond à une posture d'une liste blanche, exécutée par la couche de sécurité du backend.
- La couche de sécurité limite la vitesse, impose un délai entre deux actions, n'accepte qu'une commande à la fois, permet l'arrêt d'urgence immédiat et met le robot en position assise à la perte de liaison.
- L'IA tourne en local par défaut. Une API de secours à coût plafonné reste désactivée tant qu'elle n'est pas activée.
- Aucune conservation de l'audio ou de la vidéo par défaut, et silence de 22 h à 7 h.
- Aucune valeur simulée n'est affichée dans l'application : une mesure absente s'affiche « — ».

## Documentation

- `docs/decisions.md` : décisions datées et valeurs de référence (seuils, plafond, taux). Il fait foi en cas d'écart avec un autre document.
- `docs/rncp/` : livrables du titre RNCP 39583 « Expert en Développement Logiciel », un fichier par compétence, et leur suivi.
- `docs/wifi-scoping.md` : note de cadrage sur le changement de réseau WiFi du robot.

## Cloner

```
git clone https://github.com/GagaYaba/picrawler-control.git --recurse-submodules
```

Tous les dépôts du projet sont publics : aucune connexion n'est nécessaire pour les cloner.

## Règles de travail

- `picrawler-control` : `main` est la seule branche. Les modifications passent par une pull request en brouillon, jamais par un push direct.
- Autres dépôts : branches `feat/…`, `fix/…`, `docs/…` créées depuis `develop`, fusion par pull request (squash) avec une intégration continue verte.
- Commits et pull requests en anglais (Conventional Commits).
- Aucun mot de passe, clé d'API ni fichier `.env` dans les dépôts.
- Les scripts de mouvement du robot sont lancés robot sous les yeux, batterie relevée avant.
