# Plugin Jeedom - Alt Audio (Cambridge) (`altCambridgeAudio`)

Plugin Jeedom permettant de piloter **100 % en local** les amplificateurs et lecteurs réseau **Cambridge Audio** utilisant la plateforme **StreamMagic (SMOIP)**, et plus particulièrement le **Cambridge Audio Evo 150** (ainsi que les modèles **Evo 75**, **Evo One**, **CXN**, **CXN v2**, **CXN100**, **MXN10**, **AXN10**, **EXN100**, **Edge NQ**, **851N**).

Conçu dans la même philosophie que le plugin `altDenon`, il offre le choix entre deux modes de fonctionnement :
1. **Mode HTTP local direct (par défaut, sans démon)** : requêtes HTTP locales directes sur le port `80` (`/smoip/...`) et actualisation périodique par cron (`1`, `5` ou `15` minutes) - aucune dépendance ni démon requis.
2. **Mode WebSocket temps réel (démon Python optionnel)** : maintien d'une connexion WebSocket persistante (`ws://<ip>:80/smoip`) avec chaque ampli configuré en mode `websocket` pour une remontée instantanée des changements de volume, d'entrée, d'alimentation, de sortie enceintes et de piste en cours, avec **bascule automatique (fallback) en HTTP** si le démon est arrêté.

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Protocole natif StreamMagic en WebSocket temps réel** : communication bidirectionnelle locale instantanée avec les amplificateurs et streamers Cambridge Audio (Evo 150/75, CXN, MXN...), doublée d'un repli automatique en HTTP.
- **Sélection matérielle des sorties enceintes (Speaker A / B / A+B / Casque)** : commutation physique directe des borniers d'enceintes sans passer par l'application mobile.
- **Jaquette haute résolution & indicateurs Lossless** : affichage en direct des métadonnées enrichies, de la pochette d'album HD, du badge `LOSSLESS` et détection d'absence de signal (`NO SIGNAL`).
- **Recherche temporelle interactive (`seek`)** : navigation fluide dans la piste en cours directement depuis la barre de progression du widget.
- **Plafonnement acoustique dynamique (`volume_max_set`)** : protection continue de vos enceintes haute-fidélité avec abaissement automatique immédiat en cas de dépassement manuel.

---

## Aperçu du Widget Dashboard

![Aperçu du widget Dashboard Alt Audio (Cambridge)](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altCambridgeAudio/assets/altCambridgeAudio_market_01_widget_dashboard.png)

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis réseau :**
  - Amplificateur ou lecteur réseau Cambridge Audio connecté au même réseau local (LAN/Wi-Fi) que Jeedom (port TCP `80` HTTP / WebSocket `/smoip`).
  - Option **Veille Réseau (*Network Standby*)** activée dans l'application StreamMagic pour permettre l'allumage à distance.
- **Matériel physiquement testé et validé par l'auteur :**
  - **Amplificateur tout-en-un Cambridge Audio Evo 150**.
- **Autres équipements compatibles (même protocole local StreamMagic / SMOIP) :**
  - Gamme **Evo** : **Evo 75**, **Evo One**.
  - Lecteurs réseau & Préamplis StreamMagic : **CXN**, **CXN (V2)**, **CXN100**, **MXN10**, **AXN10**, **EXN100**, **Edge NQ**, **Azur 851N**.

---

## Fonctionnalités prises en charge

### 1. Contrôles de base de l'amplificateur (type `altDenon`)
- **Alimentation** : `On`, `Off` (veille réseau `NETWORK`), `Basculer Alimentation` (`toggle`), `Etat` (binaire `0`/`1`).
- **Volume** : `Volume` (info `0` à `100 %`), `Volume niveau` (curseur/slider `0` à `100`), `Volume +`, `Volume -`, ainsi que **`Volume maximum`** (`volume_max`) et **`Volume maximum niveau`** (`volume_max_set`) pour définir dynamiquement un plafond de volume par mode de la maison (ex. *Nuit enfant*) avec abaissement automatique immédiat si le volume de l'ampli dépasse ce plafond.
- **Muet (Mute)** : `Etat Muet` (info binaire), `Muet` (bascule), `Muet On`, `Muet Off`.
- **Rafraîchissement** : commande `Rafraîchir` pour interroger immédiatement l'ampli.

### 2. Sélection dynamique des entrées (Sources)
- Découverte automatique des entrées activées et renommées dans l'application StreamMagic via `/smoip/system/sources`.
- Création automatique des entrées par défaut du **Cambridge Audio Evo 150** si l'ampli est hors ligne lors de la création :
  - `TV eARC` (`TV_ARC`)
  - `Analogue 1 (RCA)` (`ANALOGUE1`)
  - `Analogue 2 (XLR Balanced)` (`ANALOGUE2`)
  - `Phono MM` (`PHONO_MM`)
  - `Coaxial (S/PDIF)` (`SPDIF_COAX`)
  - `Optical 1 (TOSLINK)` (`SPDIF_TOSLINK`)
  - `Optical 2 (TOSLINK)` (`SPDIF_TOSLINK2`)
  - `USB Audio` (`USB_AUDIO`)
  - `Bluetooth` (`BLUETOOTH`)
  - `Internet Radio` (`IR`)
  - `Media Player (UPnP)` (`MEDIA_PLAYER`)
  - `AirPlay` (`AIRPLAY`), `Spotify` (`SPOTIFY`), `TIDAL Connect` (`TIDAL`), `Qobuz` (`QOBUZ`), `Chromecast` (`CAST`), `Roon Ready` (`ROON`).
- Informations `Entrée` (nom convivial) et `ID Entrée` (identifiant technique SMOIP).

### 3. Sorties Audio (Spécifique Cambridge Audio Evo 150)
- Informations `Sortie audio` (libellé) et `ID Sortie audio`.
- Commandes d'action dédiées (et synchronisées dynamiquement via `/smoip/zone/audio/output`) :
  - `Sortie : Speaker A` (`output_SPEAKER_A`)
  - `Sortie : Speaker B` (`output_SPEAKER_B`)
  - `Sortie : Speaker A+B` (`output_SPEAKER_A_B`)
  - Toute autre sortie exposée par l'appareil (ex. casque, pré-out, etc.).

### 4. Contrôles multimédias & Métadonnées de lecture
- **Transport** : `Play / Pause`, `Lecture`, `Pause`, `Stop`, `Précédent`, `Suivant`, `Aléatoire` (`Etat Aléatoire`), `Répéter` (`Etat Répéter`).
- **Métadonnées temps réel** :
  - `Statut lecture` (`play`, `pause`, `stop`, `ready`, etc.)
  - `Titre`
  - `Artiste` (ou station radio)
  - `Album`
  - `Pochette` (URL de la jaquette)
  - `Format audio` (ex. `FLAC / 96 kHz / 24bit` ou `AAC / 320 kbps`)

### 5. Presets StreamMagic
- Commande curseur `Rappeler Preset N°` (`1` à `99`).
- Découverte et création automatique d'une commande d'action pour chaque preset enregistré dans l'appareil (`Preset 1 : ...`, `Preset 2 : ...`) via `/smoip/zone/presets`.

### 6. Fonctions Avancées StreamMagic (Écran, Progression Seek, Flux Hi-Res, Audio & Découverte Réseau)
- **Luminosité de l'écran en façade (`/smoip/system/display`)** :
  - Commande info `Luminosité écran` (`bright`, `dim`, `off`) et commandes d'action `Écran Lumineux`, `Écran Tamisé`, `Écran Éteint` et `Basculer Luminosité Écran` (avec bouton rapide directement dans la barre de titre du widget Dashboard).
- **Barre de progression temporelle & Navigation `Seek` (`/smoip/zone/play_state` & `/smoip/zone/play_control`)** :
  - Commandes `Durée morceau` (`s`), `Position lecture` (`s`) et curseur d'action `Aller à la position` (`seek`), intégrés sous forme de barre de progression interactive (`mm:ss / mm:ss`) dans le widget Dashboard.
- **Indicateurs de flux Hi-Res & Verrouillage de signal numérique** :
  - Commandes dédiées `Flux Lossless` (binaire, avec badge ambré `LOSSLESS` sur le widget), `Signal audio détecté` (binaire, détection de signal actif sur TV ARC / Optique / Coax / USB avec badge d'alerte `NO SIGNAL`), `Station radio`, `Codec audio`, `Fréquence échantillonnage` (`Hz`) et `Débit audio` (`kbps`).
- **Réglages Audio & Intégration Hi-Fi (`/smoip/zone/eq` & `/smoip/zone/state`)** :
  - `Volume dB` (`dB`), `Balance G/D` (`-15` à `+15`) et `Réglage Balance G/D`, `État Égaliseur` (`Égaliseur On` / `Égaliseur Off`), `Mode Pré-ampli` (`Mode Pré-ampli On` / `Off`) et `Control Bus` (`Amplificateur`, `Récepteur`, `Désactivé`).
- **Gestion d'énergie avancée (`/smoip/system/power`) & Diagnostic Firmware (`/smoip/system/update`)** :
  - `Mode de veille` (`Veille Réseau (Network)` / `Veille Éco (< 0.5W)`), `Délai extinction auto (APD)` (`Désactivée`, `15 min`, `30 min`, `60 min`), `Version Firmware` et `Mise à jour firmware dispo`.
- **Découverte automatique sur le réseau local (`Scanner le réseau`)** :
  - Bouton **Scanner le réseau** sur la page d'accueil du plugin détectant automatiquement tous les amplificateurs et lecteurs réseau Cambridge Audio présents sur le LAN et créant/mettant à jour les équipements Jeedom.

---

## Configuration

1. Activez le plugin **Cambridge Audio** dans Jeedom.
2. Choisissez dans la configuration du plugin :
   - Le **mode de communication par défaut** (`HTTP local direct` ou `WebSocket temps réel`).
   - La **fréquence d'actualisation HTTP** (`Toutes les minutes`, `Toutes les 5 minutes`, `Toutes les 15 minutes`).
3. Créez un équipement dans **Plugins → Multimédia → Cambridge Audio**, renseignez l'**Adresse IP** locale de votre **Evo 150** et sauvegardez.
4. Cliquez sur **Synchroniser Entrées / Sorties / Presets** à tout moment si vous renommez vos entrées ou ajoutez des presets dans l'application StreamMagic.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans vos scénarios Jeedom, chaque commande s'appelle via la syntaxe `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** : utilisables comme **déclencheurs** d'un scénario ou dans les conditions **`SI`** (ex. `#[Salon][Cambridge Evo 150][Etat]# == 1 && #[Salon][Cambridge Evo 150][Signal audio détecté]# == 0`).
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** avec leur paramètre `#slider#` pour les commandes à curseur (volume, plafond dynamique, balance, recherche temporelle `seek`, rappel de preset par numéro).
- **Bridage acoustique par mode (Jour / Nuit)** : appelez `#[Objet][Équipement][Volume maximum niveau]#` (`volume_max_set`, masquée par défaut) dans vos scénarios de passage en mode *Nuit* (ex. `#slider# = 35`) et *Jour* (`#slider# = 100`). Si le volume courant de l'amplificateur dépasse ce seuil (ou est monté manuellement via la molette concentrique, la télécommande IR ou Spotify/TIDAL Connect), il est automatiquement ramené au plafond actif.

### 1. Commandes Communes : Tous Lecteurs Réseau & Amplificateurs StreamMagic (*Evo 150/75/One, CXN/CXNv2/CXN100, MXN10, AXN10, EXN100, Edge NQ, 851N*)

#### Alimentation, Gestion d'Énergie (Veille / APD), Écran Façade & Firmware

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Etat** | `power_state` | `info / binary` | `1` lorsque l'appareil est allumé, `0` lorsqu'il est en veille réseau ou veille éco. |
| **On** | `on` | `action / other` | Allume l'appareil (nécessite la *Veille Réseau / Network Standby* activée). |
| **Off** | `off` | `action / other` | Met l'appareil en veille réseau (`NETWORK`), prêt à être rallumé par Jeedom. |
| **Basculer Alimentation** | `power_toggle` | `action / other` | Alterne entre l'état allumé et la mise en veille (masquée par défaut). |
| **Rafraîchir** | `refresh` | `action / other` | Interroge immédiatement l'API locale `/smoip/...` pour rafraîchir toutes les commandes. |
| **Mode de veille** | `power_mode` | `info / string` | Mode de veille configuré sur l'appareil (`NETWORK` ou `ECO`). |
| **Veille Réseau (Network)** | `power_mode_network` | `action / other` | Active le mode veille réseau permettant le réveil IP/WebSocket et StreamMagic. |
| **Veille Éco (< 0.5W)** | `power_mode_eco` | `action / other` | Bascule en veille basse consommation `< 0.5 W` (attention : désactive l'allumage réseau tant que l'appareil est éteint). |
| **Délai extinction auto (APD)** | `auto_power_down` | `info / numeric` | Délai d'extinction automatique en cas d'inactivité en `min` (`0` = désactivé, `15`, `30`, `60`). |
| **Extinction auto Désactivée** / **15 min** / **30 min** / **60 min** | `apd_off` / `apd_15m` / `apd_30m` / `apd_60m` | `action / other` | Configure le délai *Auto Power Down (APD)* à `0`, `15`, `30` ou `60 minutes`. |
| **Luminosité écran** | `display_brightness` | `info / string` | Intensité actuelle de l'écran couleur en façade (`bright`, `dim`, `off`). |
| **Écran Lumineux** / **Écran Tamisé** / **Écran Éteint** | `display_bright` / `display_dim` / `display_off` | `action / other` | Règle directement l'écran en façade (idéal pour éteindre l'afficheur pendant une projection cinéma). |
| **Basculer Luminosité Écran** | `display_cycle` | `action / other` | Fait défiler cycliquement l'intensité de l'écran (`bright` → `dim` → `off` → `bright`). |
| **Version Firmware** | `firmware_version` | `info / string` | Version logicielle StreamMagic installée sur l'appareil. |
| **Mise à jour firmware dispo** | `update_available` | `info / binary` | `1` lorsqu'une mise à jour firmware Cambridge Audio est disponible, `0` si l'appareil est à jour. |

#### Volume (`%` et `dB`), Plafond Dynamique & Sourdine

*(Sur les lecteurs réseau purs fonctionnant à niveau de sortie fixe vers un amplificateur externe, activez le **Mode Pré-ampli** pour débloquer le contrôle de volume numérique StreamMagic).*

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Volume** | `volume` | `info / numeric` | Niveau de volume courant en `%` (`0` à `100 %`). |
| **Volume dB** | `volume_db` | `info / numeric` | Atténuation acoustique équivalente en `dB` lorsqu'elle est exposée par l'appareil. |
| **Volume maximum** | `volume_max` | `info / numeric` | Plafond dynamique de volume actif en `%` (`0` à `100 %`, initialisé à `100`, masquée par défaut). |
| **Volume niveau** | `volume_set` | `action / slider` | Règle le volume en `%` (`#slider#` de `0` à `100`, automatiquement plafonné à `volume_max`). |
| **Volume maximum niveau** | `volume_max_set` | `action / slider` | Modifie le plafond dynamique (`#slider#` de `0` à `100`, masquée par défaut) et abaisse immédiatement le volume actif s'il dépasse ce seuil. |
| **Volume +** / **Volume -** | `volume_up` / `volume_down` | `action / other` | Incrémente ou décrémente le volume par pas de `1 %` (compatible *Control Bus* ; `Volume +` est bloqué à `volume_max`). |
| **Etat Muet** | `mute_state` | `info / binary` | `1` lorsque la sourdine est engagée, `0` lorsque le son est actif. |
| **Muet** | `mute` | `action / other` | Bascule la sourdine (*Mute Toggle*). |
| **Muet On** / **Muet Off** | `mute_on` / `mute_off` | `action / other` | Active ou désactive explicitement la sourdine (masquées par défaut, recommandées dans les scénarios). |

#### Entrées (Sources Dynamiques), Presets StreamMagic, Transport & Métadonnées Hi-Res

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Entrée** / **ID Entrée** | `input` / `input_id` | `info / string` | Nom personnalisé de la source active (ex. `TV ARC`, `Qobuz`, `Phono (MM)`) et identifiant SMOIP brut (`ARC`, `QOBUZ`, `PHONO`...). |
| **`<Nom de l'entrée>`** *(dynamique)* | `source_<ID>` | `action / other` | Une commande est créée automatiquement pour chaque entrée activée/renommée sur l'appareil (ex. `source_ARC`, `source_SPDIF_COAX`, `source_SPDIF_TOSLINK`, `source_SPDIF_TOSLINK2`, `source_USB_AUDIO`, `source_ANALOGUE1`, `source_ANALOGUE2`, `source_PHONO`, `source_BLUETOOTH`, `source_AIRPLAY`, `source_CAST`, `source_SPOTIFY`, `source_TIDAL`, `source_QOBUZ`, `source_IR`, `source_MEDIA_PLAYER`, `source_ROON`). |
| **Rappeler Preset N°** | `preset_recall` | `action / slider` | Lance directement le Preset StreamMagic numéro `#slider#` (`1` à `99`, webradios, playlists ou favoris). |
| **Preset `<N>` - `<Nom>`** *(dynamique)* | `preset_<N>` | `action / other` | Une commande dédiée est générée pour chaque preset enregistré dans l'appareil (`preset_1`, `preset_2`...). |
| **Statut lecture** | `play_state` | `info / string` | État du lecteur réseau (`play`, `pause`, `stop`, `ready`, `connecting`, `no_signal`). |
| **Titre** / **Artiste** / **Album** | `title` / `artist` / `album` | `info / string` | Métadonnées temps réel de la piste ou de l'émission diffusée. |
| **Station radio** | `station` | `info / string` | Nom de la station lors de l'écoute d'une radio Internet. |
| **Pochette** | `art_url` | `info / string` | URL de la jaquette d'album ou du logo de station haute résolution. |
| **Format audio** | `audio_format` | `info / string` | Chaîne synthétique du flux audio (ex. `FLAC 96 kHz / 24 bit`). |
| **Codec audio** / **Fréquence échantillonnage** / **Débit audio** | `codec` / `sample_rate` / `bitrate` | `info / string` / `numeric` (`Hz`) / `numeric` (`kbps`) | Détails techniques unitaires du flux numérique décodé. |
| **Flux Lossless** | `lossless` | `info / binary` | `1` lorsque le flux lu est sans perte (`FLAC`, `ALAC`, `WAV`, `AIFF`, `PCM`, `DSD`), `0` sinon. |
| **Signal audio détecté** | `signal` | `info / binary` | `1` lorsqu'un signal numérique actif est verrouillé sur l'entrée (`TV ARC`, `Optique`, `Coax`, `USB`), `0` en l'absence de signal. |
| **Durée morceau** / **Position lecture** | `duration` / `position` | `info / numeric` | Durée totale et position courante de lecture en secondes (`s`). |
| **Aller à la position** | `seek` | `action / slider` | Déplace la tête de lecture à la seconde `#slider#` (`0` à `7200 s`). |
| **Etat Aléatoire** / **Etat Répéter** | `shuffle_state` / `repeat_state` | `info / string` | Mode aléatoire (`off` / `all`) et répétition (`off` / `all` / `one`). |
| **Play / Pause** | `play_pause` | `action / other` | Bascule entre lecture et pause. |
| **Lecture** / **Pause** / **Stop** | `play` / `pause` / `stop` | `action / other` | Commandes explicites de lecture, pause et arrêt. |
| **Précédent** / **Suivant** | `previous` / `next` | `action / other` | Piste précédente ou suivante. |
| **Aléatoire** / **Répéter** | `shuffle_toggle` / `repeat_toggle` | `action / other` | Bascule le mode aléatoire ou la répétition sur la file de lecture active. |

### 2. Amplificateurs Intégrés, Borniers d'Enceintes & Mode Pré-ampli (*Evo 150 / Evo 75, Edge NQ, CXN100 / EXN100*)

Ces commandes pilotent la commutation physique des borniers d'enceintes (gamme **Evo 150**), l'égalisation/balance interne, le **Mode Pré-ampli** des streamers et la liaison **Control Bus** :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Sortie audio** / **ID Sortie audio** | `audio_output` / `audio_output_id` | `info / string` | Libellé et identifiant technique SMOIP de la sortie active (ex. `Enceintes A` / `SPEAKER_A`, `Enceintes B` / `SPEAKER_B`, `Enceintes A+B` / `SPEAKER_A_B`, casque...). |
| **`<Nom de la sortie>`** *(dynamique)* | `output_<ID>` | `action / other` | Commandes synchronisées depuis `/smoip/zone/audio/output` pour basculer physiquement les borniers (par défaut sur Evo 150 : **Enceintes A** `output_SPEAKER_A`, **Enceintes B** `output_SPEAKER_B`, **Enceintes A+B** `output_SPEAKER_A_B`). |
| **Balance G/D** / **Réglage Balance G/D** | `balance` / `balance_set` | `info / numeric` / `action / slider` | Balance gauche/droite actuelle et réglage `#slider#` de `-15` (gauche) à `+15` (droite), `0` centré. |
| **État Égaliseur** / **Égaliseur On** / **Égaliseur Off** | `eq_state` / `eq_on` / `eq_off` | `info / binary` / `action / other` | État (`0`/`1`) et activation/désactivation du traitement d'égalisation interne de la zone. |
| **Mode Pré-ampli** / **Mode Pré-ampli On** / **Mode Pré-ampli Off** | `pre_amp_mode` / `pre_amp_on` / `pre_amp_off` | `info / binary` / `action / other` | État (`0`/`1`) et activation/coupure du contrôle de volume numérique pré-amplificateur sur les lecteurs réseau StreamMagic (`CXN`, `EXN100`, `851N`). |
| **Control Bus** | `cbus` | `info / string` | Mode courant de la liaison RCA *Control Bus* (`amplifier`, `receiver`, `off`) pour piloter un amplificateur Cambridge CXA/EXA/Edge associé. |
| **Control Bus Amplificateur** / **Récepteur** / **Désactivé** | `cbus_amplifier` / `cbus_receiver` / `cbus_off` | `action / other` | Configure le rôle *Control Bus* de l'appareil. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Ambiance Audiophile « Salon de Lecture & Vinyle »
- **Déclencheur** : Allumage du lecteur réseau StreamMagic ou passage en mode détente.
- **Action & Synergie** : Sélection de la source Hi-Res, ajustement de la lumière en blanc chaud et mise en mode Art du téléviseur.
- **Plugins complémentaires associés** :
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : tamisage chaleureux à 2200K.
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : occultation des brise-soleil orientables.
  - [Alt Frame & Smart TV (Samsung)](https://alt-erre.github.io/jeedom-docs/altSamsungTv/) : affichage de tableau apaisant.

### 2. Multiroom Hybride Haute-Fidélité & Fête
- **Déclencheur** : Soirée festive ou réception d'invités.
- **Action & Synergie** : Diffusion synchronisée entre le système haute-fidélité Cambridge du salon et les satellites extérieurs.
- **Plugins complémentaires associés** :
  - [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) : groupement multiroom simultané.
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) : synchronisation des enceintes sans fil.

### 3. Mise en Veille Nocturne Centralisée
- **Déclencheur** : Verrouillage nocturne du domicile ou extinction générale.
- **Action & Synergie** : Extinction propre du lecteur réseau lors du verrouillage de la maison.
- **Plugins complémentaires associés** :
  - [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) : déclencheur de fermeture nocturne.
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : sécurisation des baies vitrées.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 4.3 et 4.8) :

- **Fonctionnement 100 % local (Zéro Cloud)** : Le plugin communique exclusivement sur votre réseau local (LAN) avec votre amplificateur ou lecteur réseau Cambridge Audio via le protocole local `StreamMagic / SMOIP` (`http://<ip>:80/smoip` et `ws://<ip>:80/smoip`). Aucun compte utilisateur, mot de passe ou serveur externe n'est utilisé.
- **Données stockées** : Seuls l'adresse IP locale, le nom des entrées/sorties et les presets de l'appareil sont enregistrés dans la base de données locale de votre box Jeedom, et uniquement pendant la durée d'existence de l'équipement. La configuration transmise au démon local utilise un fichier temporaire à accès restreint (`chmod 0600`).
- **Mesures de sécurité réseau** :
  - Le socket interne du démon Python écoute exclusivement en local (`127.0.0.1`, port `55088` par défaut) et exige la clé API interne Jeedom du plugin.
  - Le protocole local SMOIP de Cambridge Audio ne comportant pas d'authentification native sur le LAN, il est recommandé d'utiliser ce plugin sur un réseau domestique privé et protégé (WPA2/WPA3 ou VLAN domotique/multimédia dédié) et de ne jamais exposer le port `80` de l'amplificateur sur Internet.

---

## Auteur & Licence

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Copyright** : © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Cambridge Audio).
- **Licence** : Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.


