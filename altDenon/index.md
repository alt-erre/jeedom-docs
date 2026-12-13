# Plugin Jeedom - Alt AVR Control (Denon / Marantz) (`altDenon`)

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés  
**Catégorie :** Multimédia / Home-Cinéma  

---

## Présentation

Le plugin **Alt Denon (`altDenon`)** permet de piloter et superviser **100 % en local** (sans aucun cloud) les amplificateurs Home-Cinéma et Hi-Fi **Denon** et **Marantz**, avec une prise en charge intégrale du vaisseau amiral 13.2 canaux **Denon AVC-X8500HA** ainsi que de l'ensemble des gammes modernes et historiques :

- **Vaisseaux amiraux Denon 13.2ch / 15.4ch (8K HDMI 2.1) :** **Denon AVC-X8500HA**, **AVC-X8500H**, **AVC-A1H**, **AVC-A110**
- **Série Denon AVC-X / AVR-X :** **AVC-X6800H**, **AVC-X6700H**, **AVC-X4800H**, **AVC-X4700H**, **AVC-X3800H**, **AVC-X3700H**, **AVR-X2800H**, **AVR-X1800H** et générations précédentes (`X1000` à `X7200WA`)
- **Série Denon S & Amplis HEOS :** **AVR-S970H**, **AVR-S770H**, **AVR-S670H**, **DRA-800H**, **DRA-900H**, **PMA-900HNE**, **HEOS Amp / Link**
- **Amplificateurs Marantz compatibles :** **Cinema 30 / 40 / 50 / 60 / 70s**, **AV 10**, **SR8015 / SR7015 / SR6015 / SR5015**

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Architecture hybride triple protocole 100 % locale** : push TCP temps réel bidirectionnel (port `23`, latence `< 50 ms`) via hub mutualisé `DenonHostHub`, combiné à l'API HTTP XML locale (port `8080`/`80`) et au protocole HEOS CLI (port `1255`).
- **Supervision multi-zones indépendante (Main, Zone 2, Zone 3)** : scission possible en équipements Jeedom distincts par pièce avec partage transparent d'un socket réseau unique.
- **Calibrage acoustique de pointe Audyssey MultEQ XT32 en direct** : réglage natif des courbes de référence, Dynamic EQ, Dynamic Volume, Audyssey LFC et Dialog Enhancer sans passer par l'OSD.
- **Bascule vidéo HDMI Dual Monitor** : commutation immédiate entre téléviseur (Monitor 1) et vidéoprojecteur Home-Cinéma (Monitor 2).
- **Protection acoustique active (`volume_max_set`)** : plafonnement dynamique du volume par zone et par mode, avec abaissement automatique en cas de hausse manuelle (télécommande IR, molette façade ou eARC).

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis réseau :**
  - Amplificateur connecté au même réseau local (LAN/Wi-Fi) que Jeedom (ports locaux TCP `23` AVR Control, HTTP `80`/`8080` et TCP `1255` HEOS CLI).
  - Dans le menu de l'amplificateur (*Réseau → Contrôle réseau*), régler l'option sur **« Toujours activé » (*Always On*)** pour permettre l'allumage à distance.
- **Matériel physiquement testé et validé par l'auteur :**
  - **Amplificateur Home-Cinéma 13.2 canaux Denon AVC-X8500HA**.
- **Autres équipements compatibles (même protocole Denon AVR Control / HEOS) :**
  - Ensemble des amplificateurs réseau **Denon** (`AVC-A1H`, `AVC-A110`, `AVC-X8500H`, `AVC-X6800H` à `AVR-X1800H`, générations `X1000` à `X7200WA`, séries `AVR-S`, `DRA`, `PMA`) et **Marantz** (`AV 10`, `Cinema 30` à `70s`, `SR5015` à `SR8015`).

---

## Architecture Tri-Protocole Locale (Spécial Denon AVC-X8500HA)

1. **Protocole Temps Réel Denon AVR Control (TCP Port `23` - Push `< 50 ms`) :**
   - Maintient une connexion TCP persistante avec l'amplificateur via un **Hub IP mutualisé (`DenonHostHub`)** : même si plusieurs équipements Jeedom (*Main Zone*, *Zone 2*, *Zone 3*) partagent la même adresse IP, une seule connexion TCP `23` est ouverte vers l'ampli.
   - Remonte **instantanément** chaque changement de volume (molette physique, télécommande IR, HDMI CEC/eARC), de sourdine, d'entrée, de mode surround, de sortie HDMI ou de réglage Audyssey sans attendre un cycle cron.
2. **API HTTP XML `AppCommand.xml` & `formiPhoneAppDirect.xml` (Port `8080` HEOS & Port `80` Legacy) :**
   - Découverte automatique en 1 clic des **entrées renommées** (`GetRenameSource`) et du **filtre des entrées activées/masquées** (`GetDeletedSource`), y compris l'entrée dédiée **`8K`** du **Denon AVC-X8500HA**.
   - Assure un **Mode HTTP local direct (sans démon)** ou un **repli automatique (fallback)** si le démon Python est arrêté.
3. **Protocole HEOS CLI (TCP Port `1255`) :**
   - Détection automatique du modèle exact (ex. `Denon AVC-X8500HA`), du nom réseau et de la version de firmware.
   - Remontée en temps réel des **métadonnées de lecture musicale** (`Titre`, `Artiste`, `Album`, `URL de la pochette`, `Statut Play/Pause/Stop`) lors de l'écoute sur `HEOS Music / NET` (Spotify, TIDAL, Qobuz, AirPlay, TuneIn, DLNA, USB).
   - Découverte et lancement direct des **Favoris HEOS**.

---

## Fonctionnalités prises en charge

### 1. Alimentation, Volume Haute Précision (dB & %) et Sourdine
- **Alimentation :** `On`, `Off`, `Basculer Alimentation`, `Etat` (zone) et `Alimentation Générale`.
- **Double échelle de Volume synchronisée :**
  - **Échelle relative en dB** (`-80.0 dB` à `+18.0 dB` au pas de `0.5 dB` supporté par l'AVC-X8500HA).
  - **Échelle absolue** (`0` à `98`), avec commandes `Volume +`, `Volume -`, `Muet`, `Muet On`, `Muet Off`.
  - **Plafonnement dynamique du volume par mode (`Volume maximum` / `Volume maximum niveau`)** : commandes `volume_max` et `volume_max_set` permettant de définir un plafond de volume selon le mode de la maison (ex. *Nuit enfant*), avec bridage visuel du curseur sur le widget et **abaissement automatique immédiat** si le volume de l'ampli dépasse ce plafond.

### 2. Entrées (Sources) Dynamiques & Entrée `8K`
- Synchronisation automatique des entrées actives et de leurs noms personnalisés dans l'ampli (`CBL/SAT`, `DVD`, `Blu-ray`, `Game`, **`8K`**, `Media Player`, `TV Audio`, `AUX1`, `AUX2`, `CD`, `Phono`, `Tuner`, `HEOS Music`, `Bluetooth`, `iPod/USB`).

### 3. Sorties Vidéo HDMI Dual Monitor (Association TV + Vidéoprojecteur JVC)
- Sélection directe et retour d'état de la sortie HDMI active :
  - **`Sortie HDMI : Monitor 1 (TV)`** (`VSMONI1`)
  - **`Sortie HDMI : Monitor 2 (Projecteur)`** (`VSMONI2` - idéal pour basculer vers un vidéoprojecteur Home-Cinéma tel que le **JVC DLA-NZ9**)
  - **`Sortie HDMI : Auto (Dual)`** (`VSMONIAUTO`)
- Sélection de la sortie Audio HDMI (`Ampli` vs `TV`).

### 4. Modes Surround 13.2ch & Calibrage Audyssey MultEQ XT32
- **Modes Audio / Surround :** `Movie`, `Music`, `Game`, `Direct`, `Pure Direct`, `Stereo`, `Auto`, `Dolby Atmos / Surround`, `DTS:X Pro / Neural:X`, `Auro-3D`, `Auro-2D Surround`, `Multi Ch Stereo`, `Virtual`.
- **Calibrage Audyssey MultEQ XT32 :** `Reference (Audyssey)`, `L/R Bypass`, `Flat`, `Off`.
- **Traitements dynamiques :** `Dynamic EQ` (`On`/`Off`/`Toggle`), `Dynamic Volume` (`Off`, `Light`, `Medium`, `Heavy`), `Audyssey LFC` (`On`/`Off`/`Toggle`), `Dialog Enhancer` (`Off`, `Low`, `Medium`, `High`).
- **Mémoires d'enceintes :** Bascule rapide entre **`Speaker Preset 1`** et **`Speaker Preset 2`** (`SPPR 1` / `SPPR 2`) et réglage des niveaux **Canal Central** (`-12` à `+12 dB`) et **Subwoofer** (`-12` à `+12 dB`).

### 5. Quick Select 1 à 4, Multi-Zones (Zone 2 & Zone 3), Mode ECO & Télécommande OSD
- **Quick Select :** Rappel direct et retour d'état des 4 mémoires `Quick Select 1 à 4` (`MSQUICK1..4`).
- **Multi-Zones flexible (Intégré ou Dissocié en équipements distincts) :**
  - **Mode intégré** : pilotage rapide de `Zone 2` et `Zone 3` directement depuis le tiroir de l'équipement `Zone Principale (MAIN)`.
  - **Mode dissocié en 1 clic (`Dissocier les zones (Z2 / Z3)`)** : possibilité de scinder un même amplificateur physique en **2 ou 3 équipements Jeedom indépendants** (`Main Zone`, `Zone 2`, `Zone 3`), chacun affectable à une pièce différente (*Salon*, *Terrasse*, *Chambre*), doté de son propre widget dédié, de son propre plafond de volume (`volume_max`) et de ses sources personnalisées, tout en **partageant une unique connexion TCP `23` / HEOS `1255`** dans le démon (`DenonHostHub`).
- **Mode ECO & Veille :** Sélection `Auto / On / Off` et minuterie de veille (`Sleep Timer` `0` à `120 min`).
- **Télécommande OSD intégrée :** Pavé directionnel `Haut`, `Bas`, `Gauche`, `Droite`, `OK / Entrée`, `Menu Setup`, `Retour`, `Info OSD`, `Option`.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans vos scénarios Jeedom, chaque commande s'appelle via la syntaxe `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** : utilisables comme **déclencheurs** d'un scénario ou dans les conditions **`SI`** (ex. `#[Salon][Denon AVC-X8500HA][Etat]# == 1 && #[Salon][Denon AVC-X8500HA][Entrée]# == "Blu-ray"`).
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** avec leurs paramètres éventuels : curseur (`#slider#`), liste déroulante (`#select#`) ou champ `#message#` / `#title#`.
- **Bridage acoustique par mode (Jour / Nuit)** : sur l'échelle absolue Denon/Marantz (`0` à `98`, où `80` correspond à la référence `0.0 dB` et `50` à `-30.0 dB`), appelez `#[Objet][Équipement][Volume maximum niveau]#` (`volume_max_set`, masquée par défaut) pour abaisser le plafond en soirée (ex. `#slider# = 55` soit `-25.0 dB`) et le remonter en journée (`#slider# = 80` ou `98`). Si le volume actif de la zone dépasse ce seuil (ou est poussé via la télécommande IR, la molette physique ou HDMI CEC/eARC), le plugin le ramène immédiatement au plafond actif.

Les commandes disponibles dépendent du **rôle de zone** configuré sur l'équipement Jeedom : **Zone Principale (`Main Zone`)** ou **Zones Secondaires (`Zone 2` & `Zone 3`)**.

### 1. Commandes Communes à Tout Équipement Zone (`Main Zone`, `Zone 2` dissociée & `Zone 3` dissociée)

Ces commandes existent à l'identique sur l'équipement **Zone Principale (`MAIN`)** ainsi que sur chaque équipement **Zone Secondaire (`ZONE2` / `ZONE3`)** créé via le bouton *Dissocier les zones (Z2 / Z3)* (l'ordre envoyé cible automatiquement `ZM`/`MV`/`MU`/`SI` en Main Zone, `Z2` en Zone 2 et `Z3` en Zone 3) :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **En ligne** | `online` | `info / binary` | `1` lorsque l'amplificateur est joignable sur le LAN, `0` sinon. |
| **Alimentation Générale** | `global_power_state` | `info / binary` | `1` si au moins une zone de l'amplificateur (`PWON`) est allumée, `0` en veille complète (`PWSTANDBY`). |
| **Etat** | `power_state` | `info / binary` | `1` si **cette zone** est allumée (`ZMON` / `Z2ON` / `Z3ON`), `0` si cette zone est éteinte. |
| **On** / **Off** | `on` / `off` | `action / other` | Allume ou éteint uniquement la zone portée par l'équipement. |
| **Basculer Alimentation** | `power_toggle` | `action / other` | Inverse l'état d'alimentation de la zone (masquée par défaut). |
| **Rafraîchir** | `refresh` | `action / other` | Force la lecture immédiate de l'état de l'amplificateur. |
| **Volume** | `volume` | `info / numeric` | Volume absolu Denon/Marantz de la zone (`0` à `98`, au pas de `0.5` sur `Main Zone` et `1` sur `Zone 2 / 3`). |
| **Volume (dB)** | `volume_db` | `info / numeric` | Volume relatif affiché en `dB` (`-80.0 dB` à `+18.0 dB`, où `0.0 dB` = `80`). |
| **Volume maximum** | `volume_max` | `info / numeric` | Plafond dynamique actif sur cette zone (`0` à `98`, initialisé à `98`, masquée par défaut). |
| **Volume niveau** | `volume_set` | `action / slider` | Règle le volume sur l'échelle absolue (`#slider#` de `0` à `98`, automatiquement plafonné à `volume_max`). |
| **Volume (dB) niveau** | `volume_db_set` | `action / slider` | Règle directement le volume en décibels relatifs (`#slider#` de `-80` à `+18 dB`, automatiquement bridé à l'équivalent en dB de `volume_max`). |
| **Volume maximum niveau** | `volume_max_set` | `action / slider` | Définit le plafond dynamique de la zone sur l'échelle `0` à `98` (`#slider#`, masquée par défaut) et abaisse immédiatement le volume actif s'il dépasse ce seuil. |
| **Volume +** / **Volume -** | `volume_up` / `volume_down` | `action / other` | Monte ou baisse le volume d'un cran (`0.5 dB` en Main Zone ; `Volume +` bloqué à `volume_max`). |
| **Etat Muet** / **Muet** | `mute_state` / `mute` | `info / binary` / `action / other` | État (`0`/`1`) et bascule de la sourdine de la zone. |
| **Muet On** / **Muet Off** | `mute_on` / `mute_off` | `action / other` | Active ou coupe explicitement la sourdine de la zone (masquées par défaut). |
| **Entrée** / **ID Entrée** | `input` / `input_id` | `info / string` | Nom personnalisé dans l'ampli (ex. `Apple TV`, `PS5`, `HEOS Music`) et code technique Denon (`MPLAY`, `8K`, `SAT/CBL`, `BD`, `GAME`, `TV`, `NET`...). |
| **Entrée : `<Nom>`** *(dynamique)* | `source_<CODE>` | `action / other` | Une commande est créée automatiquement pour chaque entrée active/renommée découverte via `AppCommand.xml` (ex. `source_SAT_CBL`, `source_DVD`, `source_BD`, `source_GAME`, `source_8K`, `source_MPLAY`, `source_TV`, `source_AUX1`, `source_AUX2`, `source_CD`, `source_PHONO`, `source_TUNER`, `source_NET`, `source_BT`, `source_USB_IPOD`). |
| **Quick Select actif** | `quick_select_state` | `info / numeric` | Numéro de la mémoire Quick Select active sur la zone (`1` à `4`, ou `0`). |
| **Quick Select 1** à **Quick Select 4** | `quick_select_1`, `quick_select_2`, `quick_select_3`, `quick_select_4` | `action / other` | Rappelle instantanément la mémoire `Quick Select 1..4` de la zone (`MSQUICK1..4` / `Z2QUICK1..4` / `Z3QUICK1..4`). |
| **Statut lecture** | `play_state` | `info / string` | État du lecteur réseau HEOS intégré (`play`, `pause`, `stop`). |
| **Titre** / **Artiste** / **Album** | `title` / `artist` / `album` | `info / string` | Métadonnées temps réel HEOS (`Spotify`, `TIDAL`, `Qobuz`, `TuneIn`, `AirPlay`, `USB/DLNA`). |
| **Pochette** / **Format audio** | `art_url` / `audio_format` | `info / string` | URL de la jaquette en cours et format/flux audio actif. |
| **Play / Pause** / **Lecture** / **Pause** / **Stop** | `play_pause` / `play` / `pause` / `stop` | `action / other` | Contrôles de lecture du lecteur réseau HEOS intégré. |
| **Précédent** / **Suivant** | `previous` / `next` | `action / other` | Piste précédente ou suivante sur le lecteur HEOS. |
| **Rappeler Favori HEOS N°** | `preset_recall` | `action / slider` | Lance le Favori HEOS numéro `#slider#` (`1` à `99`). |
| **Favori `<N>` : `<Nom>`** *(dynamique)* | `preset_<N>` | `action / other` | Une commande dédiée est créée pour chaque Favori HEOS découvert sur le port `1255` (`preset_1`, `preset_2`...). |
| **Commande brute Denon AVR** | `raw_avr_command` | `action / message` | `#message#` (ou `#title#`) : envoie n'importe quel code protocole ASCII officiel Denon/Marantz (ex. `PSSWR ON`, `VSSC AUTO`, `MN Dimmer`, masquée par défaut). |

### 2. Commandes Exclusives à la Zone Principale (`Main Zone`)

Ces commandes Home-Cinéma, HDMI, Audyssey et OSD ne sont créées que sur l'équipement **`Main Zone`** :

#### Modes Sonores Surround (jusqu'à 13.2ch / 15.4ch) & Sorties Vidéo HDMI Dual Monitor

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Mode Audio** | `sound_mode` | `info / string` | Mode de décodage ou d'ambiance sonore actuellement engagé sur l'amplificateur. |
| **Choisir Mode Audio** | `sound_mode_select` | `action / select` | `#select#` : `MOVIE`, `MUSIC`, `GAME`, `DIRECT`, `PURE DIRECT`, `STEREO`, `AUTO`, `DOLBY DIGITAL` (*Dolby Atmos / Surround*), `DTS SURROUND` (*DTS:X Pro / Neural:X*), `AURO3D`, `AURO2DSURR`, `MCH STEREO`, `VIRTUAL`. |
| **Mode : Movie / Music / Game / Direct / Pure Direct / Stereo / Auto / Dolby Atmos / DTS:X / Auro-3D / Auro-2D / Multi Ch Stereo / Virtual** | `ms_movie`, `ms_music`, `ms_game`, `ms_direct`, `ms_pure_direct`, `ms_stereo`, `ms_auto`, `ms_dolby`, `ms_dts`, `ms_auro3d`, `ms_auro2d`, `ms_mch_stereo`, `ms_virtual` | `action / other` | Actions directes unitaires (masquées par défaut) pour basculer sur un mode surround précis sans liste déroulante. |
| **Sortie HDMI** | `hdmi_output` | `info / string` | Sortie vidéo HDMI active (`Auto (Dual Monitor 1+2)`, `Monitor 1 (TV eARC)`, `Monitor 2 (Projecteur)`). |
| **Choisir Sortie HDMI** | `hdmi_output_select` | `action / select` | `#select#` : `MONIAUTO` (Dual), `MONI1` (TV) ou `MONI2` (Vidéoprojecteur). |
| **Sortie HDMI : Auto (Dual)** / **Monitor 1 (TV)** / **Monitor 2 (Projecteur)** | `hdmi_moniauto` / `hdmi_moni1` / `hdmi_moni2` | `action / other` | Commutation directe des sorties HDMI Monitor 1 (TV) et Monitor 2 (Projecteur Home-Cinéma). |
| **Audio HDMI** / **Audio HDMI : Ampli** / **Audio HDMI : TV** | `hdmi_audio` / `hdmi_audio_amp` / `hdmi_audio_tv` | `info / string` / `action / other` | État et sélection du routage audio HDMI vers les enceintes de l'amplificateur (`AMP`) ou les haut-parleurs du téléviseur (`TV`). |

#### Calibrage Audyssey MultEQ XT32, Niveaux Canaux, Mode ECO, Veille & OSD

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Audyssey MultEQ XT32** | `audyssey_mode` | `info / string` | Courbe de correction acoustique active (`Reference (Audyssey)`, `L/R Bypass`, `Flat`, `Off`). |
| **Choisir Audyssey MultEQ** | `audyssey_select` | `action / select` | `#select#` : `AUDYSSEY` (Reference), `BYP.LR` (L/R Bypass), `FLAT` ou `OFF` (actions directes `audyssey_ref`, `audyssey_byp`, `audyssey_flat`, `audyssey_off` également disponibles). |
| **Etat Dynamic EQ** / **Dynamic EQ (Bascule)** | `dynamic_eq_state` / `dynamic_eq_toggle` | `info / binary` / `action / other` | Compensation physiologique *Audyssey Dynamic EQ* (`Dynamic EQ : On` / `dynamic_eq_on` et `Dynamic EQ : Off` / `dynamic_eq_off` disponibles). |
| **Dynamic Volume** / **Choisir Dynamic Volume** | `dynamic_volume` / `dynamic_vol_select` | `info / string` / `action / select` | Compression dynamique nocturne : `#select#` parmi `OFF` (Désactivé), `LIT` (Light), `MED` (Medium), `HEV` (Heavy / Nuit). |
| **Etat Audyssey LFC** / **Audyssey LFC (Bascule)** | `audyssey_lfc_state` / `audyssey_lfc_toggle` | `info / binary` / `action / other` | Confinement des basses fréquences *Low Frequency Containment* pour éviter la transmission à travers les murs la nuit (`audyssey_lfc_on` et `audyssey_lfc_off` disponibles). |
| **Dialog Enhancer** / **Choisir Dialog Enhancer** | `dialog_enhancer` / `dialog_enhancer_select` | `info / string` / `action / select` | Clarté des dialogues vocaux : `#select#` parmi `OFF`, `LOW` (Bas), `MED` (Moyen), `HIGH` (Haut). |
| **Speaker Preset** / **Speaker Preset 1** / **Speaker Preset 2** | `speaker_preset` / `speaker_preset_1` / `speaker_preset_2` | `info / numeric` / `action / other` | Configuration d'enceintes active (`1` ou `2`) et bascule directe entre deux profils de calibration Audyssey (`Basculer Speaker Preset` / `speaker_preset_toggle` également disponible). |
| **Niveau Canal Central** / **Régler Niveau Central (dB)** | `center_level_db` / `center_level_set` | `info / numeric` / `action / slider` | Gain de l'enceinte centrale en `dB` et réglage `#slider#` de `-12` à `+12 dB` (pas de `0.5 dB`). |
| **Niveau Subwoofer 1** / **Régler Niveau Subwoofer 1 (dB)** | `subwoofer_level_db` / `subwoofer_level_set` | `info / numeric` / `action / slider` | Gain du caisson de basses N°1 en `dB` et réglage `#slider#` de `-12` à `+12 dB`. |
| **Niveau Subwoofer 2** / **Régler Niveau Subwoofer 2 (dB)** | `subwoofer2_level_db` / `subwoofer2_level_set` | `info / numeric` / `action / slider` | Gain indépendant du caisson de basses N°2 en `dB` (sur amplificateurs `.2` / `.4` tels que l'AVC-X8500HA/A1H) de `-12` à `+12 dB`. |
| **Mode ECO** / **Choisir Mode ECO** | `eco_mode` / `eco_select` | `info / string` / `action / select` | Gestion énergétique des étages de puissance : `#select#` parmi `AUTO`, `ON` (Forcé) ou `OFF` (Pleine puissance ; actions directes `eco_auto`, `eco_on`, `eco_off` disponibles). |
| **Minuterie Veille** / **Régler Minuterie Veille (min)** / **Minuterie Veille : Off** | `sleep_timer` / `sleep_set` / `sleep_off` | `info / numeric` / `action / slider` / `action / other` | Temps avant mise en veille en `min` (`#slider#` de `0` à `120 min`, ou coupure immédiate via `sleep_off`). |
| **Menu Setup** / **Info OSD** / **Option** / **Retour** | `osd_menu` / `osd_info` / `osd_option` / `osd_back` | `action / other` | Touches de menu et d'affichage sur écran (OSD) de la télécommande Denon/Marantz. |
| **Haut** / **Bas** / **Gauche** / **Droite** / **OK / Entrée** | `osd_up` / `osd_down` / `osd_left` / `osd_right` / `osd_enter` | `action / other` | Pavé directionnel de navigation dans les menus OSD de l'amplificateur. |

### 3. Pilotage des Zones Secondaires (`Zone 2` & `Zone 3`)

Selon l'architecture choisie sur votre équipement, vous pouvez piloter les **Zones 2 et 3** de deux manières dans vos scénarios :

1. **Mode Dissocié (recommandé pour des pièces distinctes, ex. *Terrasse* ou *Chambre*)** : cliquez sur **Dissocier les zones (Z2 / Z3)** dans la fiche de l'amplificateur. Le plugin crée alors un équipement Jeedom indépendant pour `Zone 2` et/ou `Zone 3` disposant de **toutes les commandes de la section 1 ci-dessus** (`On`, `Off`, `Volume niveau`, `Volume (dB) niveau`, `Volume maximum niveau` dédié à la zone secondaire, `Muet`, toutes les commandes `Entrée : <Nom>`, `Quick Select 1..4`), tout en partageant la même connexion réseau `DenonHostHub`.
2. **Mode Intégré sur l'équipement `Main Zone`** (option *Activer les sous-commandes Zone 2 / Zone 3 intégrées* cochée par défaut tant que les zones ne sont pas dissociées) : les sous-commandes suivantes sont directement rattachées à l'équipement principal (`<N>` valant `2` pour **Zone 2** ou `3` pour **Zone 3**) :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Zone 2 : Etat** / **Zone 3 : Etat** | `z2_power_state` / `z3_power_state` | `info / binary` | `1` lorsque la Zone 2 (ou Zone 3) est allumée, `0` lorsqu'elle est éteinte. |
| **Zone 2 : On** / **Zone 3 : On** | `z2_on` / `z3_on` | `action / other` | Allume la Zone 2 (`Z2ON`) ou la Zone 3 (`Z3ON`) sans allumer la Zone Principale. |
| **Zone 2 : Off** / **Zone 3 : Off** | `z2_off` / `z3_off` | `action / other` | Éteint uniquement la Zone 2 (`Z2OFF`) ou la Zone 3 (`Z3OFF`). |
| **Zone 2 : Basculer** / **Zone 3 : Basculer** | `z2_power_toggle` / `z3_power_toggle` | `action / other` | Inverse l'alimentation de la Zone 2 ou de la Zone 3. |
| **Zone 2 : Volume** / **Zone 3 : Volume** | `z2_volume` / `z3_volume` | `info / numeric` | Volume absolu courant de la zone secondaire (`0` à `98`). |
| **Zone 2 : Volume (dB)** / **Zone 3 : Volume (dB)** | `z2_volume_db` / `z3_volume_db` | `info / numeric` | Volume relatif courant de la zone secondaire en `dB` (`-80` à `+18 dB`). |
| **Zone 2 : Volume niveau** / **Zone 3 : Volume niveau** | `z2_volume_set` / `z3_volume_set` | `action / slider` | Règle le volume de la Zone 2 ou de la Zone 3 (`#slider#` de `0` à `98`, plafonné à `volume_max`). |
| **Zone 2 : Etat Muet** / **Zone 3 : Etat Muet** | `z2_mute_state` / `z3_mute_state` | `info / binary` | `1` si la sourdine de la zone secondaire est active, `0` sinon. |
| **Zone 2 : Muet** / **Zone 3 : Muet** | `z2_mute` / `z3_mute` | `action / other` | Bascule la sourdine de la Zone 2 (`Z2MUON`/`OFF`) ou de la Zone 3 (`Z3MUON`/`OFF`). |
| **Zone 2 : Entrée** / **Zone 3 : Entrée** | `z2_input` / `z3_input` | `info / string` | Source actuellement routée vers la Zone 2 ou la Zone 3 (ex. `HEOS Music`, `TV Audio`, `Source`). |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Soirée Home-Cinéma Auro-3D & Immersion Totale
- **Déclencheur** : Lancement du mode cinéma depuis la télécommande ou Jeedom.
- **Action & Synergie** : Allumage de l'amplificateur Denon, sélection de l'entrée Apple TV, format Auro-3D/Atmos, descente de l'écran motorisé et allumage du projecteur laser.
- **Plugins complémentaires associés** :
  - [Alt Ciné Projector (JVC D-ILA)](https://alt-erre.github.io/jeedom-docs/altJvcProjector/) : allumage du projecteur D-ILA et calibration laser.
  - [Alt Air Média](https://alt-erre.github.io/jeedom-docs/altAirMedia/) : lecteur source Apple TV 4K.
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : descente de l'écran de projection.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : extinction progressive des lumières.

### 2. Mode Nuit & Plafond Dynamique de Volume Automatique
- **Déclencheur** : Activation du mode nuit ou horaire tardif.
- **Action & Synergie** : Compression dynamique nocturne, rehaussement des dialogues et limitation du volume sonore (`volume_max_set` à 35 dB).
- **Plugins complémentaires associés** :
  - [Alt Contrôle Parental (PlayStation)](https://alt-erre.github.io/jeedom-docs/altPlaystation/) & [Alt Contrôle Parental (Xbox)](https://alt-erre.github.io/jeedom-docs/altXbox/) : mise en veille des consoles de jeu.
  - [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) : coupure des zones audio des chambres.

### 3. Diffusion Multi-Zone Extérieure (Zone 2 / Zone 3)
- **Déclencheur** : Présence sur la terrasse ou dans le jardin.
- **Action & Synergie** : Gestion sonore indépendante de la terrasse alimentée par une source multiroom sans perturber le salon.
- **Plugins complémentaires associés** :
  - [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) : flux audio réseau déporté.
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) : streaming musical AirPlay 2.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 4.3 et 4.8) :

- **Fonctionnement 100 % local (Zéro Cloud) :** Toutes les communications s'effectuent exclusivement sur votre réseau local (LAN) entre votre box Jeedom et votre amplificateur Denon / Marantz via les ports locaux TCP `23` (AVR Control), HTTP `8080`/`80` (`AppCommand.xml`) et TCP `1255` (HEOS CLI). Aucun compte cloud, mot de passe externe ni serveur tiers n'est utilisé.
- **Données stockées :** Seuls l'adresse IP locale, le nom du modèle, la liste des entrées renommées et les favoris locaux de l'amplificateur sont enregistrés dans la base de données locale de votre box Jeedom pendant la durée de vie de l'équipement. La liste des équipements transmise au démon local utilise un fichier temporaire dans `jeedom::getTmpFolder('altDenon')` verrouillé par des permissions strictes (`chmod 0600`) et supprimé à l'arrêt du démon (`@unlink`).
- **Mesures de sécurité réseau :**
  - Le socket interne du démon Python écoute exclusivement sur l'interface de bouclage locale (`127.0.0.1`, port `55094` par défaut) et vérifie systématiquement la clé API interne Jeedom du plugin à chaque requête.
  - Les protocoles locaux Denon AVR / HEOS ne comportant pas de chiffrement natif sur le LAN, il est recommandé d'utiliser ce plugin sur un réseau local domestique protégé (WPA2/WPA3 ou VLAN domotique/multimédia dédié) et de ne jamais exposer les ports `23`, `80`, `1255` ou `8080` de l'amplificateur sur Internet.

---

## Auteur & Licence

- **Auteur :** Aurélien Léovant (`alt-erre`)
- **Copyright :** © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS, Denon, Marantz ou Masimo Consumer).
- **Licence :** Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.
