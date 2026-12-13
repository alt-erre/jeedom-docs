# Plugin Jeedom - Alt Print 3D (Bambu Lab) (`altBambuLab`)

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés  
**Catégorie :** Objets connectés / Impression 3D Locale  

---

## Présentation

Le plugin **Alt Bambu Lab** (`altBambuLab`) permet de superviser et de piloter en **100 % local** (sans dépendance au cloud Bambu Lab) les imprimantes 3D **Bambu Lab** et tout particulièrement la **Bambu Lab P1S** ainsi que son système multi-filaments **AMS** (*Automatic Material System* à 4 bobines), mais également les séries **P1P**, **X1 Carbon (X1C)**, **X1E**, **A1** et **A1 Mini**.

Dans la continuité des plugins `altSiemens`, `altCambridgeAudio`, `altJvcProjector`, `altSamsungTv` et `altAirMedia`, il repose sur un démon Python asynchrone léger (`resources/altBambuLabd.py`) qui maintient une connexion directe et chiffrée avec votre imprimante sur votre réseau local :
- **Broker MQTT sur TLS (`port 8883`)** : suivi temps réel des deltas JSON (`device/<SERIAL>/report`) et envoi instantané des commandes (`device/<SERIAL>/request`) avec gestion anti-flood adaptée au processeur ESP32 de la **P1S**.
- **Décodeur natif du flux Caméra de chambre P1S (`port 6000` TLS)** : capture d'images **Snapshot JPEG** directement depuis le flux binaire TLS de la P1S (sans `ffmpeg` ni conteneur Docker tiers), exploitable dans le widget Dashboard, dans vos scénarios/notifications Jeedom (Telegram, Discord, Mail) et dans le plugin officiel *Caméra*.
- **Client FTPS implicite (`port 990` TLS)** : extraction automatique de la **vignette 3D (`.png`)** et des **métadonnées de tranchage (`Metadata/slice_info.config`)** du fichier `.3mf` en cours d'impression (poids en `g`, longueur en `m`, coût estimé en `€`, hauteur de couche, liste des objets du plateau) ainsi que l'exploration et le lancement direct des modèles `.3mf` stockés sur la carte MicroSD de la P1S.
- **Découverte automatique SSDP (`ports UDP 2021 / 1990`)** : détection en un clic des imprimantes Bambu Lab présentes sur le réseau local.

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Connexion 100 % locale sans Cloud ni broker tiers** : liaison directe avec le broker MQTT TLS interne de l'imprimante (port `8883`) avec authentification locale, totalement insensible aux pannes Internet et aux modifications d'API distante.
- **Extraction FTPS native des métadonnées `.3mf` (port `990`)** : analyse automatique de l'archive de tranchage en cours pour récupérer la vignette 3D, le poids en grammes, la longueur de filament et le coût financier estimé sans calcul manuel.
- **Supervision avancée de l'AMS (4 bobines)** : affichage fidèle des teintes réelles au format hexadécimal (`#RRGGBB`), suivi continu de l'humidité interne et configuration directe des bobines génériques.
- **Décodeur de caméra de chambre natif (port `6000` TLS)** : capture d'instantanés JPEG ultralégère en mémoire sans conteneur Docker ni dépendance à un binaire externe lourd.
- **Sauvetage de plateau multi-pièces (*Skip Objects*)** : exclusion chirurgicale en plein vol d'une pièce décollée sans annuler le reste de l'impression.
- **Diagnostic HMS en français** : traduction intégrée de l'ensemble des codes d'erreur et alertes de l'imprimante.

---

## Aperçu des Widgets (Dashboard Dark Glass)

![Vue d'ensemble des widgets Alt Print 3D (Bambu Lab) : Supervision AMS, Caméra P1S et Maintenance MicroSD](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altBambuLab/assets/altBambuLab_market_01_widgets_overview.png)

| Vue Principale & AMS (4 Bobines) | Tiroir Caméra P1S (Port 6000 TLS) | Tiroir Maintenance, Jogging & MicroSD `.3mf` |
| :---: | :---: | :---: |
| ![Widget principal Alt Print 3D (Bambu Lab)](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altBambuLab/assets/altBambuLab_widget_01_principal.png) | ![Widget caméra P1S Alt Print 3D (Bambu Lab)](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altBambuLab/assets/altBambuLab_widget_02_camera.png) | ![Widget maintenance et MicroSD Alt Print 3D (Bambu Lab)](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altBambuLab/assets/altBambuLab_widget_03_maintenance_sd.png) |

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis réseau & firmware :**
  - Imprimante Bambu Lab connectée au même réseau local (LAN/Wi-Fi) que Jeedom (ports locaux TLS `8883` MQTT, `6000` Caméra et `990` FTPS), avec adresse IP fixe recommandée.
  - **Code d'accès (`Access Code`)** à 8 caractères et **Numéro de série** (affichés dans le menu *WLAN / Réseau* de l'imprimante).
  - *Note firmwares 2025+ :* la lecture temps réel (MQTT, AMS, Caméra, FTPS) fonctionne en permanence ; pour autoriser les commandes d'action locales sans passer par le Cloud Bambu, activez le **Mode LAN Only (+ Mode Développeur)** sur l'imprimante.
- **Matériels physiquement testés et validés par l'auteur :**
  - **Imprimante 3D Bambu Lab P1S** équipée du système multi-filaments **AMS (4 bobines)**.
- **Autres modèles compatibles (même protocole local MQTT TLS Bambu Lab) :**
  - Séries **Bambu Lab P1P**, **A1** et **A1 Mini** (avec AMS Lite), **X1 Carbon (X1C)** et **X1E** *(note : sur les séries X1C/X1E, le flux caméra utilise RTSPS au lieu du flux binaire TLS port 6000 propre aux P1S/P1P/A1)*.

---

## Fonctionnalités dédiées à la Bambu Lab P1S & son AMS (4 bobines)

1. **Suivi d'impression, Métadonnées `.3mf` & Statistiques Cumulatives** :
   - Statut global traduit (`Prêt`, `Préparation`, `En cours`, `En pause`, `Terminé`, `Erreur`, `Hors-ligne`) et code brut (`IDLE`, `PREPARE`, `RUNNING`, `PAUSE`, `FINISH`, `FAILED`).
   - Étape détaillée en cours (`stg_cur` : *Impression en cours*, *Préchauffage du plateau*, *Nivellement auto du plateau (ABL)*, *Calibration des vibrations XY*, *Nettoyage de la buse*, *Changement de filament (AMS)*, *Pause : Fin de filament détectée*...).
   - Progression en `%`, Temps restant formaté (`Xh Ym`) et en minutes, Heure de fin estimée (`ETA` `HH:MM`).
   - Couche actuelle / Nombre total de couches (`layer_num` / `total_layer_num`), hauteur de couche (`job_layer_height` en `mm`) et nom du fichier `.3mf` (`job_name`).
   - **Métadonnées `.3mf` de l'impression en cours** : Poids de filament requis (`job_weight_g` en `g`), Longueur (`job_length_m` en `m`) et **Coût estimé (`job_cost_eur` en `€`)** calculé selon le prix au kg configurable sur l'équipement.
   - **Compteurs cumulatifs persistants** : Nombre d'impressions terminées (`total_prints_count`), Filament total consommé (`total_filament_g` en `g`), Heures d'impression cumulées (`total_print_hours` en `h`), Coût cumulé (`total_cost_eur` en `€`) et commande de remise à zéro (`reset_stats`).
   - Signal Wi-Fi (`dBm`) et **dictionnaire de traduction en français des codes d'erreur HMS** (`has_error`, `hms_code`, `hms_message` : blocage AMS, fin de filament, coupe-filament coincé, erreur thermique buse/plateau, ventilateur heatbreak, capot avant détaché, carte SD...).

2. **Températures, 4 Ventilateurs P1S & Buse installée** :
   - **Buse (`Nozzle`)** : Température actuelle (`°C`), Consigne (`°C`), commande curseur (`0` à `300 °C`), diamètre (`nozzle_diameter` : `0.2`, `0.4`, `0.6`, `0.8 mm`), matériau (`nozzle_type` : *Acier trempé* / *Acier inoxydable*) et sélecteur de déclaration matérielle (`set_nozzle_hardware`).
   - **Plateau chauffant (`Bed`)** : Température actuelle (`°C`), Consigne (`°C`) et commande curseur (`0` à `110 °C`).
   - **4 Ventilateurs de la P1S (`0` à `100 %`)** :
     - *Ventilateur de refroidissement de pièce (`part_fan_speed` / `part_fan_set`)*
     - *Ventilateur auxiliaire latéral P1S (`aux_fan_speed` / `aux_fan_set`)*
     - *Ventilateur d'extraction / filtre à charbon de chambre P1S (`chamber_fan_speed` / `chamber_fan_set`)*
     - *Ventilateur de refroidissement du corps de chauffe (`heatbreak_fan_speed`)*

3. **Unité AMS (4 Bobines : Slots A1 à A4) & Bobine Externe (`vt_tray`)** :
   - **Bobine active (`ams_active_slot` / `ams_active_label`)** et **État mécanique de l'AMS (`ams_status_label`)** (*Au repos*, *Chargement filament*, *Déchargement filament*, *Coupe du filament*, *Purge / Changement*, *Lecture RFID*).
   - **Détail des 4 emplacements (`Slot 1` à `Slot 4`) et du porte-bobine externe (`vt_tray`)** :
     - Matériau (`PLA`, `PLA-CF`, `PETG`, `ABS`, `ASA`, `TPU`, `PA-CF`, `PVA`, `PC`... ou `Vide`)
     - Couleur réelle au format hexadécimal (`#RRGGBB`) reproduite sur le visuel des bobines du widget
     - Niveau restant estimé en `%` (sur bobines RFID Bambu Lab)
   - **Configuration directe des bobines tierces sans RFID (`ams_set_filament`) & Chargement de slot (`ams_load_slot`)** : cliquez sur un slot `A1` à `A4` dans le widget pour définir son matériau et sa couleur `#RRGGBB` ou ordonner le chargement du slot dans l'extrudeur.
   - **Climat interne de l'AMS** : Indice d'humidité (`1` à `5` + état textuel) et température interne de l'AMS (`°C`).

4. **Pilotage, Ignorer un objet (*Skip Objects*), Maintenance & Lanceur MicroSD `.3mf`** :
   - **Contrôle d'impression** : *Pause*, *Reprendre (`Resume`)*, *Arrêter l'impression (`Stop`)* (avec confirmation de sécurité sur le widget).
   - **Exclusion d'un objet décollé en cours d'impression (`skip_object` / `Skip Objects`)** : sur un plateau multi-pièces, sélectionnez et ignorez uniquement la pièce en défaut sans perdre le reste du plateau.
   - **Profil de vitesse (`speed_select`)** : *Silencieux (`50 %`)*, *Standard (`100 %`)*, *Sport (`124 %`)*, *Ludicrous (`166 %`)*.
   - **Éclairage LED de chambre (`chamber_light`) & Timelapse vidéo (`timelapse_enabled` / `timelapse_toggle`)** : activation/désactivation directe depuis l'en-tête du widget ou par scénario.
   - **Tiroir Maintenance, Jogging manuel & MicroSD `.3mf`** :
     - Déplacements manuels sécurisés (bloqués pendant l'impression) : *Mise à l'origine (`G28`)*, *Plateau `Z +10 mm` / `Z +50 mm` / `Z -10 mm`*, *Tête à l'avant pour nettoyage*, *Extruder `+10 mm`*, *Rétracter `-10 mm`*, *Charger (`M701`)* et *Décharger (`M702`)* le filament.
     - **Explorateur & Lanceur FTPS MicroSD `.3mf` (`start_sd_print`)** : listez les fichiers `.3mf` présents sur la carte MicroSD de la P1S et lancez une impression directement depuis le widget Jeedom.
     - Suivi de l'état de la **Carte MicroSD (`sdcard_status`)** et des versions de **Firmware Imprimante (`firmware_version`) & AMS (`ams_firmware_version`)**.

5. **Gestion du Snapshot Caméra P1S (`port 6000` TLS)** :
   - **Tiroir Caméra `16:9` intégré au Widget** : un clic sur l'icône `📷` de l'en-tête (ou sur la vignette) déplie l'aperçu photo en direct de l'intérieur de la P1S.
   - **Exploitation dans vos Scénarios & Notifications Jeedom** : la commande action **`Capturer Snapshot Caméra`** enregistre l'image JPEG et met à jour la commande info **`Dernier Snapshot (Chemin fichier)`** (`/tmp/jeedom/altBambuLab/snapshot_<id>.jpg`), prête à être jointe dans une notification **Telegram, Discord, Mail ou Jeedom Connect / JeeMate** en fin d'impression ou en cas d'alerte HMS.
   - **Compatibilité avec le plugin officiel « Caméra » de Jeedom** : la fiche de l'équipement fournit une URL locale authentifiée par clé API que vous pouvez coller directement dans le plugin *Caméra*.

---

## Configuration sur la Bambu Lab P1S

1. Sur l'écran de votre **Bambu Lab P1S**, ouvrez **Paramètres (icône écrou) → WLAN / Réseau** :
   - Notez l'**Adresse IP** locale (configurez de préférence un bail DHCP fixe sur votre routeur).
   - Notez le **Code d'accès (`Access Code`)** à 8 caractères ainsi que le **Numéro de série**.
2. Dans Jeedom (*Plugins → Objets connectés → Alt Bambu Lab*), cliquez sur **Scanner le réseau (SSDP)** (ou sur **Ajouter**), puis renseignez le **Code d'accès LAN** à 8 caractères et sauvegardez.
3. **Note sur les firmwares Bambu Lab récents (2025+) :**
   - La supervision complète en temps réel (état MQTT, AMS, caméra port `6000`, vignettes FTPS port `990`) fonctionne même lorsque l'imprimante reste connectée au Cloud Bambu Handy.
   - Pour autoriser les commandes d'écriture locales (Pause/Stop, LED, ventilateurs, consignes thermiques) sur les firmwares dotés du contrôle d'autorisation, activez le **Mode LAN Only (+ Mode Développeur)** dans les paramètres réseau de l'imprimante.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans les scénarios Jeedom, chaque commande s'appelle via la syntaxe `#[Objet][Équipement][Nom de la commande]#` :
- Les commandes **`info`** s'utilisent en **déclencheurs** d'événements ou dans des conditions **`SI`** (ex. `#[Atelier][Bambu Lab P1S][Code État Brut]# == 'FINISH'`, `#[Atelier][Bambu Lab P1S][Alerte / Erreur HMS]# == 1` ou `#[Atelier][Bambu Lab P1S][AMS Indice Humidité (1-5)]# >= 4`).
- Les commandes **`action`** s'exécutent dans les blocs **`ACTION`** : sans argument pour `action / other`, avec une consigne numérique (`#slider#`) pour `action / slider`, en choisissant une option (`#select#`) pour `action / select`, ou en renseignant le champ **Message** (`#message#`, avec repli automatique sur `#title#`) pour `action / message`.

Chaque équipement **Imprimante 3D Bambu Lab** regroupe les commandes de l'**Imprimante 3D** et, lorsque l'option *Présence d'un module AMS* (`hasAms`) est cochée (active par défaut), rend visibles l'ensemble des commandes du **Système Multi-Filaments AMS (4 bobines)**.

### 1. Commandes de l'Imprimante 3D (`P1S`, `P1P`, `X1C`, `X1E`, `A1`, `A1 Mini`)

#### A. Informations - État d'Impression, Progression, Métadonnées `.3mf` & Statistiques Cumulées

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Connectée (LAN)** | `online` | `info / binary` | `1` lorsque le démon est connecté en MQTT TLS local (port `8883`) à l'imprimante, `0` si éteinte ou hors-ligne. |
| **État** | `status` | `info / string` | État traduit en français : `Prêt`, `Préparation`, `En cours`, `En pause`, `Terminé`, `Erreur`, `Hors-ligne`. |
| **Code État Brut** | `gcode_state` | `info / string` | Code MQTT officiel stable pour les déclencheurs de scénarios : `IDLE`, `PREPARE`, `RUNNING`, `PAUSE`, `FINISH`, `FAILED`, `OFFLINE` *(non visible par défaut)*. |
| **Étape en cours** | `stage` | `info / string` | Étape détaillée en français (`Impression en cours`, `Préchauffage du plateau`, `Nivellement auto du plateau (ABL)`, `Nettoyage de la buse`, `Changement de filament (AMS)`, `Pause : Fin de filament détectée`, etc.). |
| **Fichier / Modèle 3D** | `job_name` | `info / string` | Nom du fichier `.3mf` / modèle en cours d'impression. |
| **Progression** | `progress` | `info / numeric` | Avancement de l'impression en `%` (`0` à `100`). |
| **Temps restant (min)** | `remaining_min` | `info / numeric` | Temps restant estimé en `min` (`0` à `10000`) *(non visible par défaut, idéal pour les comparaisons numériques en scénario)*. |
| **Temps restant** | `remaining_human` | `info / string` | Temps restant formaté pour notification (ex. `2h 15m` ou `18 min`). |
| **Heure de fin estimée (ETA)** | `eta` | `info / string` | Heure estimée de fin d'impression au format `HH:MM` (ou `--:--` au repos). |
| **Couche actuelle** | `layer_num` | `info / numeric` | Numéro de la couche en cours d'impression (`0` à `50000`). |
| **Total couches** | `total_layer_num` | `info / numeric` | Nombre total de couches du modèle tranché (`0` à `50000`). |
| **Couches (Actuelle / Total)** | `layers_display` | `info / string` | Affichage combiné des couches (ex. `142 / 380`). |
| **Poids filament tâche (3MF)** | `job_weight_g` | `info / numeric` | Masse totale de filament requise extraite du `.3mf` via FTPS en `g`. |
| **Longueur filament tâche (3MF)** | `job_length_m` | `info / numeric` | Longueur de filament requise extraite du `.3mf` en `m`. |
| **Coût estimé tâche (3MF)** | `job_cost_eur` | `info / numeric` | Coût matière estimé de la pièce en `€` (calculé selon le prix au kg configuré sur l'équipement). |
| **Hauteur de couche (3MF)** | `job_layer_height` | `info / numeric` | Hauteur de couche extraite du profil `.3mf` en `mm` (ex. `0.20`) *(non visible par défaut)*. |
| **Objets du plateau (JSON)** | `job_objects_json` | `info / string` | Liste JSON des objets individuels présents sur le plateau et de leurs identifiants `identify_id` pour `skip_object` *(non visible par défaut)*. |
| **Objets ignorés (Skip Object)** | `skipped_objects_count` | `info / numeric` | Nombre de pièces exclues en cours d'impression via *Skip Objects* *(non visible par défaut)*. |
| **Total impressions terminées** | `total_prints_count` | `info / numeric` | Compteur cumulatif persistant d'impressions achevées avec succès *(historisé par défaut)*. |
| **Total filament consommé** | `total_filament_g` | `info / numeric` | Masse totale cumulée de filament consommé en `g` *(historisée par défaut)*. |
| **Total heures d'impression** | `total_print_hours` | `info / numeric` | Durée totale cumulée d'impression en `h` *(historisée par défaut)*. |
| **Coût total filament cumulé** | `total_cost_eur` | `info / numeric` | Coût financier total cumulé du filament consommé en `€` *(historisé par défaut)*. |

#### B. Informations - Températures, Ventilateurs, Vitesse, Éclairage, Caméra, MicroSD & Alertes HMS

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Température Buse** | `nozzle_temp` | `info / numeric` | Température mesurée de la buse en `°C` (`0` à `320`, type générique `TEMPERATURE`, historisée). |
| **Consigne Buse** | `nozzle_target` | `info / numeric` | Température cible active de la buse en `°C` (`0` à `300`). |
| **Température Plateau** | `bed_temp` | `info / numeric` | Température mesurée du plateau chauffant en `°C` (`0` à `120`, type générique `TEMPERATURE`, historisée). |
| **Consigne Plateau** | `bed_target` | `info / numeric` | Température cible active du plateau chauffant en `°C` (`0` à `110`). |
| **Température Chambre** | `chamber_temp` | `info / numeric` | Température de l'enceinte fermée en `°C` (`0` à `80`, disponible sur séries X1C/X1E dotées d'une sonde de chambre) *(non visible par défaut)*. |
| **Ventilateur Pièce** | `part_fan_speed` | `info / numeric` | Vitesse du ventilateur de refroidissement de pièce sur la tête en `%` (`0` à `100`). |
| **Ventilateur Auxiliaire (P1S)** | `aux_fan_speed` | `info / numeric` | Vitesse du ventilateur auxiliaire latéral de plateau en `%` (`0` à `100`). |
| **Ventilateur Chambre (P1S)** | `chamber_fan_speed` | `info / numeric` | Vitesse du ventilateur d'extraction / filtre à charbon de chambre en `%` (`0` à `100`). |
| **Ventilateur Heatbreak (Buse)** | `heatbreak_fan_speed` | `info / numeric` | Vitesse du ventilateur de refroidissement du corps de chauffe en `%` (`0` à `100`). |
| **Diamètre de buse installé** | `nozzle_diameter` | `info / string` | Diamètre de buse déclaré sur l'imprimante en `mm` (ex. `0.4`, `0.2`, `0.6`, `0.8`). |
| **Type de buse installé** | `nozzle_type` | `info / string` | Matériau de la buse installée (ex. `Acier trempé` ou `Acier inoxydable`). |
| **Niveau de vitesse (1-4)** | `speed_level` | `info / numeric` | Code numérique du profil de vitesse actif : `1` (Silencieux), `2` (Standard), `3` (Sport), `4` (Ludicrous) *(non visible par défaut)*. |
| **Profil de vitesse** | `speed_label` | `info / string` | Libellé du profil de vitesse actif (`Silencieux (50%)`, `Standard (100%)`, `Sport (124%)`, `Ludicrous (166%)`). |
| **État LED Chambre** | `chamber_light` | `info / binary` | `1` si l'éclairage LED interne de la chambre est allumé, `0` s'il est éteint (`LIGHT_STATE`). |
| **Timelapse Caméra actif** | `timelapse_enabled` | `info / binary` | `1` si l'enregistrement vidéo Timelapse sur la carte MicroSD est activé, `0` sinon. |
| **Dernier Snapshot (Chemin fichier)** | `snapshot_path` | `info / string` | Chemin local `/tmp/jeedom/altBambuLab/snapshot_<id>.jpg` du dernier instantané caméra, directement joignable en pièce jointe (`files=...`) dans une notification Telegram, Discord ou Mail. |
| **Horodatage Snapshot** | `snapshot_ts` | `info / numeric` | Timestamp Unix de la dernière capture photo caméra *(non visible par défaut)*. |
| **Horodatage Vignette 3MF** | `thumb_ts` | `info / numeric` | Timestamp Unix de la dernière vignette 3D `.png` extraite du `.3mf` *(non visible par défaut)*. |
| **Carte MicroSD présente** | `sdcard_present` | `info / binary` | `1` si une carte MicroSD est insérée et reconnue dans l'imprimante, `0` sinon. |
| **État Carte MicroSD** | `sdcard_status` | `info / string` | État détaillé de la carte MicroSD (ex. `Présente`, `Absente`, `Pleine / Erreur`). |
| **Firmware Imprimante** | `firmware_version` | `info / string` | Version du firmware principal de l'imprimante Bambu Lab. |
| **Alerte / Erreur HMS** | `has_error` | `info / binary` | `1` dès qu'une anomalie *Health Management System* (HMS) ou erreur d'impression est signalée, `0` en fonctionnement nominal. |
| **Code HMS Brut** | `hms_code` | `info / string` | Code hexadécimal HMS officiel Bambu Lab ( ou `Aucun`) *(non visible par défaut)*. |
| **Message HMS / Diagnostic (FR)** | `hms_message` | `info / string` | Diagnostic traduit en français de l'erreur HMS (ex. `Aucune erreur`, fin de filament, blocage extrudeur/AMS, défaut thermique, capot avant détaché). |
| **Signal Wi-Fi** | `wifi_signal` | `info / numeric` | Puissance de réception Wi-Fi de l'imprimante en `dBm` (`-100` à `0`). |

#### C. Actions - Contrôle d'Impression, Consignes Thermiques, Ventilateurs, Vitesse, LED, Caméra & Maintenance

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Rafraîchir** | `refresh` | `action / other` | Demande immédiatement un état complet (`pushall`) au broker MQTT TLS local de l'imprimante. |
| **Pause** | `pause` | `action / other` | Met en pause proprement l'impression 3D en cours. |
| **Reprendre** | `resume` | `action / other` | Relance l'impression actuellement en pause. |
| **Arrêter l'impression** | `stop` | `action / other` | Annule et arrête définitivement l'impression en cours. |
| **Ignorer un objet en cours (Skip Object)** | `skip_object` | `action / message` | Paramètre `#message#` (ou `#title#`) : identifiant(s) numérique(s) de l'objet à exclure du plateau (ex. `2` ou `2,5`, issus de `job_objects_json`) afin de sauver le reste de l'impression *(non visible par défaut)*. |
| **Lancer impression 3MF (Carte SD)** | `start_sd_print` | `action / message` | Paramètre `#message#` (ou `#title#`) : nom ou chemin du fichier `.3mf` stocké sur la carte MicroSD de l'imprimante (ex. `Benchy.gcode.3mf` ou `/cache/piece.3mf`) *(non visible par défaut)*. |
| **Changer Profil de vitesse** | `speed_select` | `action / select` | Paramètre `#select#` parmi : `1` (*Silencieux (50%)*), `2` (*Standard (100%)*), `3` (*Sport (124%)*), `4` (*Ludicrous (166%)*). |
| **Régler Consigne Buse** | `nozzle_target_set` | `action / slider` | Paramètre `#slider#` de `0` à `300` (`°C`) : modifie la température cible de la buse (`0` pour couper la chauffe). |
| **Régler Consigne Plateau** | `bed_target_set` | `action / slider` | Paramètre `#slider#` de `0` à `110` (`°C`) : modifie la température cible du plateau chauffant (`0` pour couper la chauffe). |
| **Régler Ventilateur Pièce** | `part_fan_set` | `action / slider` | Paramètre `#slider#` de `0` à `100` (`%`) : règle la vitesse du ventilateur de pièce. |
| **Régler Ventilateur Auxiliaire** | `aux_fan_set` | `action / slider` | Paramètre `#slider#` de `0` à `100` (`%`) : règle la vitesse du ventilateur auxiliaire latéral. |
| **Régler Ventilateur Chambre** | `chamber_fan_set` | `action / slider` | Paramètre `#slider#` de `0` à `100` (`%`) : règle la vitesse du ventilateur d'extraction / filtre à charbon (ex. `100 %` en fin d'impression ABS/ASA pour évacuer les COV). |
| **Allumer LED Chambre** | `light_on` | `action / other` | Allume la barre LED interne de la chambre d'impression (`LIGHT_ON`). |
| **Éteindre LED Chambre** | `light_off` | `action / other` | Éteint la barre LED interne de la chambre d'impression (`LIGHT_OFF`). |
| **Basculer LED Chambre** | `light_toggle` | `action / other` | Inverse l'état de la barre LED de chambre (`LIGHT_TOGGLE`). |
| **Capturer Snapshot Caméra** | `take_snapshot` | `action / other` | Capture immédiatement une photo JPEG sur le port `6000` TLS et actualise `snapshot_path` (`CAMERA_TAKE`). À exécuter juste avant l'envoi d'une notification illustrée. |
| **Activer Timelapse Caméra** | `timelapse_on` | `action / other` | Active l'enregistrement Timelapse sur la carte MicroSD *(non visible par défaut)*. |
| **Désactiver Timelapse Caméra** | `timelapse_off` | `action / other` | Désactive l'enregistrement Timelapse *(non visible par défaut)*. |
| **Basculer Timelapse Caméra** | `timelapse_toggle` | `action / other` | Inverse l'activation du Timelapse vidéo. |
| **Définir Buse installée** | `set_nozzle_hardware` | `action / select` | Paramètre `#select#` : déclare le matériel de buse monté parmi `0.2|stainless_steel`, `0.4|stainless_steel`, `0.4|hardened_steel`, `0.6|hardened_steel`, `0.8|hardened_steel` *(non visible par défaut)*. |
| **Mise à l'origine (Homing G28)** | `home_axes` | `action / other` | Lance une prise d'origine XYZ (`G28`) lorsque l'imprimante est au repos. |
| **Plateau Z +10 mm (Descendre)** | `jog_z_down_10` | `action / other` | Abaisse le plateau de `10 mm` (hors impression) *(non visible par défaut)*. |
| **Plateau Z +50 mm (Descendre)** | `jog_z_down_50` | `action / other` | Abaisse le plateau de `50 mm` pour dégager une pièce terminée (hors impression) *(non visible par défaut)*. |
| **Plateau Z -10 mm (Monter)** | `jog_z_up_10` | `action / other` | Remonte le plateau de `10 mm` (hors impression) *(non visible par défaut)*. |
| **Tête en position avant (Maintenance)** | `jog_head_front` | `action / other` | Place la tête d'impression à l'avant centre pour le nettoyage ou le changement de buse (hors impression) *(non visible par défaut)*. |
| **Extruder +10 mm** | `extrude_10` | `action / other` | Extrude `10 mm` de filament (buse chaude requise, hors impression) *(non visible par défaut)*. |
| **Rétracter -10 mm** | `retract_10` | `action / other` | Rétracte `10 mm` de filament (hors impression) *(non visible par défaut)*. |
| **Charger le filament** | `load_filament` | `action / other` | Lance la séquence automatisée de chargement de filament. |
| **Décharger le filament** | `unload_filament` | `action / other` | Lance la séquence automatisée de coupe et de déchargement du filament. |
| **Réinitialiser statistiques cumulées** | `reset_stats` | `action / other` | Remet à zéro les 4 compteurs cumulatifs (`total_prints_count`, `total_filament_g`, `total_print_hours`, `total_cost_eur`) *(non visible par défaut)*. |

---

### 2. Commandes du Système Multi-Filaments AMS (4 Bobines : Slots 1 à 4 & Bobine Externe)

Ces commandes permettent de superviser l'hygrométrie du caisson AMS, d'identifier la bobine active ainsi que les matériaux/couleurs/niveaux des 4 emplacements, et de piloter le chargement ou la déclaration des bobines :

#### A. Informations - Climat Interne AMS, Bobine Active & État des 4 Emplacements (`Slot 1` à `Slot 4`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **AMS État mécanique** | `ams_status_label` | `info / string` | État opérationnel de l'AMS en français : `Au repos`, `Chargement filament`, `Déchargement filament`, `Coupe du filament`, `Purge / Changement`, `Lecture RFID`. |
| **AMS Slot actif (1-4)** | `ams_active_slot` | `info / numeric` | Numéro de la bobine actuellement engagée dans l'extrudeur : `1` à `4` (slots AMS A1 à A4), `254` (bobine externe `vt_tray`), ou `0` / `255` (aucun filament chargé). |
| **AMS Bobine active** | `ams_active_label` | `info / string` | Synthèse lisible de la bobine active (ex. `Slot 1 (PLA)` ou `Aucune`). |
| **AMS Indice Humidité (1-5)** | `ams_humidity` | `info / numeric` | Indice d'humidité interne du caisson AMS (`1` = très sec / dessiccant neuf à `5` = humide / dessiccant saturé ; `0` si non disponible). Idéal pour déclencher une alerte de régénération de silicagel. |
| **AMS État Humidité** | `ams_humidity_label` | `info / string` | Appréciation textuelle de l'hygrométrie interne de l'AMS. |
| **AMS Température** | `ams_temp` | `info / numeric` | Température interne mesurée dans le module AMS en `°C` (`0` à `80`, type générique `TEMPERATURE`). |
| **AMS Slot 1 Matériau** | `ams_slot1_type` | `info / string` | Type de filament présent dans l'emplacement 1 (`PLA`, `PLA-CF`, `PETG`, `ABS`, `ASA`, `TPU`, `PA-CF`, `PC`, `PVA`... ou `Vide`). |
| **AMS Slot 1 Couleur (#Hex)** | `ams_slot1_color` | `info / string` | Code couleur hexadécimal `#RRGGBB` de la bobine du Slot 1 (ex. `#00AE42`). |
| **AMS Slot 1 Niveau restant** | `ams_slot1_remain` | `info / numeric` | Estimation du filament restant sur la bobine RFID Bambu Lab du Slot 1 en `%` (`0` à `100`). |
| **AMS Slot 2 Matériau** | `ams_slot2_type` | `info / string` | Type de filament présent dans l'emplacement 2 (ou `Vide`). |
| **AMS Slot 2 Couleur (#Hex)** | `ams_slot2_color` | `info / string` | Code couleur hexadécimal `#RRGGBB` de la bobine du Slot 2. |
| **AMS Slot 2 Niveau restant** | `ams_slot2_remain` | `info / numeric` | Estimation du filament restant sur la bobine RFID du Slot 2 en `%` (`0` à `100`). |
| **AMS Slot 3 Matériau** | `ams_slot3_type` | `info / string` | Type de filament présent dans l'emplacement 3 (ou `Vide`). |
| **AMS Slot 3 Couleur (#Hex)** | `ams_slot3_color` | `info / string` | Code couleur hexadécimal `#RRGGBB` de la bobine du Slot 3. |
| **AMS Slot 3 Niveau restant** | `ams_slot3_remain` | `info / numeric` | Estimation du filament restant sur la bobine RFID du Slot 3 en `%` (`0` à `100`). |
| **AMS Slot 4 Matériau** | `ams_slot4_type` | `info / string` | Type de filament présent dans l'emplacement 4 (ou `Vide`). |
| **AMS Slot 4 Couleur (#Hex)** | `ams_slot4_color` | `info / string` | Code couleur hexadécimal `#RRGGBB` de la bobine du Slot 4. |
| **AMS Slot 4 Niveau restant** | `ams_slot4_remain` | `info / numeric` | Estimation du filament restant sur la bobine RFID du Slot 4 en `%` (`0` à `100`). |
| **Bobine externe Matériau** | `vt_tray_type` | `info / string` | Matériau déclaré sur le porte-bobine arrière externe hors AMS (`vt_tray`) *(non visible par défaut)*. |
| **Bobine externe Couleur (#Hex)** | `vt_tray_color` | `info / string` | Couleur hexadécimale `#RRGGBB` du porte-bobine externe *(non visible par défaut)*. |
| **Firmware AMS** | `ams_firmware_version` | `info / string` | Version logicielle interne de l'unité AMS connectée. |
| **AMS Données JSON (Widget)** | `ams_slots_json` | `info / string` | Structure JSON complète des emplacements AMS utilisée par le rendu graphique des bobines *(non visible par défaut)*. |

#### B. Actions - Chargement de Bobine AMS & Configuration des Bobines Tierces

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **AMS Charger Bobine (Slot 1-4)** | `ams_load_slot` | `action / select` | Paramètre `#select#` parmi : `1` (*AMS Slot 1*), `2` (*AMS Slot 2*), `3` (*AMS Slot 3*), `4` (*AMS Slot 4*), `254` (*Bobine externe*), `255` (*Décharger*). |
| **AMS Configurer Bobine tierce (Slot\|Type\|#Hex)** | `ams_set_filament` | `action / message` | Paramètre `#message#` (ou `#title#`) au format `Slot|Matériau|#RRGGBB` (ex. `1|PETG|#FF6600` pour un slot AMS `1` à `4`, ou `254|TPU|#111111` pour la bobine externe) : configure matériau, plage de température et couleur d'une bobine sans puce RFID *(non visible par défaut)*. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Notification Multiroom & Effets Festifs de Fin d'Impression
- **Déclencheur** : Fin d'un travail d'impression 3D ou détection de pièce terminée.
- **Action & Synergie** : Synthèse vocale de fin de pièce 3D et illumination de l'atelier en vert émeraude.
- **Plugins complémentaires associés** :
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) & [Alt Éclairages & Effets LED (Twinkly)](https://alt-erre.github.io/jeedom-docs/altTwinkly/) : signal visuel de fin de tâche.
  - [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) & [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) : vocalisation personnalisée du succès d'impression.

### 2. Sécurité Incendie, Surchauffe & Rupture de Bobine AMS
- **Déclencheur** : Température anormale de buse ou alerte de filament bloqué dans l'AMS.
- **Action & Synergie** : Coupure immédiate de l'alimentation secteur en cas de température excessive et alerte SMS au maker.
- **Plugins complémentaires associés** :
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : coupure de la prise connectée d'atelier.
  - [Alt Téléphonie, MMS & Portail GSM](https://alt-erre.github.io/jeedom-docs/altCellular/) : transmission d'alerte SMS d'urgence.

### 3. Télémétrie d'Atelier sur Tableau de Bord TV 10-Foot
- **Déclencheur** : Impression en cours dans l'atelier.
- **Action & Synergie** : Suivi en direct du pourcentage, des températures et de la bobine AMS active sur le grand écran du salon.
- **Plugins complémentaires associés** :
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : carte de statut d'impression 3D en direct.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 4.3 et 4.8) :

- **Pilotage 100 % local chiffré** : Toutes les communications entre Jeedom et votre imprimante Bambu Lab P1S s'effectuent exclusivement sur votre réseau local via **TLS** (**MQTT sur TLS** port `8883`, **Caméra sur TLS** port `6000`, **FTPS implicite** port `990`). Aucune donnée, image ou télémétrie n'est envoyée vers un serveur externe ou vers le Cloud Bambu Lab par le plugin.
- **Protection stricte du Code d'accès LAN (`Access Code`) et de la clé API** :
  - Le `LAN Access Code` à 8 caractères ainsi que la clé API interne du plugin ne sont **jamais** passés en clair dans les arguments de ligne de commande (`ps aux`) ni affichés dans les journaux de logs.
  - Ils sont transmis au démon Python `altBambuLabd.py` exclusivement via un fichier temporaire dans `jeedom::getTmpFolder('altBambuLab')` verrouillé par des permissions strictes (`chmod 0600`) et supprimé immédiatement après lecture ainsi qu'à l'arrêt du démon (`@unlink`).
- **Protection des captures Caméra et Vignettes (`data/snapshots`)** :
  - Le répertoire `data/snapshots` est protégé contre tout accès HTTP direct non authentifié par un fichier `.htaccess` (`Require all denied`). L'affichage dans l'interface passe par le contrôleur sécurisé `core/php/snapshot.php` qui vérifie systématiquement la session utilisateur Jeedom ou la clé API.
  - Toutes les captures et données associées sont supprimées lors de la suppression de l'équipement ou de la désinstallation du plugin.
- **Mesures de sécurité réseau** :
  - Le démon écoute uniquement en local sur `127.0.0.1` (port `55101` par défaut) et vérifie la clé API interne Jeedom.
  - Attribuez un bail DHCP statique (IP fixe) à votre imprimante Bambu Lab sur votre routeur local et n'exposez jamais ses ports `8883`, `6000` ou `990` sur Internet.

---

## Auteur & Licence

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Copyright** : © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Bambu Lab / Shenzhen Tuozhu Technology Co., Ltd.).
- **Licence** : Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.
