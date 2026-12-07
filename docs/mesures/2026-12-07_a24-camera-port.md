# Essai A-24 : port 9000 du flux caméra (7 déc. 2026)

## Objectif

Vérifier l'adresse d'écoute et l'accès sans authentification du flux MJPEG de `vilib` (anomalie A-24), avant correction (accès limité au local, tunnel SSH). Aucun mouvement du robot.

## État de départ

| Élément | Valeur |
|---|---|
| Batterie | non relevé (aucun mouvement lancé) |
| Alimentation | non relevé |
| Pi | Raspberry Pi 4, Debian (noyau 6.18.50+rpt-rpi-v8, aarch64), nom d'hôte `picrawler` |
| Version logicielle | `vilib` 0.3.20 (`/usr/local/lib/python3.13/dist-packages`), `picamera2` 0.3.37 |
| Accès | SSH par clé, utilisateur `pi` |

## Journal

| # | Heure (UTC) | PC ou Pi | Commande | Résultat brut | Conclusion |
|---|---|---|---|---|---|
| 1 | 10:09 | PC | `ssh -o BatchMode=yes pi@192.168.1.200 "hostname; uptime"` | `picrawler` ; `up 3 min, 4 users` | Accès par clé en place. |
| 2 | ~10:09 | Pi | `ss -ltnp \| grep 9000` (flux non lancé) | aucune sortie | Aucun écouteur : relevé sans valeur, à refaire flux lancé. |
| 3 | ~10:09 | Pi | `pip show vilib` | `Version: 0.3.20`, `Location: /usr/local/lib/python3.13/dist-packages` | Version relevée. |
| 4 | ~10:12 | PC | `grep` sur `vilib/*.py` (SSH, lecture seule) | `vilib.py:176: app.run(host='0.0.0.0', port=9000, threaded=True, debug=False)` | Adresse d'écoute codée en dur, non configurable. |
| 5 | ~10:16 | Pi | lancement du flux seul : `python3 -c "from vilib import Vilib; ... Vilib.camera_start(...); Vilib.display(local=False, web=True); ... time.sleep(300)"` | `Web display on: http://192.168.1.200:9000/mjpg`, `Serving Flask app 'vilib.vilib'` | Flux lancé, sans mouvement. |
| 6 | 10:16:54 | Pi | `ss -ltnp \| grep 9000` | `LISTEN 0 128 0.0.0.0:9000 0.0.0.0:* users:(("python3",pid=1978,fd=56))` | Écoute sur toutes les interfaces. |
| 7 | 10:16:54 | PC (Wi-Fi) | `curl -r 0-0 http://192.168.1.200:9000/mjpg` (sans jeton, 5 s) | `HTTP 200` (flux continu, arrêt par délai de `curl`, code 28) | Accès sans authentification confirmé depuis le réseau. |
| 8 | ~10:21 | Pi | `ss -ltnp \| grep 9000` après arrêt du flux (Ctrl+C) | `port 9000 ferme` (message de contrôle, aucun écouteur) | Port refermé après l'essai. |
| 9 | ~10:39 | PC | `scp firewall/peewee-camera.nft pi@<pi>:/home/pi/` ; `cp -p /etc/nftables.conf /home/pi/nftables.conf.bak-2026-12-07` (sur la Pi) | fichiers créés (514 et 243 octets) | Copie de la règle et sauvegarde de la configuration. Remède : supprimer les deux fichiers. |
| 10 | ~10:41 | Pi | `sudo nft -c -f /home/pi/peewee-camera.nft` (exécutant : candidate) | aucune sortie | Syntaxe valide. |
| 11 | ~10:43 | Pi | `sudo nft -f /home/pi/peewee-camera.nft && sudo nft list table inet peewee_camera` (exécutant : candidate) | `table inet peewee_camera { chain input { type filter hook input priority filter; policy accept; tcp dport 9000 iifname != "lo" drop } }` | Règle chargée à chaud, non persistante. Remède : `sudo nft delete table inet peewee_camera`. |
| 12 | ~10:45 | Pi | relance du flux seul (même commande qu'en 5) | `flux lance`, `Serving Flask app 'vilib.vilib'` | Flux relancé, sans mouvement. |
| 13 | 10:45:24 | PC (Wi-Fi) | `curl -m 5 -r 0-0 http://192.168.1.200:9000/mjpg` | `HTTP 000`, code de sortie 28 (délai dépassé) | Après règle : plus de réponse depuis le Wi-Fi (avant : HTTP 200, ligne 7). |
| 14 | 10:45:24 | Pi | `ss -ltnp \| grep 9000` | `LISTEN 0 128 0.0.0.0:9000 0.0.0.0:* users:(("python3",pid=2165,fd=56))` | Le flux écoute toujours sur `0.0.0.0` : seul le pare-feu protège. |
| 15 | ~10:45 | PC | `ssh -f -N -L 9001:127.0.0.1:9000 pi@<pi>` puis `curl -m 5 http://127.0.0.1:9001/mjpg` | `HTTP 200` (code de sortie 28 : arrêt par délai pendant la diffusion) | Accès par tunnel SSH fonctionnel. |
| 16 | ~10:49 | Pi | `sudo mkdir -p /etc/nftables.d && sudo cp /home/pi/peewee-camera.nft /etc/nftables.d/peewee-camera.nft && ls -l /etc/nftables.d/` (exécutant : candidate) | `-rwxr-xr-x 1 root root 514 Dec 7 11:49 peewee-camera.nft` | Fichier installé. Remède : `sudo rm /etc/nftables.d/peewee-camera.nft`. |
| 17 | ~10:50 | Pi | `sudo sed -i '/^flush ruleset/a include "/etc/nftables.d/peewee-camera.nft"' /etc/nftables.conf && cat /etc/nftables.conf` (exécutant : candidate) | ligne `include "/etc/nftables.d/peewee-camera.nft"` juste après `flush ruleset`, avant `table inet filter` | Include placé après le `flush`. Remède : `sudo cp /home/pi/nftables.conf.bak-2026-12-07 /etc/nftables.conf`. |
| 18 | ~10:51 | Pi | `sudo nft -c -f /etc/nftables.conf && sudo systemctl enable nftables && systemctl is-enabled nftables` (exécutant : candidate) | lien créé dans `sysinit.target.wants` ; `enabled` | Configuration valide, service activé au démarrage. Remède : `sudo systemctl disable nftables`. |
| 19 | ~10:52 | Pi | `sudo reboot` (exécutant : candidate) ; contrôle PC : `uptime; systemctl is-active nftables` | `up 1 min` ; `active` | Redémarrage ; service démarré seul. |
| 20 | ~10:53 | Pi | `sudo nft list table inet peewee_camera` (exécutant : candidate) | table `inet peewee_camera` avec `tcp dport 9000 iifname != "lo" drop` | La règle survit au redémarrage. |
| 21 | ~10:54 | Pi | relance du flux seul (même commande qu'en 5) | flux lancé | Flux relancé après redémarrage, sans mouvement. |
| 22 | 10:54:05 | PC (Wi-Fi) | `curl -m 5 -r 0-0 http://192.168.1.200:9000/mjpg` | `HTTP 000`, code de sortie 28 | Accès direct bloqué après redémarrage. |
| 23 | 10:54:05 | Pi | `ss -ltnp \| grep 9000` | `LISTEN 0 128 0.0.0.0:9000 0.0.0.0:* users:(("python3",pid=1891,fd=56))` | Écoute toujours sur `0.0.0.0` : protection assurée par le pare-feu seul. |
| 24 | ~10:54 | PC | tunnel `ssh -f -N -L 9001:127.0.0.1:9000 pi@<pi>` puis `curl -m 5 http://127.0.0.1:9001/mjpg` | `HTTP 200` (code de sortie 28 : arrêt par délai pendant la diffusion) | Tunnel SSH fonctionnel après redémarrage. Tunnel refermé ensuite. |
| 25 | 11:03:24 | Pi | `ss -ltnp \| grep 9000` (flux relancé pour le test du téléphone) | `LISTEN 0 128 0.0.0.0:9000 0.0.0.0:* users:(("python3",pid=1993,fd=56))` | Flux en écoute. |
| 26 | ~11:08 | Téléphone (Wi-Fi, mode avion, données mobiles coupées) | navigateur : `http://192.168.1.200:9000/mjpg` | chargement sans fin, aucune image | Non concluant : à 11:08:51 le flux avait expiré (`port 9000 ferme`, contrôle Pi), donc test à refaire. |
| 27 | ~11:10 | Téléphone | Réglages Wi-Fi : adresse IP | `192.168.1.168`, masque `255.255.255.0` | Téléphone dans le même sous-réseau que la Pi (`192.168.1.200`). |
| 28 | 11:15:48 | Pi | `ss -ltnp \| grep 9000` (flux relancé) | `LISTEN 0 128 0.0.0.0:9000 0.0.0.0:* users:(("python3",pid=2141,fd=56))` | Flux en écoute pendant le test du téléphone (relevé après coup, à 11:15:48). |
| 29 | ~11:15 | Téléphone | navigateur Safari et navigateur Google : `http://192.168.1.200:9000/mjpg` | « rien ne se passe » (déclaration de la candidate, pas de capture) | Accès refusé depuis un second appareil. |
| 30 | ~11:15 | PC | navigation privée : `http://192.168.1.200:9000/mjpg` | « Ce site est inaccessible » (déclaration de la candidate) | Accès refusé depuis le PC en Wi-Fi. |

## Conclusion

Faits vérifiés :
- Avant correction (lignes 6 et 7) : le port 9000 écoute sur `0.0.0.0` et répond HTTP 200 sans authentification depuis le Wi-Fi.
- `vilib` 0.3.20 ne permet pas de changer l'adresse d'écoute (ligne 176 de `vilib.py`).
- Après la règle `firewall/peewee-camera.nft` (chargée à chaud, lignes 11 à 15) puis rendue persistante (lignes 16 à 20) : l'accès direct depuis le Wi-Fi est bloqué (délai dépassé, lignes 13 et 22) et l'accès par tunnel SSH reste possible (HTTP 200, lignes 15 et 24). La règle est active après redémarrage de la Pi.

Limites : le flux écoute toujours sur `0.0.0.0` (le pare-feu est la seule protection). Le test depuis un second appareil (téléphone, lignes 25 à 29) repose sur la déclaration de la candidate (« rien ne se passe », sans capture de l'état final) et sur un relevé du flux à 11:15:48 ; le flux n'a pas été relevé à l'instant exact du chargement. Batterie : non relevé (aucun mouvement). Le fichier de règle est versionné dans `picrawler-robot` (PR `[À RÉALISER]`).

## Sorties brutes

Les sorties brutes sont reprises telles quelles dans les colonnes « Résultat brut » ci-dessus. Aucun mot de passe, clé, SSID ni jeton.
