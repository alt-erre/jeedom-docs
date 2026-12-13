# Plugin Jeedom - Alt Éclairages & Effets LED (Twinkly) (`altTwinkly`)

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés  
**Catégorie :** Lumière / Éclairages Connectés & Effets LED  

---

## Présentation

Le plugin **Alt Éclairages & Effets LED (Twinkly) (`altTwinkly`)** permet de découvrir, piloter et superviser **100 % en local** (sans aucun cloud, sans compte Twinkly externe et sans connexion Internet requise) l'ensemble des éclairages et décorations LED adressables **Twinkly Gen I, Gen II, Plus & Pro** :

- **Guirlandes, Rideaux & Gouttes lumineuses :** **Twinkly Strings** (RGB, Special Edition RGBW, Gold Edition AWW), **Twinkly Curtain**, **Twinkly Icicle**, **Twinkly Cluster**, **Twinkly Festoon**, **Twinkly Dots**, **Twinkly Candies**, **Twinkly Spritzer**
- **Panneaux Matriciels & Rubans Néon :** **Twinkly Squares** (panneaux muraux matriciels), **Matrix Curtain**, **Twinkly Flex**, **Twinkly Line**
- **Décorations & Sapins pré-éclairés :** **Twinkly Pre-Lit Tree**, **Light Tree**, **Wreath**, **Garland**
- **Synchronisation Musicale :** Prise en charge de l'état et du basculement **Twinkly Music**

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Exploitation 100 % locale et bi-mode du protocole `xled`** : fonctionnement immédiat en HTTP REST direct sans dépendance, ou en streaming temps réel UDP v3 haute fréquence (port 7777 à 15 FPS) sans aucun compte ni cloud tiers.
- **Cartographie spatiale 2D et 3D des LEDs** : restitution visuelle fidèle de la topologie de vos installations lumineuses (`layout`) avec rendu procédural fluide respectant la disposition réelle dans l'espace.
- **27 ambiances procédurales et téléversement en mémoire flash** : catalogue complet d'animations exclusives et possibilité d'injecter des films lumineux directement dans la mémoire flash du contrôleur pour un jeu autonome sans charge réseau.
- **Gestion experte des nuances blanches et multi-profils (AWW / RGBW)** : calibrage Planckian rigoureux pour les éditions Gold et Special Edition, contrôle natif de Twinkly Music et synchronisation Maître/Esclave.

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis réseau :**
  - Contrôleur Twinkly connecté au même réseau local (Wi-Fi/LAN) que Jeedom (API HTTP REST locale port `80`, découverte UDP port `5555` et streaming temps réel UDP port `7777`). Aucun compte Cloud Twinkly requis en fonctionnement local.
- **Matériel physiquement testé et validé par l'auteur :**
  - **Ruban Néon LED flexible Twinkly Flex (`TWFL300STW`)**.
  - **Matériels en cours de validation (tests saisonniers à venir) :** **Guirlande de sapin Twinkly Strings 600 LEDs**, **Étoile de sapin Twinkly (*Tree Topper*)** et **Dongle USB Twinkly Music**.
- **Autres équipements compatibles (protocole local unifié Twinkly `xled`) :**
  - Ensemble des gammes **Twinkly Gen I, Gen II, Plus & Pro** : `Strings` (RGB, RGBW, Gold AWW), `Squares`, `Curtain`, `Matrix Curtain`, `Icicle`, `Cluster`, `Festoon`, `Dots`, `Candies`, `Spritzer`, `Line`, `Pre-Lit Tree` et clé `Twinkly Music`.

---

## Architecture Bi-Mode 100 % Locale (`xled` HTTP REST & Streaming UDP)

1. **Mode HTTP REST local direct (par défaut, sans dépendance ni démon) :**
   - Interroge et pilote directement chaque contrôleur Twinkly sur le port TCP local `80` via l'API locale `/xled/v1/...` en PHP natif (`cURL` + `sockets`).
   - Authentification locale automatique par **Challenge-Response cryptographique (`/xled/v1/login` + `/xled/v1/verify`)** avec mise en cache intelligente du jeton `X-Auth-Token` et renouvellement transparent en cas d'expiration.
   - **Fonctionnel immédiatement** dès l'activation du plugin, sans attendre l'installation de dépendances Python.
2. **Mode Démon Python Temps Réel & Streaming UDP (`resources/altTwinklyd.py` - Optionnel) :**
   - Maintient une supervision asynchrone haute fréquence (`3` à `10 s` paramétrable) sur l'endpoint unifié `/xled/v1/summary` et remonte **instantanément** à Jeedom tout changement effectué depuis l'application mobile Twinkly ou le bouton physique du contrôleur.
   - Assure la **génération et la diffusion fluide d'animations Temps Réel UDP (`mode: "rt"`, port UDP `7777`, protocole v3 à `15 FPS`)** pour animer vos guirlandes et panneaux avec des ambiances procédurales exclusives (*Aurore Boréale*, *Feu de Cheminée*, *Scintillement Or & Blanc*, *Noël Magique*, *Onde Arc-en-Ciel*, *Cyberpunk*).

---

## Fonctionnalités prises en charge

### 1. Découverte Automatique 1 Clic sur le Réseau Local (`UDP 5555` + `/xled/v1/gestalt`)
- Bouton **`Scanner le réseau Twinkly`** sur la page d'accueil du plugin :
  - Émet un paquet Broadcast UDP (`\x01discover`) sur le port `5555` (`255.255.255.255` et sous-réseau local).
  - Interroge automatiquement `/xled/v1/gestalt` et `/xled/v1/fw/version` sur chaque contrôleur détecté.
  - Crée ou met à jour les équipements Jeedom en renseignant automatiquement leur **nom configuré dans l'application Twinkly**, leur **adresse IP**, leur **adresse MAC**, leur **UUID**, leur **code produit** (ex. `TWS250STP-B`, `TWQ064STW`, `TWF200STP`), leur **famille matérielle** (`Strings`, `Squares`, `Flex`, `Line`, `Curtain`, `Icicle`, `Dots`, `Tree`), leur **profil colorimétrique** (`RGB`, `RGBW`, `AWW`), leur **nombre exact de LEDs** (`64` à `1200+`) et leur **version de firmware**.

### 2. Pilotage Complet des Modes, Couleurs (`RGB` / `RGBW` / `AWW`), Animations (`Movies`) & Playlists
- **Alimentation intelligente (`Allumer`, `Éteindre`, `Inverser`) :**
  - Mémorise automatiquement le dernier mode actif avant extinction (`movie`, `color`, `effect`, `playlist`) afin de restaurer fidèlement votre ambiance à l'allumage.
- **Synchronisation 1 Clic du Catalogue d'Animations (`Movies`) :**
  - Bouton **`Synchroniser Profil & Animations (Movies)`** qui interroge `/xled/v1/movies` pour peupler automatiquement la liste déroulante **`Lancer une animation (Movie)`** (`movie_select`) avec toutes les animations enregistrées dans la mémoire interne du contrôleur Twinkly, accompagnée des commandes **`Animation précédente`** (`movie_prev`) et **`Animation suivante`** (`movie_next`).
- **Contrôle Colorimétrique Haute Précision (`RGB`, `RGBW` & `AWW`) & Température de Blanc (`1800 K` - `6500 K`) :**
  - Sélecteur de couleur HTML5 (`#RRGGBB`), pastilles d'accès direct sur le widget et commande **`Canal Blanc (RGBW)`** (`0–255`) dédiée aux modèles *Special Edition (`RGBW`)* et *Gold Edition (`AWW`)*.
  - Curseur **`Température de blanc niveau`** (`color_temp_set`, `1800 K` à `6500 K`) avec interpolation native des 3 canaux *Amber / Warm White / Cold White* sur les guirlandes `AWW`, dosage automatique de la diode blanche sur `RGBW` et conversion planckienne sur `RGB`.
  - Réglage de la **`Saturation`** (`0–100 %`).
- **Cartographie Spatiale 2D/3D (`/xled/v1/led/layout/full`) & 27 Ambiances Calibrées (`preset_select`) :**
  - Extraction et normalisation automatique des coordonnées spatiales `(x, y, z)` calibrées par caméra dans l'application Twinkly, avec aperçu géométrique `<canvas>` 2D/3D sur le widget et dans l'interface d'administration.
  - **Blancs & Températures calibrées :** *Bougie Dorée (2200K)*, *Blanc Chaud (2700K)*, *Blanc Neutre (4000K)*, *Blanc Froid Polaire (6500K)*, *Mode Cinéma Tamisé (15%)*.
  - **Couleurs Signature :** *Or Impérial*, *Rouge Noël Carmin*, *Vert Sapin Émeraude*, *Bleu Glacé Hiver*, *Cyan Lagon*, *Violet Améthyste*, *Corail Coucher de Soleil*.
  - **Animations Temps Réel UDP 2D/3D (port `7777`, Gen I `v1` & Gen II `v3`) :** *Aurore Boréale*, *Feu de Cheminée*, *Scintillement Or & Blanc*, *Noël Magique Or/Rouge/Vert*, *Onde Arc-en-Ciel*, *Cyberpunk Cyan & Magenta*, *Pluie Matrix 2D*, *Spirale Hélicoïdale 3D*, *Balayage Radar 2D*, *Onde Plasma 2D*.
  - **Effets matériels intégrés :** *Effets intégrés #1 à #5* (`/xled/v1/led/effects/current`).
- **Gestion Complète des Playlists Matérielles & Téléversement en Mémoire Flash :**
  - Pilotage complet des playlists internes (`/xled/v1/playlist`) : sélection d'une séquence (`playlist_select`), navigation `Playlist précédente / suivante`, génération automatique d'une playlist à partir des animations stockées (`playlist_create_all`) et vidage (`playlist_clear`).
  - **Téléversement en mémoire Flash (`movie_upload_preset`) :** génération et envoi binaire d'animations 2D/3D directement dans la mémoire flash du contrôleur (`/xled/v1/movies/new` + `/xled/v1/movies/full` et repli Gen I `/xled/v1/led/movie/full`) pour une lecture autonome sans flux réseau continu, avec suivi du taux d'occupation (`memory_used_pct`) et des trames libres (`memory_free_frames`).
- **Contrôle Avancé Twinkly Music, Groupes Synchronisés & Maintenance Matérielle :**
  - Sélection des drivers d'effets musicaux (`music_driver_select`, `music_driver_prev`, `music_driver_next`) et des ambiances musicales (`music_mood_select`).
  - **Routage automatique Groupe Maître / Esclave (`autoRouteGroupMaster`) :** redirection transparente des ordres envoyés à un équipement *Esclave* (`slave`) vers le *Maître* (`master`) du groupe Twinkly et propagation instantanée de l'état aux membres du groupe.
  - **Diagnostic & Maintenance :** remontée du temps de fonctionnement (`uptime`), de la cadence réelle (`measured_fps`), de l'état Cloud/Local (`mqtt_broker`), renommage matériel (`device_rename`) et réinitialisation logicielle du driver LED (`led_reset`).

### 3. Plafonnement Dynamique de Luminosité par Mode (`brightness_max` / `brightness_max_set`)
- Commandes **`Luminosité maximum`** (`brightness_max`, `0–100 %`, par défaut `100 %`) et **`Luminosité maximum niveau`** (`brightness_max_set`) utilisables dans vos scénarios et le plugin *Mode* (ex. mode *Nuit*, *Chambre enfant* ou *Séance Cinéma*) :
  1. **Abaissement immédiat au changement de mode** si la luminosité courante dépasse le nouveau plafond.
  2. **Bridage automatique** de toutes les commandes Jeedom (`brightness_set`, `brightness_up`, ambiances).
  3. **Écrêtage automatique en temps réel** si la luminosité est augmentée depuis l'application mobile Twinkly, et adaptation dynamique de la borne `max` du curseur sur le widget Dashboard.

### 4. Programmateur Horaire Matériel (`/xled/v1/timer`), Groupes & Flash de Notification
- **Programmateur horaire matériel embarqué :** lecture et programmation directe des heures d'allumage et d'extinction autonomes dans le contrôleur Twinkly (`timer_set`, `timer_disable`, `timer_state`, `timer_on`, `timer_off`) depuis un scénario ou depuis le tiroir dédié du widget.
- **Flash de Notification Visuelle (`alert_flash`) :** commande dédiée aux scénarios domotiques (sonnette, alarme, fin de cycle) faisant clignoter l'éclairage Twinkly dans la couleur choisie (*Rouge*, *Bleu*, *Vert*, *Ambre*, *Blanc*) avant de restaurer automatiquement l'animation ou le mode précédent.

### 5. Widgets Personnalisés « Dark Glass » (Dashboard & Mobile - Charte `alt-erre` v1.2)
- **Aperçu Matriciel LED `58×58 px` animé** reflétant en temps réel l'état (allumé/éteint), la couleur `#RRGGBB` active ou le scintillement multicolore des modes *Movie / Effet / UDP Temps Réel*, avec badge de famille (`STRINGS`, `SQUARES`, `FLEX`, `LINE`, `CURTAIN`, `ICICLE`, `DOTS`, `TREE`).
- **9 thèmes de couleur par équipement** (*Noir / Dark Glass*, *Blanc / Light Glass*, *Bleu Profond*, *Cyan / Turquoise*, *Vert Émeraude*, *Ambre / Or*, *Orange / Cuivré*, *Rouge / Carmin*, *Violet / Améthyste*).
- **Micro-interactions tactiles** : onde lumineuse au clic (`.is-triggered`), rotation fluide du bouton *Rafraîchir* (`.is-refreshing`) et protection anti-double-clic (`.is-confirmed`).

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Toutes les commandes créées par le plugin sont utilisables directement dans les scénarios Jeedom sous la forme `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** (`binary`, `numeric`, `string`) : utilisables comme **déclencheurs** ou dans les conditions **`SI` / `TANT QUE`** (ex. `#[Salon][Sapin Twinkly][État]# == 1`).
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** avec paramètre selon leur sous-type (`action / other` sans argument, `action / slider` via `#slider#`, `action / select` via `#select#`, `action / color` via `#color#`, `action / message` via `#title#` et `#message#`).

Chaque équipement **Éclairage Twinkly** (`Strings`, `Curtain`, `Matrix Curtain`, `Squares`, `Flex`, `Line`, `Icicle`, `Cluster`, `Festoon`, `Dots`, `Candies`, `Spritzer`, `Pre-Lit Tree`) expose **77 commandes standardisées** (`42 info` + `35 action`) pilotées **100 % en local** via l'API `/xled/v1` et le flux UDP temps réel (port `7777`).

### 1. Équipement « Éclairage LED Twinkly » (Guirlandes, Rideaux, Panneaux `Squares` & Néons `Flex`)

#### Alimentation, Modes `xled`, Luminosité, Plafond Dynamique & Colorimétrie (`RGB` / `RGBW` / `AWW`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **En ligne** | `online` | `info / binary` | `1` = contrôleur Twinkly joignable en HTTP local sur le LAN, `0` = hors-ligne (historisé par défaut). |
| **État** | `power_state` | `info / binary` | `1` = allumé (`mode ≠ off`), `0` = éteint (historisé par défaut). |
| **Allumer** | `on` | `action / other` | Rallume l'éclairage en restaurant automatiquement le dernier mode actif mémorisé avant extinction (`movie`, `color`, `effect`, `playlist`). |
| **Éteindre** | `off` | `action / other` | Passe le contrôleur en `mode = off` et arrête tout flux temps réel UDP (`stop_rt`). |
| **Inverser alimentation** | `toggle` | `action / other` | Bascule entre `Allumer` et `Éteindre`. |
| **Mode actif** | `mode` | `info / string` | Code technique du mode `xled` actif (`movie`, `color`, `effect`, `playlist`, `rt`, `demo`, `off`). |
| **Mode** | `mode_label` | `info / string` | Libellé français du mode actif (ex. *Animation (Movie)*, *Couleur unie*, *Temps réel (UDP)*, *Éteint*). |
| **Sélectionner le mode** | `mode_select` | `action / select` | Bascule directement le mode matériel du contrôleur (`#select#` : `movie`, `color`, `effect`, `playlist`, `rt`, `demo`, `off`). |
| **Luminosité** | `brightness` | `info / numeric` | Niveau de luminosité courant en `%` (`0` à `100`). |
| **Luminosité niveau** | `brightness_set` | `action / slider` | Règle la luminosité matérielle (`#slider#` de `0` à `100 %`, plafonné par `brightness_max` ; allume automatiquement l'appareil si `> 0`, l'éteint si `0`). |
| **Luminosité +** | `brightness_up` | `action / other` | Augmente la luminosité par palier de `+10 %` sans dépasser `brightness_max`. |
| **Luminosité -** | `brightness_down` | `action / other` | Diminue la luminosité par palier de `-10 %` (jusqu'à `0 %`). |
| **Luminosité maximum** | `brightness_max` | `info / numeric` | Plafond dynamique de luminosité actif en `%` (`0` à `100`, défaut `100`). |
| **Luminosité maximum niveau** | `brightness_max_set` | `action / slider` | Définit le plafond dynamique par mode (`#slider#` de `0` à `100 %`, ex. `15` en mode *Cinéma* ou *Nuit*). Abaisse immédiatement la luminosité si elle dépasse le plafond et bride les hausses externes. |
| **Saturation** | `saturation` | `info / numeric` | Niveau de saturation chromatique en `%` (`0` à `100`). |
| **Saturation niveau** | `saturation_set` | `action / slider` | Règle la saturation matérielle `/xled/v1/led/out/saturation` (`#slider#` de `0` à `100 %`). |
| **Couleur** | `color_hex` | `info / string` | Couleur active au format hexadécimal `#rrggbb`. |
| **Définir couleur** | `color_set` | `action / color` | Bascule en mode `color` et applique la teinte `#color#` (`#RRGGBB`). |
| **Canal Blanc (RGBW)** | `white_level` | `info / numeric` | Intensité de la diode blanche dédiée (`0` à `255`) sur les modèles *Special Edition (`RGBW`)* et *Gold Edition (`AWW`)*. |
| **Définir canal blanc (RGBW)** | `white_set` | `action / slider` | Ajuste la composante blanche (`#slider#` de `0` à `255`) tout en conservant la teinte RVB courante. |
| **Température de blanc** | `color_temp` | `info / numeric` | Température de blanc active en Kelvin (`1800` à `6500 K`). |
| **Définir température de blanc (K)** | `color_temp_set` | `action / slider` | Applique un blanc calibré (`#slider#` de `1800` à `6500 K`) : interpolation native *Amber / Warm / Cold* sur `AWW`, dosage diode blanche + RVB sur `RGBW`, conversion planckienne sur `RGB`. |

#### Films / Animations Internes (`Movies`), Playlists, 27 Ambiances & Streaming Temps Réel UDP

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **ID Animation active** | `active_movie_id` | `info / numeric` | Identifiant numérique du film (`Movie`) actif dans la mémoire du contrôleur. |
| **Animation / Effet actif** | `active_movie` | `info / string` | Nom de l'animation, de la séquence playlist, de la couleur ou de l'ambiance en cours. |
| **Lancer une animation (Movie)** | `movie_select` | `action / select` | Active en mode `movie` un film stocké dans le contrôleur (`#select#` = ID synchronisé via `/xled/v1/movies`). |
| **Animation précédente** | `movie_prev` | `action / other` | Passe à l'animation précédente enregistrée dans le contrôleur. |
| **Animation suivante** | `movie_next` | `action / other` | Passe à l'animation suivante enregistrée dans le contrôleur. |
| **Ambiance active** | `active_preset` | `info / string` | Clé de la dernière ambiance intégrée sélectionnée (`warm_2200k`, `rt_aurora`, `effect_0`, etc.). |
| **Ambiance & Effet lumineux** | `preset_select` | `action / select` | Lance l'une des **27 ambiances intégrées** via `#select#` : blancs/couleurs (`warm_2200k`, `warm_2700k`, `neutral_4000k`, `cold_6500k`, `xmas_gold`, `xmas_red`, `xmas_green`, `ice_blue`, `cyan_lagoon`, `purple_amethyst`, `sunset_coral`, `cinema_dim`), **animations Temps Réel UDP 2D/3D** (`rt_aurora`, `rt_fireplace`, `rt_starlight`, `rt_xmas`, `rt_rainbow`, `rt_cyberpunk`, `rt_matrix_rain`, `rt_spiral_3d`, `rt_radar_sweep`, `rt_plasma_2d`) ou effets matériels (`effect_0` à `effect_4`). |
| **Téléverser une ambiance en mémoire interne** | `movie_upload_preset` | `action / select` | Génère selon la cartographie 2D/3D de l'appareil et téléverse en mémoire flash interne un film autonome (`#select#` : `aurora`, `fireplace`, `starlight`, `xmas`, `rainbow`, `cyberpunk`, `matrix_rain`, `spiral_3d`, `radar_sweep`, `plasma_2d`). |
| **Nombre d'animations** | `movies_count` | `info / numeric` | Nombre de films (`Movies`) actuellement stockés dans la mémoire flash du contrôleur. |
| **Mémoire animations utilisée** | `memory_used_pct` | `info / numeric` | Taux d'occupation de la mémoire interne d'animations en `%` (`0` à `100`). |
| **Trames mémoire disponibles** | `memory_free_frames` | `info / numeric` | Nombre de trames disponibles en mémoire flash pour de nouveaux téléversements. |
| **Cadence animation (FPS)** | `movie_fps` | `info / numeric` | Cadence nominale du film actif en `fps`. |
| **Vider la mémoire d'animations** | `movies_delete_all` | `action / other` | Supprime tous les films stockés dans la mémoire flash du contrôleur (`/xled/v1/movies`). |
| **Entrées de playlist** | `playlist_count` | `info / numeric` | Nombre d'entrées configurées dans la playlist matérielle. |
| **Séquence playlist active** | `active_playlist_item` | `info / string` | Nom de l'entrée de playlist en cours de lecture. |
| **Lancer une séquence de playlist** | `playlist_select` | `action / select` | Bascule en mode `playlist` et lance la séquence choisie (`#select#` = index de l'entrée). |
| **Séquence playlist précédente** | `playlist_prev` | `action / other` | Revient à l'entrée précédente de la playlist matérielle. |
| **Séquence playlist suivante** | `playlist_next` | `action / other` | Passe à l'entrée suivante de la playlist matérielle. |
| **Générer playlist avec toutes les animations** | `playlist_create_all` | `action / other` | Crée et active automatiquement une playlist matérielle enchaînant tous les films stockés (30 s par film). |
| **Vider la playlist matérielle** | `playlist_clear` | `action / other` | Efface la playlist interne du contrôleur (`/xled/v1/playlist`). |

#### Twinkly Music, Programmateur Horaire Matériel, Notification Visuelle & Diagnostic

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Mode Musical actif** | `music_enabled` | `info / binary` | `1` = réactivité musicale Twinkly Music active, `0` = inactive. |
| **Activer mode Musique** | `music_on` | `action / other` | Active la synchronisation musicale (`/xled/v1/music/enabled` → `1`). |
| **Désactiver mode Musique** | `music_off` | `action / other` | Désactive la synchronisation musicale (`/xled/v1/music/enabled` → `0`). |
| **Effet musical actif (Driver)** | `music_driver` | `info / string` | Nom du driver d'effet musical actif (ex. *Vu-Meter*, *Beat Hue*, *Sparkle*). |
| **Sélectionner l'effet musical** | `music_driver_select` | `action / select` | Sélectionne un driver musical et active le mode Musique (`#select#` = index du driver). |
| **Effet musical précédent** | `music_driver_prev` | `action / other` | Passe au driver musical précédent. |
| **Effet musical suivant** | `music_driver_next` | `action / other` | Passe au driver musical suivant. |
| **Ambiance musicale (Mood)** | `music_mood` | `info / string` | Ambiance musicale active (ex. *Party*, *Chill*, *Ambient*, *Dance*). |
| **Sélectionner l'ambiance musicale (Mood)** | `music_mood_select` | `action / select` | Change le jeu d'ambiances musicales (`/xled/v1/music/drivers/sets/current`, `#select#` = index). |
| **Programmateur horaire** | `timer_state` | `info / string` | Statut du programmateur autonome embarqué dans le contrôleur (*Actif* ou *Désactivé*). |
| **Heure allumage programmée** | `timer_on` | `info / string` | Heure d'allumage programmée dans le contrôleur au format `HH:MM` (ou `--:--`). |
| **Heure extinction programmée** | `timer_off` | `info / string` | Heure d'extinction programmée dans le contrôleur au format `HH:MM` (ou `--:--`). |
| **Programmer horaire (ON/OFF)** | `timer_set` | `action / message` | Programme le timer interne `/xled/v1/timer` : `#title#` = heure d'allumage (`HH:MM`, ex. `18:00`), `#message#` = heure d'extinction (`HH:MM`, ex. `23:30`). |
| **Désactiver programmateur horaire** | `timer_disable` | `action / other` | Désactive le timer matériel autonome du contrôleur (`time_on = -1`, `time_off = -1`). |
| **Flash de notification** | `alert_flash` | `action / select` | Fait clignoter l'éclairage deux fois puis restaure automatiquement le mode précédent (`#select#` : `red` *Alerte Rouge*, `blue` *Notification Bleue*, `green` *Confirmation Verte*, `amber` *Avertissement Ambre*, `white` *Flash Blanc Pur*). |
| **Cartographie spatiale** | `layout_type` | `info / string` | Type de topologie calibrée (`linear`, `2d` sur rideaux/panneaux `Squares`, `3d` sur sapins `Strings`/`Tree`). |
| **Dimensions Cartographie** | `layout_dimensions` | `info / string` | Dimensions ou ratio de la cartographie spatiale extraite de `/xled/v1/led/layout/full`. |
| **LEDs cartographiées** | `layout_mapped_leds` | `info / numeric` | Nombre de LEDs disposant de coordonnées spatiales `(x, y, z)` calibrées. |
| **Nombre de LEDs** | `led_count` | `info / numeric` | Nombre physique total de LEDs adressables du contrôleur (`64` à `1200+`). |
| **Profil LED** | `led_profile` | `info / string` | Architecture colorimétrique matérielle (`RGB`, `RGBW` ou `AWW`). |
| **Code produit** | `product_code` | `info / string` | Référence matérielle Twinkly (ex. `TWFL300STW`, `TWS250STP-B`, `TWQ064STW`). |
| **Version Firmware** | `firmware` | `info / string` | Version du firmware embarqué dans le contrôleur. |
| **Temps de fonctionnement (Uptime)** | `uptime` | `info / string` | Durée de fonctionnement du contrôleur depuis sa dernière mise sous tension. |
| **Cadence mesurée (FPS)** | `measured_fps` | `info / numeric` | Cadence de rafraîchissement réelle mesurée par le contrôleur en `fps`. |
| **Signal Wi-Fi** | `wifi_rssi` | `info / numeric` | Niveau de réception Wi-Fi du contrôleur en `dBm` (`-100` à `0`). |
| **Réseau Wi-Fi (SSID)** | `wifi_ssid` | `info / string` | Nom du réseau Wi-Fi (`SSID`) auquel le contrôleur est rattaché. |
| **Statut Cloud / MQTT** | `mqtt_broker` | `info / string` | État de connexion MQTT du contrôleur (purement informatif, le plugin fonctionnant 100 % en local). |
| **Rafraîchir** | `refresh` | `action / other` | Force une lecture immédiate de `/xled/v1/summary` et met à jour toutes les commandes. |
| **Renommer dans le contrôleur Twinkly** | `device_rename` | `action / message` | Modifie le nom interne stocké dans le contrôleur (32 caractères max via `#message#` ou `#title#`). |
| **Réinitialiser le contrôleur LED** | `led_reset` | `action / other` | Exécute une réinitialisation logicielle du driver LED matériel. |

---

### 2. Comportement en Groupe Synchronisé Twinkly (`Join` / `Sync` Maître & Esclaves)

Lorsque plusieurs équipements Twinkly (ex. plusieurs guirlandes `Strings` sur un sapin ou plusieurs dalles `Squares` / rideaux `Curtain`) sont associés en groupe dans l'écosystème Twinkly :
- Le plugin renseigne automatiquement les 5 commandes d'information de topologie ci-dessous sur chaque membre.
- **Routage transparent en scénario** : toute commande d'action lumineuse exécutée sur un équipement ayant le rôle **`slave`** est automatiquement redirigée vers l'équipement **`master`** du même `group_uid` (à l'exception des actions strictement individuelles `refresh`, `brightness_max_set`, `device_rename` et `led_reset`), et le retour d'état est répercuté instantanément sur tous les membres associés.

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario sur Groupes Synchronisés |
| :--- | :--- | :--- | :--- |
| **Associé en groupe** | `is_grouped` | `info / binary` | `1` si l'éclairage appartient à un groupe synchronisé Twinkly, `0` s'il est indépendant. |
| **Groupe Twinkly** | `sync_group` | `info / string` | Nom du groupe synchronisé Twinkly (ou `Aucun`). |
| **Rôle dans le groupe** | `group_role` | `info / string` | Rôle matériel du contrôleur dans la synchronisation : `master`, `slave` ou `none`. |
| **ID Groupe Twinkly** | `group_uid` | `info / string` | Identifiant unique (`UID`) du groupe Twinkly partagé par le maître et ses esclaves. |
| **Équipements associés** | `group_peers` | `info / string` | Liste des noms des autres équipements Jeedom membres du même groupe. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Ambiance Fêtes de Fin d'Année & Scène Musicale Festoon
- **Déclencheur** : Période festive ou activation de la scène de fête.
- **Action & Synergie** : Animations lumineuses scintillantes sur sapin ou rideau LED couplées aux playlists de fête.
- **Plugins complémentaires associés** :
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : éclairage d'ambiance harmonisé.
  - [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) & [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) : diffusion audio multiroom festive.
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : déclencheur de scène 1 clic sur TV.

### 2. Rideau LED Pixel Art & Jauge de Progression 3D
- **Déclencheur** : Impression 3D en cours sur imprimante Bambu Lab.
- **Action & Synergie** : Affichage visuel sur le panneau LED de l'état d'avancement de l'impression 3D Bambu Lab.
- **Plugins complémentaires associés** :
  - [Alt Print 3D (Bambu Lab)](https://alt-erre.github.io/jeedom-docs/altBambuLab/) : jauge d'avancement d'impression.

### 3. Immersion Gaming & Synchronisation Console
- **Déclencheur** : Allumage d'une console Xbox ou PlayStation.
- **Action & Synergie** : Vagues dynamiques aux couleurs de la PlayStation ou de la Xbox avec son multicanal d'immersion.
- **Plugins complémentaires associés** :
  - [Alt Contrôle Parental (PlayStation)](https://alt-erre.github.io/jeedom-docs/altPlaystation/) & [Alt Contrôle Parental (Xbox)](https://alt-erre.github.io/jeedom-docs/altXbox/) : synchronisation d'état de jeu.
  - [Alt AVR Control (Denon / Marantz)](https://alt-erre.github.io/jeedom-docs/altDenon/) : audio de jeu multicanal.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 4.3 et 4.8) :

- **Fonctionnement 100 % local (Zéro Cloud) :** Toutes les communications s'effectuent exclusivement sur votre réseau local (LAN/Wi-Fi) entre votre box Jeedom et vos contrôleurs Twinkly via le protocole local `xled` (HTTP REST port `80`, découverte UDP port `5555` et streaming temps réel UDP port `7777`). Aucun compte cloud Twinkly, identifiant personnel ni mot de passe externe n'est requis ni collecté.
- **Protection des secrets & Zéro secret dans `ps aux` :** Les jetons de session locale (`X-Auth-Token`) négociés par Challenge-Response sont conservés uniquement en mémoire/cache local Jeedom. La configuration transmise au démon Python utilise exclusivement le fichier temporaire `jeedom::getTmpFolder('altTwinkly') . '/devices.json'` verrouillé par des permissions strictes (`chmod 0600`) et supprimé automatiquement à l'arrêt du démon (`@unlink`). Aucune clé API (`--apikey`) ni jeton n'apparaît dans la liste des processus (`ps aux`) ou dans les journaux.
- **Mesures de sécurité réseau :**
  - Le socket de contrôle interne du démon Python écoute exclusivement sur l'interface de bouclage locale (`127.0.0.1`, port `55098` par défaut) et vérifie systématiquement la clé API interne Jeedom du plugin.
  - Il est recommandé d'attribuer une adresse IP fixe (bail DHCP statique) à chaque contrôleur Twinkly sur votre routeur et d'isoler vos objets connectés sur un réseau local privé protégé (WPA2/WPA3), sans jamais exposer les ports `80`, `5555` ou `7777` de vos contrôleurs Twinkly sur Internet.

---

## Auteur & Licence

- **Auteur :** Aurélien Léovant (`alt-erre`)
- **Copyright :** © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Ledworks S.r.l. / Twinkly).
- **Licence :** Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.
