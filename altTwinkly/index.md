# Plugin Jeedom - Alt Éclairages & Effets LED (Twinkly) (`altTwinkly`)

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés  
**Catégorie :** Objets connectés (`devicecommunication`) / Éclairages & Effets LED  

---

## Présentation

Le plugin **Alt Éclairages & Effets LED (Twinkly) (`altTwinkly`)** permet de découvrir, piloter et superviser **100 % en local** (sans aucun cloud, sans compte Twinkly externe et sans connexion Internet requise) l'ensemble des éclairages et décorations LED adressables **Twinkly Gen I, Gen II, Plus & Pro** :

- **Guirlandes, Rideaux & Gouttes lumineuses :** **Twinkly Strings** (`RGB`, *Special Edition* `RGBW`, *Gold Edition* `AWW`), **Twinkly Curtain**, **Twinkly Icicle**, **Twinkly Cluster**, **Twinkly Festoon**, **Twinkly Dots**, **Twinkly Candies**, **Twinkly Spritzer**
- **Panneaux Matriciels & Rubans Néon :** **Twinkly Squares** (panneaux muraux matriciels), **Matrix Curtain**, **Twinkly Flex**, **Twinkly Line**
- **Décorations, Sapins & Cimiers :** **Twinkly Pre-Lit Tree**, **Light Tree**, **Tree Topper (Étoile)**, **Wreath**, **Garland**
- **Synchronisation Musicale & Groupes :** Prise en charge de **Twinkly Music** (drivers d'effets et ambiances *Moods*) et détection automatique des **groupes multi-Twinkly** (*Maître / Esclave*)

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Architecture Bi-Mode 100 % Locale (Zéro Cloud)** : fonctionne immédiatement en **HTTP REST local direct** (`/xled/v1/...`, sans dépendance ni démon) ou avec le **Démon Python Temps Réel** assurant le suivi instantané (`/xled/v1/summary`) et le **streaming UDP 7777** (Gen I `v1` et Gen II `v3`).
- **Cartographie Spatiale 2D/3D & Téléversement en Mémoire Flash** : extrait les coordonnées `(x, y, z)` calibrées par caméra (`/xled/v1/led/layout/full`) pour projeter des animations spatiales 2D/3D en direct et les **enregistrer de façon permanente dans la mémoire flash** du contrôleur.
- **Association Multi-Twinkly (Maître / Esclave) & Routage Automatique** : croise automatiquement les identifiants de groupe (`group_uid`, ex. *Guirlande 600 LED + Étoile Tree Topper*), affiche les équipements liés sur le widget et redirige en toute transparence les commandes d'un Esclave vers son Maître.
- **Plafond Dynamique de Luminosité par Mode (`brightness_max` / `Max %`)** : bride la luminosité maximale par scénario (mode *Nuit* ou *Cinéma*) avec écrêtage temps réel et sélecteur rapide `Max 10%` à `Max 100%` sur le widget.
- **Gestion Complète des Playlists Matérielles, Température de Blanc (`1800 K` - `6500 K`) & Twinkly Music** : création automatique de playlists, curseur Kelvin calibré pour `RGB`/`RGBW`/`AWW`, programmateur horaire matériel et Flash d'alerte domotique.

---

## Aperçu de l'Interface & Guide Visuel Complet

![Vue d'ensemble des widgets Alt Éclairages & Effets LED (Twinkly) : Pilotage Dark Glass, Tiroir Avancé, Playlists, Groupes et Architecture 100 % Locale](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altTwinkly/assets/altTwinkly_market_01_widgets_overview.png)

| Widget Dashboard (Twinkly Flex · Thème Violet) | Tiroir Avancé, Playlists & Groupe Multi-Twinkly |
| :---: | :---: |
| ![Widget Dashboard Alt Twinkly Flex](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altTwinkly/assets/altTwinkly_widget_01_flex.png) | ![Widget Dashboard Alt Twinkly Strings avec tiroir avancé ouvert](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altTwinkly/assets/altTwinkly_widget_02_strings_drawer.png) |

### 1. Décryptage du Widget Dashboard (Capture 1 - Twinkly Flex)

1. **Barre de titre colorée & actions rapides (en-tête)** :
   - **Icône de famille & nom** : l'icône s'adapte automatiquement à la famille détectée (onde pour *Flex*, ampoule pour *Strings*, étoile pour *Tree Topper*, grille pour *Squares*...). La barre de titre peut être colorée automatiquement selon la catégorie Jeedom de l'équipement (ici *Lumière*, option `widgetCategoryHeader`).
   - **3 boutons arrondis** à droite :
     - **Horloge (`⏱`)** : déplie ou replie le **Tiroir Expert** (Programmateur, Playlist, Flash, Twinkly Music et Diagnostic).
     - **Alimentation (`⏻`)** : allume ou éteint l'équipement (cerclé de vert lorsqu'il est allumé).
     - **Rafraîchir (`↻`)** : force une lecture immédiate sur le contrôleur local.
2. **Carte d'état supérieure** :
   - **Vignette matricielle `58×58 px` & badge famille** (`FLEX`, `STRINGS`, `SQUARES`, `TOPPER`...) : reflète en direct l'état (allumé/éteint), la couleur active ou le scintillement multicolore des animations ; bascule automatiquement en **aperçu géométrique `<canvas>` 2D/3D** dès que la cartographie spatiale (`/xled/v1/led/layout/full`) a été synchronisée.
   - **Pastille d'état & badges** : pastille verte (allumé) ou ambrée (effet/playlist/UDP temps réel), badge du mode actif (`Animation (Movie)`, `Playlist`, `Couleur unie`...) et badge matériel (`288 LED RGB`, `600 LED RGB`).
   - **Titre actif & métadonnées** : nom de l'animation ou de la séquence en cours (`Night Sky`, `Playlist : France`), référence produit (`TWFL300STW`, `TWS600STP`) et état du programmateur horaire (`⏰ Désactivé` ou `18:00 -> 23:30`).
3. **Barre des 5 modes rapides** : bascule en un clic entre **`🎬 Anim.`** (*Animation enregistrée*), **`🎨 Couleur`** (*Couleur unie*), **`✨ Effet`** (*Effet intégré*), **`📋 Playlist`** (*Playlist matérielle*) et **`⚡ UDP RT`** (*Streaming Temps Réel UDP 7777*).
4. **Commandes de transport & bouton maître central** : boutons **`⏮` Précédent** / **`⏭` Suivant** (naviguent dans les animations enregistrées ou dans les séquences de la Playlist selon le mode actif) encadrant le bouton central d'alimentation **`💡`**.
5. **Barre de luminosité & Plafond dynamique (`Max %`)** :
   - Boutons `-10 %` / `+10 %`, curseur fluide (`0` à `100 %`) et affichage du pourcentage courant (`100%`).
   - **Sélecteur rapide `Max 100%`** à droite : permet de fixer directement depuis le Dashboard un plafond de luminosité (`Max 10%` à `Max 70%` par pas de `5 %`, ou `Max 100%` libre), mis en surbrillance ambrée dès qu'un bridage est actif.
6. **Palette chromatique & températures de blanc** :
   - **Barre couleur** : sélecteur HTML5 sur mesure à gauche suivi de **7 pastilles d'accès direct** (*Blanc Chaud 2700K*, *Or Impérial*, *Rouge Noël*, *Vert Sapin*, *Bleu Glacé*, *Cyan Lagon*, *Violet Améthyste*).
   - **Curseur `Blanc K` (`1800 K` à `6500 K`)** : ajuste la température de blanc (calibration planckienne sur `RGB`, dosage automatique de la diode blanche sur `RGBW`, interpolation native 3 canaux *Ambre / Blanc Chaud / Blanc Froid* sur `AWW` *Gold Edition*).
   - **Curseur `Blanc W` (`0` à `255`)** : pilote directement le canal blanc dédié sur les modèles compatibles `RGBW` / `AWW`.
7. **Sélecteurs d'animations et d'ambiances** :
   - **Liste des animations enregistrées (`Movies`)** (ex. `Snake 2`, `Sparkles`) : peuplée automatiquement lors de la synchronisation avec la mémoire interne du contrôleur.
   - **Catalogue d'ambiances & effets** (`- Choisir une ambiance ou un effet -`) : accès direct aux **27 ambiances calibrées**, effets matériels et **10 animations procédurales Temps Réel UDP 2D/3D**.

### 2. Décryptage du Tiroir Expert & des Groupes Multi-Twinkly (Capture 2 - Guirlande 600 LED)

En cliquant sur l'icône **Horloge** en haut à droite du widget, le **Tiroir Expert** se déplie et donne accès aux fonctions matérielles avancées visibles sur la capture de la guirlande `TWS600STP` (`600 LED RGB`) :

- **Badge d'association Multi-Twinkly (`🔗 Étoile (Esclave)`)** : affiché directement dans la carte d'état dès que deux appareils Twinkly partagent le même `group_uid` matériel (ici une guirlande `600 LED` en rôle **Maître** associée à un **Tree Topper** nommé `Étoile` en rôle **Esclave**).
- **Programmateur matériel (`HH:MM → HH:MM`)** : saisissez l'heure d'allumage et l'heure d'extinction autonomes stockées dans le contrôleur, puis cliquez sur **`OK`** (ou sur **`✕`** pour désactiver le programmateur).
- **Gestion de la Playlist matérielle** : choisissez directement une séquence dans la liste (`Séquence #1`...) ou cliquez sur **`📋 Auto`** pour générer et activer automatiquement une playlist séquentielle enchaînant toutes les animations stockées dans l'appareil.
- **Téléversement en Mémoire Flash (`⬆️ Flash`)** : sélectionnez n'importe quelle ambiance procédurale 2D/3D (ex. *Sauvegarder Aurore Boréale en mémoire*) et cliquez sur **`⬆️ Flash`** pour la compiler et l'enregistrer de façon permanente dans la mémoire interne du Twinkly (lecture autonome sans flux réseau continu).
- **Contrôle Twinkly Music** : deux listes déroulantes dédiées pour choisir le **Driver d'effet musical** (`Vu-Meter`, `Beat Hue`, `Sparkle`...) et l'**Ambiance / Mood** (`Party`, `Chill`, `Ambient`, `Dance`).
- **Barre de diagnostic & maintenance** :
  - Occupation de la mémoire flash (`💾 Flash: 0% (0 tr.)`) et géométrie active (`📐 Linéaire (1D)`, `2D` ou `3D`).
  - Bouton **`🔄 Reset LED`** : réinitialise logiciellement le bus du contrôleur LED (`/xled/v1/led/reset`) sans couper le Wi-Fi.
  - Pied de tiroir : **Adresse IP locale**, **cadence mesurée en FPS** (`⚡ 9.7 FPS`), **temps de fonctionnement (`Uptime`)** et résumé d'association (`Maître · Associé à : Étoile`).

### 3. Page de Configuration d'un Équipement (Capture 3 - Administration Desktop)

![Fiche de configuration d'équipement Alt Éclairages & Effets LED (Twinkly) : paramètres locaux xled, informations gestalt, cartographie 2D/3D et actions mémoire flash](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altTwinkly/assets/altTwinkly_config_03_equipement.png)

- **Barre d'actions supérieure** : le bouton bleu **`Synchroniser Profil & Animations (Movies)`** interroge en une seule opération `/xled/v1/gestalt`, `/xled/v1/movies`, `/xled/v1/playlist`, `/xled/v1/led/layout/full`, `/xled/v1/music/drivers` et `/xled/v1/mqtt/config` pour importer tout le profil matériel et toutes les animations.
- **Colonne gauche (Configuration & Apparence)** :
  - **Paramètres généraux** : Nom de l'équipement, Objet parent (pièce Jeedom), Catégorie (`Lumière`), options *Activer* et *Visible*.
  - **Paramètres locaux Twinkly (Protocole xled)** : Adresse IPv4 locale, Famille d'appareil (`Twinkly Flex`, `Strings`, `Squares`, `Tree Topper`...), Profil colorimétrique (`RGB`, `RGBW`, `AWW`), Nombre de LEDs, Mode de communication (*Par défaut*, *HTTP REST direct* ou *Démon Python UDP 7777*) et option **Routage Groupe Multi-Twinkly** (redirection transparente des commandes d'un Esclave vers le Maître du groupe).
  - **Apparence du Widget** : choix entre le widget personnalisé `alt-erre` et le widget Core v4, et sélection parmi les **9 thèmes de couleur** (*Noir / Dark Glass*, *Blanc / Light Glass*, *Bleu Profond*, *Cyan / Turquoise*, *Vert Émeraude*, *Ambre / Or*, *Orange / Cuivré*, *Rouge / Carmin*, *Violet / Améthyste*).
- **Colonne droite (Diagnostic Matériel, Cartographie 2D/3D & Maintenance)** :
  - **Informations matérielles détectées (`/xled/v1/gestalt`)** : Code produit (`TWFL300STW`), **Nom interne du contrôleur** avec bouton **`Renommer`** (`/xled/v1/device_name`), Adresse MAC, UUID matériel, Version Firmware & Famille matérielle (`D`/`F` Gen I, `G`/`M`/`P`/`S` Gen II), Dimensions Cartographie et encart **Association Multi-Twinkly** (affichant le rôle Maître/Esclave et un lien cliquable vers chaque équipement associé).
  - **Cartographie Spatiale 2D/3D, Mémoire Flash & Maintenance** : zone **`Aperçu Géométrie 2D/3D`** affichant le nuage de LEDs calibré, outil **`Téléverser en Mémoire Flash`** et 4 boutons d'actions matérielles directes (**`Créer Playlist auto`**, **`Vider Playlist`**, **`Vider Mémoire Flash`** et **`Reset Driver LED`**).

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** Développé et validé en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.0** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis réseau :**
  - Contrôleurs Twinkly connectés au même réseau local (LAN/Wi-Fi) que Jeedom (port TCP `80` pour l'API `/xled/v1/...`, UDP `5555` pour la découverte, UDP `7777` pour le streaming temps réel).
  - Bail DHCP statique (IP fixe) recommandé dans votre routeur pour chaque contrôleur Twinkly.
- **Matériels physiquement testés et validés par l'auteur :**
  - **Twinkly Flex** (`TWFL300STW` - 288 LED RGB, firmware `2.11.0`)
  - **Twinkly Strings 600 LED** (`TWS600STP` - 600 LED RGB) associé en groupe Maître/Esclave avec un **Twinkly Tree Topper (Étoile)**
- **Autres matériels compatibles (protocole local `xled`) :**
  - Ensemble de la gamme **Twinkly Gen I, Gen II, Plus & Pro** : *Strings* (`RGB`, `RGBW` Special Edition, `AWW` Gold Edition), *Squares*, *Matrix*, *Line*, *Curtain*, *Icicle*, *Cluster*, *Festoon*, *Dots*, *Candies*, *Spritzer*, *Pre-Lit Tree*, *Light Tree*, *Wreath*, *Garland* et *Twinkly Music*.

---

## Architecture Bi-Mode 100 % Locale (`xled` HTTP REST & Streaming UDP)

1. **Mode HTTP REST local direct (par défaut, sans dépendance ni démon) :**
   - Interroge et pilote directement chaque contrôleur Twinkly sur le port TCP local `80` via l'API locale `/xled/v1/...` en PHP natif (`cURL` + `sockets`).
   - Authentification locale automatique par **Challenge-Response cryptographique (`/xled/v1/login` + `/xled/v1/verify`)** avec mise en cache intelligente du jeton `X-Auth-Token` et renouvellement transparent en cas d'expiration.
   - **Fonctionnel immédiatement** dès l'activation du plugin, sans attendre l'installation de dépendances Python.
2. **Mode Démon Python Temps Réel & Streaming UDP (`resources/altTwinklyd.py` - Optionnel) :**
   - Maintient une supervision asynchrone haute fréquence (`2` à `10 s` paramétrable) sur l'endpoint unifié `/xled/v1/summary` et remonte **instantanément** à Jeedom tout changement effectué depuis l'application mobile Twinkly ou le bouton physique du contrôleur.
   - Assure la **génération et la diffusion fluide d'animations Temps Réel UDP 2D/3D (`mode: "rt"`, port UDP `7777`, protocole Gen I `v1` et Gen II `v3` à `15 FPS`)** pour animer vos guirlandes et panneaux avec des ambiances procédurales exclusives (*Aurore Boréale*, *Feu de Cheminée*, *Scintillement Or & Blanc*, *Noël Magique*, *Onde Arc-en-Ciel*, *Cyberpunk*, *Pluie Matrix 2D*, *Spirale Hélicoïdale 3D*, *Balayage Radar 2D*, *Onde Plasma 2D*).

---

## Installation & Mise en Route en 3 Étapes

1. Activez le plugin **Alt Éclairages & Effets LED (Twinkly)** dans Jeedom *(et lancez l'installation des dépendances si vous souhaitez utiliser le démon Temps Réel & Streaming UDP)*.
2. Rendez-vous dans **Plugins → Objets connectés → Alt Éclairages & Effets LED (Twinkly)** et cliquez sur **`Scanner le réseau Twinkly`** :
   - Le plugin diffuse un paquet Broadcast UDP (`\x01discover`) sur le port `5555`, détecte automatiquement tous vos contrôleurs Twinkly et crée les équipements Jeedom avec leur nom, IP, MAC, UUID, modèle, famille, profil LED et nombre de LEDs.
3. Ouvrez un équipement si besoin et cliquez sur **`Synchroniser Profil & Animations (Movies)`** pour importer ses animations enregistrées, sa playlist matérielle, sa cartographie spatiale 2D/3D et ses drivers Twinkly Music.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans le moteur de scénarios Jeedom, chaque commande s'appelle via `#[Objet][Équipement][Nom de la commande]#` :
- Les commandes **`info`** servent de **déclencheurs** ou de conditions **`SI`** (ex. `#[Salon][Guirlande][État]# == 1` ou `#[Salon][Guirlande][Associé en groupe]# == 1`).
- Les commandes **`action`** s'appellent dans les blocs **`ACTION`** avec leur paramètre associé : curseur numérique (`#slider#`), sélecteur de liste (`#select#`), sélecteur chromatique (`#color#` au format `#RRGGBB`) ou champs texte (`#title#` / `#message#`).

### Contrôleur LED Twinkly (`strings`, `flex`, `squares`, `line`, `curtain`, `icicle`, `dots`, `tree`, `topper`, `cluster`, `festoon`)

#### Commandes `info` (États, Groupes, Mémoire & Diagnostic)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario & valeurs |
| :--- | :--- | :--- | :--- |
| **En ligne** | `online` | `info / binary` | `1` si le contrôleur répond sur le réseau local, `0` sinon. |
| **État** | `power_state` | `info / binary` | `1` si l'éclairage est allumé, `0` s'il est éteint (`off`). |
| **Mode actif** | `mode` | `info / string` | Code technique du mode : `off`, `movie`, `color`, `effect`, `playlist`, `rt`, `demo`. |
| **Mode** | `mode_label` | `info / string` | Libellé lisible du mode (*Éteint*, *Animation (Movie)*, *Couleur unie*, *Effet intégré*, *Playlist*, *Temps réel (UDP)*). |
| **Luminosité** | `brightness` | `info / numeric` | Luminosité actuelle de `0` à `100 %`. |
| **Luminosité maximum** | `brightness_max` | `info / numeric` | Plafond dynamique de luminosité actif (`0` à `100 %`, défaut `100 %`). |
| **Saturation** | `saturation` | `info / numeric` | Saturation chromatique actuelle (`0` à `100 %`). |
| **Couleur** | `color_hex` | `info / string` | Couleur unie active au format `#rrggbb`. |
| **Canal Blanc (RGBW)** | `white_level` | `info / numeric` | Niveau du canal blanc dédié (`0` à `255`) sur modèles `RGBW` / `AWW`. |
| **Température de blanc** | `color_temp` | `info / numeric` | Température de blanc courante en Kelvin (`1800` à `6500 K`). |
| **ID Animation active** | `active_movie_id` | `info / numeric` | Identifiant numérique de l'animation (`Movie`) en cours. |
| **Animation / Effet actif** | `active_movie` | `info / string` | Nom de l'animation, de la séquence de playlist ou de l'ambiance en cours. |
| **Ambiance active** | `active_preset` | `info / string` | Identifiant de la dernière ambiance intégrée appliquée. |
| **Nombre d'animations** | `movies_count` | `info / numeric` | Nombre total d'animations enregistrées dans la mémoire flash. |
| **Mémoire animations utilisée** | `memory_used_pct` | `info / numeric` | Pourcentage d'occupation de la mémoire flash interne (`0` à `100 %`). |
| **Trames mémoire disponibles** | `memory_free_frames` | `info / numeric` | Nombre de trames encore disponibles en mémoire flash pour le téléversement. |
| **Cadence animation (FPS)** | `movie_fps` | `info / numeric` | Cadence nominale de l'animation active en images/seconde (`fps`). |
| **Entrées de playlist** | `playlist_count` | `info / numeric` | Nombre de séquences présentes dans la Playlist matérielle. |
| **Séquence playlist active** | `active_playlist_item` | `info / string` | Nom de la séquence actuellement jouée en mode Playlist. |
| **Cartographie spatiale** | `layout_type` | `info / string` | Type de géométrie calibrée (`1D`, `2D` ou `3D`) et origine (*Calibrée caméra* / *Par défaut*). |
| **Dimensions Cartographie** | `layout_dimensions` | `info / string` | Libellé synthétique de la cartographie spatiale chargée. |
| **LEDs cartographiées** | `layout_mapped_leds` | `info / numeric` | Nombre de points LED présents dans la carte spatiale 2D/3D. |
| **Nombre de LEDs** | `led_count` | `info / numeric` | Nombre total de LEDs du contrôleur (ex. `288`, `600`). |
| **Profil LED** | `led_profile` | `info / string` | Profil colorimétrique matériel (`RGB`, `RGBW` ou `AWW`). |
| **Code produit** | `product_code` | `info / string` | Référence matérielle Twinkly (ex. `TWFL300STW`, `TWS600STP`). |
| **Version Firmware** | `firmware` | `info / string` | Version logicielle du contrôleur (ex. `2.11.0`). |
| **Temps de fonctionnement (Uptime)** | `uptime` | `info / string` | Durée écoulée depuis le dernier redémarrage du contrôleur. |
| **Cadence mesurée (FPS)** | `measured_fps` | `info / numeric` | Cadence de rafraîchissement réelle mesurée par le contrôleur (`fps`). |
| **Signal Wi-Fi** | `wifi_rssi` | `info / numeric` | Qualité du signal Wi-Fi en `dBm`. |
| **Réseau Wi-Fi (SSID)** | `wifi_ssid` | `info / string` | Nom du réseau Wi-Fi auquel est connecté le contrôleur. |
| **Statut Cloud / MQTT** | `mqtt_broker` | `info / string` | Indique `100 % Local (Aucun broker)` ou l'hôte MQTT configuré. |
| **Programmateur horaire** | `timer_state` | `info / string` | État du programmateur matériel (`Désactivé` ou `HH:MM -> HH:MM`). |
| **Heure allumage programmée** | `timer_on` | `info / string` | Heure d'allumage programmée (`HH:MM` ou `--:--`). |
| **Heure extinction programmée** | `timer_off` | `info / string` | Heure d'extinction programmée (`HH:MM` ou `--:--`). |
| **Associé en groupe** | `is_grouped` | `info / binary` | `1` si l'appareil fait partie d'un groupe synchronisé multi-Twinkly, `0` sinon. |
| **Groupe Twinkly** | `sync_group` | `info / string` | Résumé du groupe (ex. `Maître · Associé à : Étoile` ou `Indépendant`). |
| **Rôle dans le groupe** | `group_role` | `info / string` | Rôle matériel dans le groupe : `master`, `slave` ou `none`. |
| **ID Groupe Twinkly** | `group_uid` | `info / string` | Identifiant unique partagé par tous les membres d'un même groupe. |
| **Équipements associés** | `group_peers` | `info / string` | Nom et rôle des autres équipements Jeedom associés au même groupe (ex. `Étoile (Esclave)`). |
| **Mode Musical actif** | `music_enabled` | `info / binary` | `1` si la synchronisation Twinkly Music est active, `0` sinon. |
| **Effet musical actif (Driver)** | `music_driver` | `info / string` | Nom du driver d'effet musical actif (ex. `Vu-Meter`). |
| **Ambiance musicale (Mood)** | `music_mood` | `info / string` | Nom de l'ambiance musicale active (ex. `Party`). |

#### Commandes `action` (Pilotage, Playlists, Flash, Musique & Maintenance)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Paramètres & comportement |
| :--- | :--- | :--- | :--- |
| **Rafraîchir** | `refresh` | `action / other` | Force une interrogation locale immédiate du contrôleur. |
| **Allumer** / **Éteindre** / **Inverser** | `on` / `off` / `toggle` | `action / other` | Pilote l'alimentation en restaurant automatiquement le dernier mode actif à l'allumage. |
| **Luminosité niveau** | `brightness_set` | `action / slider` | Règle la luminosité (`#slider#` de `0` à `100 %`, automatiquement bridée par `brightness_max`). |
| **Luminosité +** / **Luminosité -** | `brightness_up` / `brightness_down` | `action / other` | Augmente ou diminue la luminosité de `10 %` (dans la limite de `brightness_max`). |
| **Luminosité maximum niveau** | `brightness_max_set` | `action / slider` | Fixe le plafond maximal (`#slider#` de `0` à `100 %`) et abaisse immédiatement l'appareil s'il dépasse ce seuil. |
| **Saturation niveau** | `saturation_set` | `action / slider` | Règle la saturation chromatique (`#slider#` de `0` à `100 %`). |
| **Couleur** | `color_set` | `action / color` | Bascule en mode couleur unie avec la teinte `#color#` (`#RRGGBB`). |
| **Canal Blanc (RGBW) niveau** | `white_set` | `action / slider` | Règle le canal blanc dédié (`#slider#` de `0` à `255`) sur `RGBW` / `AWW`. |
| **Température de blanc niveau** | `color_temp_set` | `action / slider` | Applique une température de blanc (`#slider#` de `1800` à `6500 K`) adaptée au profil `RGB`, `RGBW` ou `AWW`. |
| **Changer de mode** | `mode_select` | `action / select` | Sélectionne le mode matériel (`#select#` : `movie`, `color`, `effect`, `playlist`, `rt`, `demo`, `off`). |
| **Lancer une animation (Movie)** | `movie_select` | `action / select` | Lance l'une des animations importées de la mémoire interne (`#select#`). |
| **Animation précédente** / **suivante** | `movie_prev` / `movie_next` | `action / other` | Passe à l'animation précédente ou suivante du catalogue interne. |
| **Lancer une séquence Playlist** | `playlist_select` | `action / select` | Active la Playlist matérielle à l'entrée choisie (`#select#`). |
| **Playlist précédente** / **suivante** | `playlist_prev` / `playlist_next` | `action / other` | Passe à la séquence précédente ou suivante de la Playlist matérielle. |
| **Créer Playlist auto (Toutes animations)** | `playlist_create_all` | `action / other` | Génère et active une Playlist matérielle enchaînant toutes les animations stockées (`30 s` par séquence). |
| **Vider la Playlist** | `playlist_clear` | `action / other` | Efface la Playlist matérielle du contrôleur (`DELETE /xled/v1/playlist`). |
| **Ambiance & Effet lumineux** | `preset_select` | `action / select` | Applique l'une des **27 ambiances calibrées**, effets intégrés ou animations **UDP 2D/3D** (`#select#`). |
| **Téléverser une ambiance en mémoire interne** | `movie_upload_preset` | `action / select` | Génère et téléverse l'ambiance 2D/3D choisie (`#select#`) dans la mémoire flash permanente du contrôleur. |
| **Vider la mémoire d'animations** | `movies_delete_all` | `action / other` | Supprime toutes les animations enregistrées dans la mémoire flash (`DELETE /xled/v1/movies`). |
| **Activer / Désactiver mode Musique** | `music_on` / `music_off` | `action / other` | Active ou désactive la synchronisation **Twinkly Music**. |
| **Sélectionner l'effet musical** | `music_driver_select` | `action / select` | Choisit le driver d'effet musical (`#select#`) et active le mode Musique. |
| **Effet musical précédent** / **suivant** | `music_driver_prev` / `music_driver_next` | `action / other` | Navigue entre les drivers d'effets musicaux disponibles. |
| **Sélectionner l'ambiance musicale (Mood)** | `music_mood_select` | `action / select` | Choisit le jeu d'ambiances musicales (`#select#` : *Party*, *Chill*, *Ambient*, *Dance*...). |
| **Programmer horaire (ON/OFF)** | `timer_set` | `action / message` | Programme le timer matériel : `#title#` = heure ON (`HH:MM`, ex. `18:00`), `#message#` = heure OFF (`HH:MM`, ex. `23:30`). |
| **Désactiver programmateur** | `timer_disable` | `action / other` | Désactive le programmateur horaire matériel du contrôleur. |
| **Flash de notification** | `alert_flash` | `action / select` | Fait clignoter l'éclairage dans la couleur choisie (`red`, `blue`, `green`, `amber`, `white`) puis restaure l'état initial. |
| **Renommer l'appareil (matériel)** | `device_rename` | `action / message` | Modifie le nom stocké dans le contrôleur Twinkly (`#message#`, 32 caractères max). |
| **Réinitialiser le driver LED** | `led_reset` | `action / other` | Réinitialise logiciellement le contrôleur LED (`/xled/v1/led/reset`) sans déconnecter le Wi-Fi. |

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 4.3 et 4.8) :

- **Fonctionnement 100 % local (Zéro Cloud) :** Toutes les communications s'effectuent exclusivement sur votre réseau local (LAN/Wi-Fi) entre votre box Jeedom et vos contrôleurs Twinkly via le protocole local `xled` (HTTP REST port `80`, découverte UDP port `5555` et streaming temps réel UDP port `7777`). Aucun compte cloud Twinkly, identifiant personnel ni mot de passe externe n'est requis ni collecté.
- **Protection des secrets & Zéro secret dans `ps aux` :** Les jetons de session locale (`X-Auth-Token`) négociés par Challenge-Response sont conservés uniquement en mémoire/cache local Jeedom. La configuration transmise au démon Python utilise exclusivement le fichier temporaire `jeedom::getTmpFolder('altTwinkly') . '/devices.json'` verrouillé par des permissions strictes (`chmod 0600`) et supprimé automatiquement à l'arrêt du démon (`@unlink`). Aucune clé API (`--apikey`) ni jeton n'apparaît dans la liste des processus (`ps aux`) ou dans les journaux. Les fichiers de cartographie spatiale (`data/layouts/`) sont protégés par `.htaccess` (`Require all denied`) et écrits en `chmod 0600`.
- **Mesures de sécurité réseau :**
  - Le socket de contrôle interne du démon Python écoute exclusivement sur l'interface de bouclage locale (`127.0.0.1`, port `55098` par défaut) et vérifie systématiquement la clé API interne Jeedom du plugin.
  - Il est recommandé d'attribuer une adresse IP fixe (bail DHCP statique) à chaque contrôleur Twinkly sur votre routeur et d'isoler vos objets connectés sur un réseau local privé protégé (WPA2/WPA3), sans jamais exposer les ports `80`, `5555` ou `7777` de vos contrôleurs Twinkly sur Internet.

---

## Auteur & Licence

- **Auteur :** Aurélien Léovant (`alt-erre`)
- **Copyright :** © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Ledworks S.r.l. / Twinkly).
- **Licence :** Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.
