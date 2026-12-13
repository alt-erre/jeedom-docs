# Plugin Jeedom - Alt Multiroom Audio (Sonos) (`altSonos`)

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés  
**Catégorie :** Multimédia / Audio Multiroom & Home-Cinéma  

---

## Présentation

Le plugin **Alt Multiroom Audio (Sonos) (`altSonos`)** permet de piloter et superviser **100 % en local** (sans aucun cloud, sans compte Sonos externe et sans jeton OAuth) l'ensemble des amplificateurs, lecteurs réseau (streamers), barres de son Home-Cinéma, caissons de basses et enceintes **Sonos S1 & S2** :

- **Amplificateurs & Lecteurs Réseau Hi-Fi (Prise en charge approfondie) :** **Sonos Amp** (`S16`), **Sonos Port** (`S23`), **Sonos Connect** (`ZP90` / `S17`), **Sonos Connect:Amp** (`ZP120`)
- **Barres de son Home-Cinéma & Caissons :** **Sonos Arc**, **Sonos Arc Ultra**, **Sonos Beam (Gen 1 & Gen 2)**, **Sonos Ray**, **Sonos Playbar**, **Sonos Playbase**, **Sonos Sub (Gen 1/2/3/4)**, **Sonos Sub Mini**
- **Enceintes Multiroom & Portables :** **Sonos Era 300**, **Sonos Era 100**, **Sonos Five**, **Sonos Play:5 (Gen 1 & Gen 2)**, **Sonos One / One SL**, **Sonos Play:1**, **Sonos Play:3**, **Sonos Move / Move 2**, **Sonos Roam / Roam 2 / Roam SL**, **IKEA SYMFONISK**

---
### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Moteur 100 % local ultra-léger UPnP/SOAP à événements GENA temps réel (< 100 ms)** : architecture bi-mode associant requêtes SOAP directes en PHP pur et serveur d'événements push GENA ultra-réactif (`callbackPort 55096`), compatible avec l'ensemble du parc **Sonos S1 et S2 récents (Era 100/300, Arc, Arc Ultra, Move 2, Roam)** sans aucun compte cloud externe.
- **Diffusion d'annonces vocales TTS avec capture et restauration exacte (Snapshot & Restore)** : mémorisation instantanée du flux musical, de la file d'attente, de la position de lecture à la seconde près, du volume et du groupement multiroom, avec restitution automatique et fluide dès la fin de l'annonce vocale.
- **Bascule matérielle directe Line-In RCA / TV HDMI ARC** : sélection immédiate des entrées audio physiques et partage du flux d'entrée analogique vers les autres pièces du logement avec lecture automatique (*Autoplay*).
- **Plafonnement dynamique du volume sonore par mode (`volume_max` / `volume_max_set`)** : respect strict du standard audio `alt-erre`, avec abaissement immédiat et écrêtage automatique en temps réel (anti-rebond de 2 s) contre les hausses accidentelles issues d'AirPlay, Spotify Connect ou boutons physiques.
- **Fonctions Hi-Fi avancées Sonos Amp & Port** : réglage de sortie ligne fixe à 100 % ou variable, sommation stéréo ou double mono, fréquence de coupure du caisson de basses réglable (50 à 110 Hz), inversion de phase (0° / 180°) et gain Sub.

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis réseau :**
  - Équipements Sonos et box Jeedom sur le même réseau local (port TCP `1400` UPnP/SOAP, UDP `1900` SSDP et port local `55096` sur Jeedom pour la réception des événements temps réel UPnP GENA). Aucun compte Cloud Sonos n'est requis.
- **Matériel physiquement testé et validé par l'auteur :**
  - **Amplificateur connecté Sonos Amp (`S16`)**.
- **Autres équipements compatibles (protocole local unifié Sonos UPnP S1 & S2) :**
  - **Amplis & Streamers :** Sonos Port (`S23`), Sonos Connect (`ZP90`/`S17`), Sonos Connect:Amp (`ZP120`).
  - **Barres de son & Caissons :** Sonos Arc, Arc Ultra, Beam (Gen 1/2), Ray, Playbar, Playbase, Sub (Gen 1 à 4), Sub Mini.
  - **Enceintes :** Sonos Era 300, Era 100, Five, Play:5, One / One SL, Play:1, Play:3, Move / Move 2, Roam / Roam 2, IKEA SYMFONISK.

---

## Architecture Bi-Mode 100 % Locale (UPnP / SOAP & Événements GENA Temps Réel)

1. **Mode UPnP / SOAP HTTP direct (par défaut, sans dépendance ni démon) :**
   - Interroge et pilote directement chaque équipement Sonos sur le port local `1400` en PHP natif (`AVTransport`, `RenderingControl`, `GroupRenderingControl`, `ZoneGroupTopology`, `ContentDirectory`, `DeviceProperties`, `AudioIn`).
   - **Fonctionnel immédiatement** dès l'activation du plugin, sans attendre l'installation de dépendances Python.
   - **Délégation transparente au Coordinateur Multiroom :** Lorsqu'un lecteur (ex. *Sonos Port Salon*) est groupé avec une autre pièce coordinatrice, les commandes de transport (`Play`, `Pause`, `Stop`, `Suivant`, `Précédent`, `Favoris`) et la lecture des métadonnées sont automatiquement routées vers le Coordinateur du groupe, tandis que le Volume individuel, l'Égaliseur (`Bass`, `Treble`, `Loudness`), le niveau de Sortie Ligne (`Variable` / `Fixe 100%`) et le Subwoofer restent appliqués à l'équipement lui-même.
2. **Mode Événements UPnP GENA Temps Réel (Démon Python `altSonosd.py` + fallback HTTP) :**
   - Souscrit (`SUBSCRIBE` / `NOTIFY`) aux flux d'événements locaux UPnP GENA de chaque équipement Sonos (`/MediaRenderer/AVTransport/Event`, `/MediaRenderer/RenderingControl/Event`, `/ZoneGroupTopology/Event`, `/AudioIn/Event`).
   - Remonte **instantanément (`< 100 ms`)** tout changement de piste, de pochette, d'état de lecture, de volume, de sourdine, d'égaliseur ou de groupe Multiroom effectué depuis l'application Sonos, AirPlay 2, Spotify Connect, une télécommande TV HDMI ARC ou les boutons tactiles de l'appareil.

---

## Fonctionnalités prises en charge

### 1. Découverte Automatique 1 Clic du Réseau Sonos (SSDP + Topologie Foyer)
- Bouton **`Scanner le réseau Sonos`** sur la page d'accueil du plugin :
  - Combine une recherche **SSDP Multicast UDP (`239.255.255.250:1900`)** et l'extraction de la **Topologie complète du foyer (`ZoneGroupTopology::GetZoneGroupState`)**.
  - **Compatible Docker & VLANs :** en indiquant l'adresse IP d'un seul équipement Sonos connu, le plugin découvre automatiquement toutes les autres pièces Sonos du foyer, leurs modèles exacts (`Sonos Amp`, `Sonos Port`, etc.), leurs identifiants `RINCON_...` et crée les équipements Jeedom correspondants (en filtrant automatiquement les satellites Surround invisibles et les Sonos Boost/Bridge).

### 2. Fonctions dédiées Sonos Amp, Sonos Port & Sonos Connect (Entrées & Sorties Matérielles)
- **Entrée Ligne Analogique RCA (`Line-In` / `AudioIn`) :**
  - Commande **`Entrée : Ligne RCA (Line-In)`** (`source_line_in`) pour basculer sur l'entrée RCA locale (`x-rincon-stream:RINCON_...`).
  - **Partage Multiroom des Entrées Line-In du foyer :** Synchronisation automatique d'une commande `Line-In RCA : <Pièce>` pour chaque *Sonos Amp*, *Sonos Port*, *Sonos Connect*, *Five* ou *Era* du foyer, permettant d'écouter une platine vinyle ou un lecteur CD branché sur un *Sonos Port* dans n'importe quelle autre pièce !
  - Information binaire `Câble Line-In branché` (`line_in_connected`), réglage de la **Sensibilité d'entrée RCA** (`line_in_level` / `line_in_level_set`, niveaux `1` à `10`) et pilotage complet de l'**Autoplay RCA** (`line_in_autoplay_state`, `line_in_autoplay_toggle`, inclusion des groupes `line_in_autoplay_groups_toggle`, volume d'Autoplay `line_in_autoplay_volume_set`).
- **Entrée TV HDMI ARC / Optique (Sonos Amp & Barres de son Arc / Beam / Ray / Playbar) :**
  - Commande directe **`Entrée : TV (HDMI ARC / Optique)`** (`source_tv`) pour basculer instantanément sur le son du téléviseur (`x-sonos-htastream:RINCON_...:spdif`).
- **Niveau de Sortie Ligne RCA / Coaxiale Variable vs Fixe 100 % (Spécial Sonos Port & Sonos Connect) :**
  - Information `Mode Sortie Ligne` (`Variable` ou `Fixe (100%)`) et `Etat Sortie Ligne Fixe`.
  - Commandes **`Sortie Ligne : Variable`**, **`Sortie Ligne : Fixe (Pass-Through 100%)`** et **`Basculer Sortie Ligne Fixe/Variable`** (`SetOutputFixed`), idéales lorsqu'un **Sonos Port** ou **Sonos Connect** attaque un amplificateur Hi-Fi ou Home-Cinéma externe.
- **Mode Stéréo / Double Mono (`Sonos Amp`), Sortie Subwoofer, Fréquence de Coupure & Phase (`Sonos Amp` & `Sub`) :**
  - Bascule **`Mode Stéréo / Double Mono`** (`mono_mode`, `mono_mode_toggle`, `mono_mode_on`, `mono_mode_off`) dédiée au **Sonos Amp**.
  - Commandes `Subwoofer` (`On` / `Off` / `Toggle`), curseur `Gain Subwoofer niveau` (`-15 dB` à `+15 dB`), **Fréquence de coupure Subwoofer** (`sub_crossover_set`, `50` à `110 Hz`) et **Inversion de phase Caisson `0° / 180°`** (`sub_polarity_toggle`).

### 3. Multiroom Complet (Groupes, Coordinateur, Mode Party & Volume Groupe)
- **Informations Multiroom temps réel :** `Groupe Multiroom` (ex. `Salon + Cuisine`), `Membres du groupe`, `Coordinateur du groupe`, `Est Coordinateur` (`0`/`1`), `En groupe Multiroom` (`0`/`1`).
- **Actions de groupement :**
  - **`Isoler / Quitter le groupe`** (`leave_group`) : rend la pièce indépendante en 1 clic.
  - **`Mode Party (Grouper tout le foyer)`** (`party_mode`) : regroupe instantanément toutes les pièces Sonos actives sur cet équipement.
  - **Commandes dynamiques `Grouper avec : <Pièce>`** créées automatiquement pour chaque autre équipement Sonos du foyer + commande scénario `Grouper avec (Nom de pièce)`.
- **Volume & Sourdine de Groupe :** `Volume Groupe` (`0` à `100 %`), `Volume Groupe niveau` (slider), `Volume Groupe +`, `Volume Groupe -`, `Muet Groupe`.
- **Plafonnement dynamique du volume par mode (`Volume maximum` / `Volume maximum niveau`) :** commandes `volume_max` et `volume_max_set` permettant d'imposer un plafond de volume selon le mode de la maison (ex. *Nuit enfant*), avec bridage des commandes (`volume_set`, `volume_up`, `group_volume_set`, `group_volume_up`, `tts`), adaptation visuelle du curseur sur le widget et **abaissement automatique en temps réel** si le volume est augmenté depuis l'application Sonos, AirPlay, Spotify Connect ou les boutons physiques de l'enceinte.

### 4. Favoris Sonos (`FV:2`), Playlists Sonos (`SQ:`) & Contrôles Multimédias
- **Synchronisation automatique 1 clic** des **Favoris Sonos (`FV:2`)** et des **Playlists Sonos (`SQ:`)** enregistrés dans l'application Sonos (Radios TuneIn / Sonos Radio, Playlists et Albums Spotify, Qobuz, TIDAL, Deezer, Apple Music, Amazon Music, Plex, Bibliothèque NAS).
- **Transport complet & Navigation dans la File d'attente :** `Play / Pause`, `Lecture`, `Pause`, `Stop`, `Précédent`, `Suivant`, `Aller à la position (Seek)` (`seek_time` + barre de progression interactive sur le widget), `Aller à la piste N°` (`seek_track`), `Aléatoire (Shuffle)`, `Répéter (Repeat)`, `Fondu enchaîné (Crossfade)`, `Vider la file d'attente` et **`Sauvegarder la file en Playlist Sonos`** (`save_queue`).
- **Métadonnées temps réel :** `Statut lecture`, `Titre`, `Artiste`, `Album`, `Pochette` (jaquette haute résolution), `Format / Service`, `Position piste`, `Durée piste`, `Numéro de piste`, `Total pistes file d'attente`, **`Titre suivant`** (`next_track_title`) et **`Artiste suivant`** (`next_track_artist`).

### 5. Annonces Vocales TTS (Text-To-Speech) & Jingles avec Reprise Automatique (`Snapshot & Restore`)
- Commande **`Dire (TTS avec reprise)`** (`tts`, sous-type `message` : *Titre* = Volume optionnel ex. `45`, *Message* = Texte à prononcer) et tiroir **Annonce Vocale TTS** intégré directement dans le widget Dashboard.
- Commande **`Jouer Jingle / MP3 (avec reprise)`** (`play_clip`, sous-type `message`).
- **Mécanisme `Snapshot & Restore` automatique :**
  1. Sauvegarde l'état complet avant l'annonce (lecture en cours, groupe Multiroom, URI, numéro de piste dans la file d'attente, position temporelle à la seconde près `00:xx:xx`, volume et sourdine).
  2. Génère le fichier audio de synthèse vocale (via le moteur TTS de Jeedom ou `pico2wave` local), règle le volume d'annonce et diffuse le message.
  3. Dès la fin de l'annonce, **restaure automatiquement** le volume initial, le groupe Multiroom, la source ou la piste, la position temporelle et relance la lecture.

### 6. Égaliseur Hi-Fi, Surround, Dolby Atmos, Réveils Sonos & Système
- **Égaliseur & Balance :** `Graves (Bass)` (`-10` à `+10 dB`), `Aigus (Treble)` (`-10` à `+10 dB`), `Balance G/D` (`-100 %` à `+100 %`), `Loudness` (`On` / `Off` / `Toggle`).
- **Home-Cinéma, Surround & Dolby Atmos (Sonos Amp, Arc, Arc Ultra, Beam, Ray, Playbar, Era 300) :**
  - `Mode Nuit (Night Sound)` (`On` / `Off` / `Toggle`) et `Amélioration Vocale (Speech Enhancement / DialogLevel)` (`On` / `Off` / `Toggle`).
  - `Enceintes Surround` (`On` / `Off` / `Toggle`), `Mode Surround Musique` (`Ambiant` vs `Plein`), `Niveau Surround TV` (`-15` à `+15 dB`), `Niveau Surround Musique` (`-15` à `+15 dB`).
  - `Niveau Hauteur Dolby Atmos (HeightLevel)` (`-10` à `+10 dB`) et `Délai Audio TV (Lip-Sync)` (`0` à `5`).
- **Domotique, Réveils Sonos & Système :**
  - Calibrage acoustique `Trueplay` (`On` / `Off`), `Voyant LED` de façade (`On` / `Off`), **`Verrouillage des boutons tactiles physiques`** (`button_lock_toggle` / `on` / `off` - sécurité enfant).
  - **Pilotage des Réveils Sonos (`AlarmClock`) :** `Réveils actifs (Nombre)`, `Réveils programmés (Résumé)`, `Activer tous les réveils de la pièce`, `Désactiver tous les réveils de la pièce` (idéal pour couper automatiquement les réveils Sonos les jours fériés ou en mode Vacances) et `Activer / Désactiver réveil (ID ou Heure)`.
  - `Minuterie de veille (Sleep Timer)` (`0` à `120 min`) avec décompte du temps restant en temps réel, et niveau de `Batterie (%)` / `En charge` pour les **Sonos Move (1/2)** et **Sonos Roam (1/2)**.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans vos scénarios Jeedom, chaque commande s'appelle via la syntaxe `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** : utilisables comme **déclencheurs** d'un scénario ou dans les expressions conditionnelles **`SI`** (ex. `#[Salon][Sonos Arc][Statut lecture]# == "play"` ou `#[Salon][Sonos Port][Câble Line-In branché]# == 1`).
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** avec leurs paramètres éventuels : curseur (`#slider#`) ou couple `#title#` / `#message#`. Lorsqu'une pièce est membre d'un groupe Multiroom, les ordres de transport (`Play`, `Pause`, `Suivant`, `Favoris`) sont automatiquement routés vers le **Coordinateur du groupe**, tandis que le volume individuel et l'égalisation restent appliqués à l'enceinte ciblée.
- **Bridage acoustique par mode (Jour / Nuit)** : appelez `#[Objet][Équipement][Volume maximum niveau]#` (`volume_max_set`, masquée par défaut) pour imposer un plafond en mode *Nuit* (ex. `#slider# = 25`) et le libérer en mode *Jour* (`#slider# = 100`). Si le volume en cours dépasse ce seuil (ou est augmenté via Spotify Connect, AirPlay 2 ou les touches tactiles), le plugin le ramène automatiquement au plafond actif.

### 1. Commandes Communes à Toutes les Enceintes, Barres de Son & Amplificateurs Sonos

#### État, Volume Individuel, Plafond Dynamique & Sourdine

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Etat** | `power_state` | `info / binary` | `1` en cours de lecture active, `0` en pause ou à l'arrêt. |
| **En ligne** | `online_state` | `info / binary` | `1` lorsque l'équipement Sonos répond sur le réseau local, `0` s'il est hors ligne. |
| **On** | `on` | `action / other` | Démarre ou reprend la lecture sur la pièce (ou son coordinateur Multiroom). |
| **Off** | `off` | `action / other` | Met la lecture en pause. |
| **Basculer Alimentation** | `power_toggle` | `action / other` | Alterne entre lecture et pause (masquée par défaut). |
| **Rafraîchir** | `refresh` | `action / other` | Force une interrogation UPnP/SOAP immédiate de l'équipement. |
| **Volume** | `volume` | `info / numeric` | Volume individuel de la pièce en `%` (`0` à `100 %`). |
| **Volume maximum** | `volume_max` | `info / numeric` | Plafond dynamique de volume actif en `%` (`0` à `100 %`, initialisé à `100`, masquée par défaut). |
| **Volume niveau** | `volume_set` | `action / slider` | Règle le volume individuel de la pièce (`#slider#` de `0` à `100`, bridé à `volume_max`). |
| **Volume maximum niveau** | `volume_max_set` | `action / slider` | Règle le plafond dynamique (`#slider#` de `0` à `100`, masquée par défaut) et abaisse immédiatement le volume actif s'il dépasse ce seuil. |
| **Volume +** | `volume_up` | `action / other` | Augmente le volume de `+2 %` (sans jamais dépasser `volume_max`). |
| **Volume -** | `volume_down` | `action / other` | Diminue le volume de `-2 %`. |
| **Etat Muet** | `mute_state` | `info / binary` | `1` si la sourdine individuelle est active, `0` sinon. |
| **Muet** | `mute` | `action / other` | Bascule la sourdine de la pièce. |
| **Muet On** / **Muet Off** | `mute_on` / `mute_off` | `action / other` | Active ou désactive explicitement la sourdine individuelle (masquées par défaut, idéales en scénario). |
| **Balance Stéréo (G/D)** | `balance` | `info / numeric` | Balance gauche/droite en `%` (`-100 %` gauche à `+100 %` droite, `0 %` centré). |
| **Balance Stéréo niveau** | `balance_set` | `action / slider` | Règle la balance stéréo (`#slider#` de `-100` à `100`, masquée par défaut). |

#### Transport Multimédia, File d'Attente, Favoris & Playlists Sonos

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Statut lecture** | `play_state` | `info / string` | État UPnP normalisé (`play`, `pause`, `stop`, `transitioning`). |
| **Titre** / **Artiste** / **Album** | `title` / `artist` / `album` | `info / string` | Métadonnées temps réel de la piste ou de la station radio en cours. |
| **Pochette** | `art_url` | `info / string` | URL de la jaquette haute résolution (masquée par défaut). |
| **Format / Service** | `audio_format` | `info / string` | Source ou service musical actif (ex. `Spotify`, `Qobuz`, `TV HDMI ARC`, `Line-In`, `Radio`). |
| **Position piste** / **Durée piste** | `track_position` / `track_duration` | `info / string` | Position temporelle courante et durée totale au format `HH:MM:SS`. |
| **Numéro de piste** / **Total pistes file d'attente** | `track_number` / `queue_total_tracks` | `info / numeric` | Index de la piste courante et nombre total de titres dans la file d'attente Sonos. |
| **Titre suivant** / **Artiste suivant** | `next_track_title` / `next_track_artist` | `info / string` | Aperçu du prochain morceau dans la file d'attente (masquées par défaut). |
| **URI en cours** | `current_uri` | `info / string` | URI UPnP brute en cours de lecture (masquée par défaut). |
| **Mode de lecture** | `play_mode` | `info / string` | Mode UPnP actif (`NORMAL`, `REPEAT_ALL`, `REPEAT_ONE`, `SHUFFLE`, `SHUFFLE_NOREPEAT`, `SHUFFLE_REPEAT_ONE`). |
| **Etat Aléatoire** / **Etat Répéter** | `shuffle_state` / `repeat_state` | `info / string` | État aléatoire (`off` / `all`) et répétition (`off` / `all` / `one`). |
| **Etat Fondu enchaîné** | `crossfade_state` | `info / binary` | `1` si le fondu enchaîné (*Crossfade*) est actif, `0` sinon. |
| **Play / Pause** | `play_pause` | `action / other` | Bascule entre lecture et pause. |
| **Lecture** / **Pause** / **Stop** | `play` / `pause` / `stop` | `action / other` | Commandes explicites de lecture, pause et arrêt. |
| **Précédent** / **Suivant** | `previous` / `next` | `action / other` | Piste précédente ou suivante dans la file d'attente. |
| **Aléatoire** / **Répéter** | `shuffle_toggle` / `repeat_toggle` | `action / other` | Bascule la lecture aléatoire ou fait défiler le mode de répétition (`off` → `all` → `one`). |
| **Fondu enchaîné (Crossfade)** | `crossfade_toggle` | `action / other` | Active ou désactive le fondu enchaîné entre les morceaux. |
| **Aller à la position (HH:MM:SS ou sec)** | `seek_time` | `action / message` | `#message#` (ou `#title#`) : position cible dans le morceau au format `00:02:15` ou en secondes `135`. |
| **Aller à la piste N°** | `seek_track` | `action / slider` | Saute directement à la piste `#slider#` (`1` à `500`) de la file d'attente Sonos. |
| **Vider la file d'attente** | `clear_queue` | `action / other` | Supprime toutes les pistes de la file d'attente active. |
| **Sauvegarder file d'attente en Playlist** | `save_queue` | `action / message` | `#message#` (ou `#title#`) : enregistre la file d'attente actuelle sous forme de nouvelle Playlist Sonos. |
| **Entrée : File d'attente Sonos** | `source_queue` | `action / other` | Rebascule le lecteur sur sa file d'attente musicale interne (`x-rincon-queue:...`) après une écoute TV ou Line-In. |
| **Favori : `<Nom>`** | `fav_<N>` | `action / other` | Commandes générées dynamiquement pour chaque **Favori Sonos (`FV:2`)** synchronisé (`fav_1`, `fav_2`...). |
| **Playlist : `<Nom>`** | `playlist_<N>` | `action / other` | Commandes générées dynamiquement pour chaque **Playlist Sonos (`SQ:`)** synchronisée (`playlist_1`, `playlist_2`...). |
| **Lancer Favori par nom** | `play_favorite_name` | `action / message` | `#message#` (ou `#title#`) : recherche et lance un Favori ou une Playlist Sonos contenant ce texte (insensible à la casse). |
| **Lire URI / Flux direct** | `play_uri` | `action / message` | `#message#` : URI audio/radio directe à diffuser (`http://...`, `x-rincon-mp3radio://...`). `#title#` (optionnel) : métadonnées DIDL-Lite. |

#### Groupement Multiroom, Volume Groupe & Annonces Vocales TTS (Snapshot & Restore)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Groupe Multiroom** | `group_name` | `info / string` | Libellé du groupe actif (ex. `Salon + Cuisine`). |
| **Membres du groupe** | `group_members` | `info / string` | Liste des pièces membres du groupe Multiroom. |
| **Coordinateur du groupe** / **UUID Coordinateur** | `coordinator_name` / `coordinator_uuid` | `info / string` | Nom et identifiant `RINCON_...` de l'enceinte maître du groupe. |
| **Est Coordinateur** | `is_coordinator` | `info / binary` | `1` si cette pièce est le maître de son groupe (ou isolée), `0` si elle est esclave d'une autre pièce. |
| **En groupe Multiroom** | `is_grouped` | `info / binary` | `1` si la pièce est actuellement groupée avec au moins une autre enceinte, `0` si elle est isolée. |
| **Isoler / Quitter le groupe** | `leave_group` | `action / other` | Détache immédiatement l'enceinte de son groupe Multiroom pour la rendre autonome. |
| **Mode Party (Grouper tout le foyer)** | `party_mode` | `action / other` | Regroupe toutes les pièces Sonos en ligne du foyer autour de cet équipement. |
| **Grouper avec : `<Pièce>`** | `join_<RINCON_UUID>` | `action / other` | Commandes créées automatiquement pour rattacher cette enceinte à n'importe quelle autre pièce Sonos du foyer. |
| **Grouper avec (Nom de pièce)** | `join_room` | `action / message` | `#message#` (ou `#title#`) : rattache l'enceinte à la pièce Sonos dont le nom ou l'UUID est indiqué (ex. `Salon`). |
| **Volume Groupe** | `group_volume` | `info / numeric` | Volume moyen proportionnel du groupe Multiroom en `%` (`0` à `100 %`). |
| **Volume Groupe niveau** | `group_volume_set` | `action / slider` | Règle proportionnellement le volume de tout le groupe (`#slider#` de `0` à `100`, bridé à `volume_max`). |
| **Volume Groupe +** / **Volume Groupe -** | `group_volume_up` / `group_volume_down` | `action / other` | Monte ou baisse le volume du groupe par pas de `2 %` (plafonné à `volume_max`). |
| **Etat Muet Groupe** / **Muet Groupe** | `group_mute_state` / `group_mute` | `info / binary` / `action / other` | État et bascule de sourdine globale sur l'ensemble du groupe Multiroom. |
| **Dire (TTS avec reprise)** | `tts` | `action / message` | `#message#` : texte vocal à prononcer. `#title#` (optionnel) : volume de l'annonce en `%` (ex. `45`, plafonné à `volume_max`). Sauvegarde et restaure automatiquement la lecture, la position, le volume et le groupe après l'annonce. |
| **Jouer Jingle / MP3 (avec reprise)** | `play_clip` | `action / message` | `#message#` : URL locale ou HTTP d'un jingle/MP3 court. `#title#` (optionnel) : volume en `%`. Restaure l'état musical initial dès la fin du clip. |

#### Égaliseur, Trueplay, Voyant LED, Sécurité Enfant, Veille & Réveils Sonos

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Graves (Bass)** / **Graves niveau** | `bass` / `bass_set` | `info / numeric` / `action / slider` | Niveau des graves et réglage `#slider#` de `-10` à `+10`. |
| **Aigus (Treble)** / **Aigus niveau** | `treble` / `treble_set` | `info / numeric` / `action / slider` | Niveau des aigus et réglage `#slider#` de `-10` à `+10`. |
| **Etat Loudness** / **Loudness** | `loudness_state` / `loudness_toggle` | `info / binary` / `action / other` | État et bascule de la correction physiologique *Loudness* (`loudness_on` et `loudness_off` également disponibles). |
| **Etat Trueplay** / **Trueplay** | `trueplay_state` / `trueplay_toggle` | `info / binary` / `action / other` | État (`0`/`1`) et bascule du calibrage acoustique de pièce *Trueplay*. |
| **Etat Voyant LED** / **Voyant LED** | `led_state` / `led_toggle` | `info / binary` / `action / other` | État et bascule de la LED blanche en façade (`Voyant LED On` / `led_on` et `Voyant LED Off` / `led_off` disponibles pour l'éteindre la nuit dans une chambre). |
| **Etat Verrouillage Boutons Tactiles** | `button_lock_state` | `info / binary` | `1` si les touches physiques de l'enceinte sont verrouillées (sécurité enfant / animaux), `0` sinon. |
| **Verrouillage Boutons Tactiles** | `button_lock_toggle` | `action / other` | Bascule le verrouillage tactile (`Verrouiller Boutons Tactiles` / `button_lock_on` et `Déverrouiller Boutons Tactiles` / `button_lock_off` également disponibles). |
| **Minuterie de veille** / **Minuterie de veille (min)** | `sleep_timer` / `sleep_timer_set` | `info / numeric` / `action / slider` | Temps restant en `min` et programmation d'extinction automatique `#slider#` de `0` (désactivé) à `120 min`. |
| **Nombre Réveils Sonos actifs** / **Réveils Sonos programmés** | `alarms_active_count` / `alarms_summary` | `info / numeric` / `info / string` | Nombre d'alarmes Sonos actives et résumé horaire des réveils configurés dans le système Sonos. |
| **Activer tous les Réveils de la pièce** / **Désactiver tous les Réveils de la pièce** | `alarms_all_on` / `alarms_all_off` | `action / other` | Active ou coupe en 1 clic tous les réveils natifs Sonos ciblant cette pièce (idéal les jours fériés ou en vacances). |
| **Activer Réveil Sonos (ID ou ALL)** / **Désactiver Réveil Sonos (ID ou ALL)** | `alarm_enable` / `alarm_disable` | `action / message` | `#message#` (ou `#title#`) : identifiant de l'alarme Sonos (ou `ALL`) à activer ou désactiver. |

### 2. Barres de Son Home-Cinéma & Amplificateurs TV HDMI ARC (*Arc, Arc Ultra, Beam, Ray, Playbar, Playbase, Sonos Amp*)

Ces commandes pilotent l'entrée TV numérique, les traitements vocaux/nocturnes, les enceintes Surround arrière et les canaux de hauteur Dolby Atmos :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Entrée** / **ID Entrée** | `input` / `input_id` | `info / string` | Source active sur l'équipement (ex. `TV`, `Line-In`, `Queue`, `Stream`). |
| **Entrée : TV (HDMI ARC / Optique)** | `source_tv` | `action / other` | Bascule immédiatement la barre de son ou le Sonos Amp sur le flux audio du téléviseur (`x-sonos-htastream:...:spdif`). |
| **Etat Mode Nuit** / **Mode Nuit (Night Sound)** | `night_mode` / `night_mode_toggle` | `info / binary` / `action / other` | Compression nocturne des effets forts Home-Cinéma (`Mode Nuit On` / `night_mode_on` et `Mode Nuit Off` / `night_mode_off` disponibles en scénario). |
| **Etat Amélioration Vocale** / **Amélioration Vocale (Speech)** | `dialog_level` / `dialog_level_toggle` | `info / binary` / `action / other` | Rehaussement des dialogues TV (`Amélioration Vocale On` / `dialog_level_on` et `Amélioration Vocale Off` / `dialog_level_off` disponibles). |
| **Etat Enceintes Surround** / **Surround On/Off** | `surround_enabled` / `surround_toggle` | `info / binary` / `action / other` | État et bascule des satellites Surround arrière appairés (`Surround On` / `surround_on` et `Surround Off` / `surround_off` disponibles). |
| **Mode Surround Musique** / **Etat Surround Musique Plein** | `surround_mode` / `surround_mode_state` | `info / string` / `info / binary` | Mode musical des satellites arrière : `Ambiant` (`0`) ou `Plein` (`1`). |
| **Basculer Surround Ambiant / Plein** | `surround_mode_toggle` | `action / other` | Alterne le rendu musical arrière (`Surround Musique : Ambiant` / `surround_mode_ambient` et `Surround Musique : Plein` / `surround_mode_full` disponibles). |
| **Niveau Surround TV** / **Niveau Surround TV régler** | `surround_level` / `surround_level_set` | `info / numeric` / `action / slider` | Gain des enceintes Surround en mode TV (`dB`) et réglage `#slider#` de `-15` à `+15`. |
| **Niveau Surround Musique** / **Niveau Surround Musique régler** | `music_surround_level` / `music_surround_level_set` | `info / numeric` / `action / slider` | Gain des enceintes Surround en écoute musicale (`dB`) et réglage `#slider#` de `-15` à `+15`. |
| **Niveau Hauteur Dolby Atmos** / **Niveau Hauteur Dolby Atmos régler** | `height_level` / `height_level_set` | `info / numeric` / `action / slider` | Gain des haut-parleurs verticaux Dolby Atmos sur *Arc / Arc Ultra / Beam Gen 2 / Era 300* (`#slider#` de `-10` à `+10 dB`). |
| **Délai Audio TV (Lip-Sync)** / **Délai Audio TV niveau** | `audio_delay` / `audio_delay_set` | `info / numeric` / `action / slider` | Compensation de synchronisation labiale TV (`#slider#` de `0` à `5`). |

### 3. Amplificateurs, Streamers Hi-Fi & Caissons (*Sonos Amp, Port, Connect, Connect:Amp, Five, Era & Sub*)

Commandes matérielles dédiées aux entrées analogiques RCA (`AudioIn`), au niveau de sortie ligne fixe/variable et à la gestion du caisson de basses :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Câble Line-In branché** | `line_in_connected` | `info / binary` | `1` lorsqu'une source analogique est physiquement détectée sur l'entrée RCA / Jack (`Port`, `Amp`, `Connect`, `Five`, `Era`). |
| **Entrée : Ligne RCA (Line-In)** | `source_line_in` | `action / other` | Bascule sur l'entrée analogique RCA locale de l'appareil. |
| **Line-In RCA : `<Pièce>`** | `linein_<RINCON_UUID>` | `action / other` | Commandes dynamiques permettant de diffuser sur **n'importe quelle enceinte du foyer** l'entrée RCA d'un *Sonos Port / Amp / Five* distant (ex. platine vinyle du salon écoutée dans la cuisine). |
| **Sensibilité Entrée Line-In** / **Sensibilité Entrée Line-In niveau** | `line_in_level` / `line_in_level_set` | `info / numeric` / `action / slider` | Niveau de pré-amplification de l'entrée RCA (`#slider#` de `1` à `10`). |
| **Etat Autoplay Line-In** / **Basculer Autoplay Line-In** | `line_in_autoplay_state` / `line_in_autoplay_toggle` | `info / binary` / `action / other` | Bascule automatique sur l'entrée RCA dès détection d'un signal analogique (`Autoplay Line-In On` / `line_in_autoplay_on` et `Autoplay Line-In Off` / `line_in_autoplay_off` disponibles). |
| **Autoplay Line-In inclure groupe** / **Basculer Autoplay inclure groupe** | `line_in_autoplay_groups` / `line_in_autoplay_groups_toggle` | `info / binary` / `action / other` | Indique et bascule l'inclusion des pièces groupées lors du déclenchement de l'Autoplay RCA. |
| **Volume Autoplay Line-In** / **Volume Autoplay Line-In niveau** | `line_in_autoplay_volume` / `line_in_autoplay_volume_set` | `info / numeric` / `action / slider` | Volume appliqué automatiquement au démarrage de l'Autoplay RCA (`#slider#` de `0` à `100 %`, plafonné à `volume_max`). |
| **Mode Sortie Ligne** / **Etat Sortie Ligne Fixe** | `line_out_mode` / `output_fixed_state` | `info / string` / `info / binary` | Mode de sortie RCA/Coaxiale sur *Sonos Port & Connect* : `Variable` (`0`) ou `Fixe (100%)` (`1`). |
| **Sortie Ligne : Variable** / **Sortie Ligne : Fixe (Pass-Through 100%)** | `output_fixed_off` / `output_fixed_on` | `action / other` | Passe la sortie RCA d'un *Port / Connect* en volume variable ou en niveau ligne fixe `100 %` vers un amplificateur externe (`Basculer Sortie Ligne Fixe/Variable` / `output_fixed_toggle` également disponible). |
| **Etat Mode Double Mono (Amp)** / **Basculer Stéréo / Double Mono** | `mono_mode` / `mono_mode_toggle` | `info / binary` / `action / other` | Sommation stéréo vers double mono sur *Sonos Amp* pour enceintes encastrées ou extérieures (`Mode Double Mono On` / `mono_mode_on` et `Mode Stéréo (Mono Off)` / `mono_mode_off` disponibles). |
| **Etat Subwoofer** / **Subwoofer** | `sub_enabled` / `sub_toggle` | `info / binary` / `action / other` | Active/désactive le caisson *Sonos Sub / Sub Mini* ou la sortie RCA Sub du *Sonos Amp* (`Subwoofer On` / `sub_on` et `Subwoofer Off` / `sub_off` disponibles). |
| **Gain Subwoofer** / **Gain Subwoofer niveau** | `sub_gain` / `sub_gain_set` | `info / numeric` / `action / slider` | Niveau relatif du caisson en `dB` et réglage `#slider#` de `-15` à `+15`. |
| **Fréquence coupure Subwoofer** / **Fréquence coupure Subwoofer niveau** | `sub_crossover` / `sub_crossover_set` | `info / numeric` / `action / slider` | Fréquence de coupure passe-bas sur la sortie Sub du *Sonos Amp* (`#slider#` de `50` à `110 Hz`). |
| **Phase Subwoofer (180°)** / **Basculer Phase Subwoofer (0°/180°)** | `sub_polarity` / `sub_polarity_toggle` | `info / binary` / `action / other` | Inversion de phase `0°` (`0`) / `180°` (`1`) du caisson de basses. |

### 4. Enceintes Portables sur Batterie (*Sonos Move, Move 2, Roam, Roam 2, Roam SL*)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Batterie** | `battery_level` | `info / numeric` | Niveau de charge de la batterie interne en `%` (`0` à `100 %`, relié au type générique `BATTERY` Jeedom). |
| **En charge** | `battery_charging` | `info / binary` | `1` lorsque l'enceinte portable est posée sur son socle induction ou alimentée en USB-C, `0` sur batterie. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Assistant Vocal Domotique « Snapshot & Restore »
- **Déclencheur** : Événement prioritaire survenu (sonnette, alarme, électroménager).
- **Action & Synergie** : Pause de la musique, carillon d'attention, diffusion TTS d'un événement prioritaire (sonnette, café prêt, devoirs) puis reprise musicale automatique exacte.
- **Plugins complémentaires associés** :
  - [Alt Caméras & Sécurité (Arlo)](https://alt-erre.github.io/jeedom-docs/altArlo/) : carillon de sonnette d'entrée.
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : notification d'état de l'alarme.
  - [Alt Café & Home Connect (Siemens)](https://alt-erre.github.io/jeedom-docs/altSiemens/) : annonce de café prêt.

### 2. Mode Fête « Party Mode » & Multiroom Global
- **Déclencheur** : Passage en mode fête ou réception d'invités.
- **Action & Synergie** : Groupement instantané de toutes les enceintes Sonos du foyer autour de la platine vinyle ou du streamer Cambridge.
- **Plugins complémentaires associés** :
  - [Alt Audio (Cambridge)](https://alt-erre.github.io/jeedom-docs/altCambridgeAudio/) : source audio analogique de référence.
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : pilotage du groupe au D-Pad TV.

### 3. Home-Cinéma Dolby Atmos & Extinction Nocturne Automatique
- **Déclencheur** : Extinction du téléviseur ou heure tardive.
- **Action & Synergie** : Activation du mode Nuit et rehaussement des voix sur la barre de son Arc, avec coupure des enceintes des chambres.
- **Plugins complémentaires associés** :
  - [Alt Frame & Smart TV (Samsung)](https://alt-erre.github.io/jeedom-docs/altSamsungTv/) : liaison HDMI eARC.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : ambiance tamisée cinéma.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 4.3 et 4.8) :

- **Fonctionnement 100 % local (Zéro Cloud) :** Toutes les communications s'effectuent exclusivement sur votre réseau local (LAN) entre votre box Jeedom et vos équipements Sonos via les protocoles locaux UPnP / SOAP et GENA sur le port TCP `1400` (et UDP `1900` pour la découverte SSDP). Aucun compte cloud Sonos, mot de passe utilisateur ni jeton OAuth externe n'est requis ni stocké.
- **Données stockées & Protection des secrets (Zéro secret dans `ps aux`) :** Seuls l'adresse IP locale, l'identifiant technique local `RINCON_...`, le nom du modèle et la liste des favoris locaux sont enregistrés dans la base de données locale de votre box Jeedom pendant la durée de vie de l'équipement. La configuration transmise au démon local utilise un fichier temporaire dans `jeedom::getTmpFolder('altSonos')` verrouillé par des permissions strictes (`chmod 0600`) et supprimé à l'arrêt du démon (`@unlink`). Aucune clé API (`--apikey`) n'est passée en argument de ligne de commande.
- **Mesures de sécurité réseau :**
  - Le socket de contrôle interne du démon Python écoute exclusivement sur l'interface de bouclage locale (`127.0.0.1`, port `55095` par défaut) et vérifie systématiquement la clé API interne Jeedom du plugin à chaque requête.
  - Les fichiers audio temporaires d'annonces vocales TTS sont générés dans `jeedom::getTmpFolder('altSonos') . '/tts'`, purgés automatiquement et servis sur le LAN via un jeton cryptographique HMAC-SHA256 (`jeeAltSonosTts.php`).
  - Le protocole UPnP local Sonos sur le port `1400` étant conçu pour un usage sur réseau local de confiance, il est recommandé d'utiliser ce plugin sur un réseau domestique privé et protégé (WPA2/WPA3 ou VLAN domotique/multimédia dédié) et de ne jamais exposer le port `1400` de vos équipements Sonos sur Internet.

---

## Auteur & Licence

- **Auteur :** Aurélien Léovant (`alt-erre`)
- **Copyright :** © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Sonos, Inc.).
- **Licence :** Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.
