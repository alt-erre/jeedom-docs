# Plugin Jeedom - Alt Robot Vacuum (Roborock) (`altRoborock`)

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés  
**Catégorie :** Automatisme / Robot Aspirateur & Laveur Connecté Local  

---

## Présentation

Le plugin **Alt Roborock** (`altRoborock`) permet de piloter en **100 % local** (sans dépendance au cloud ni limite de quota d'appels API en fonctionnement quotidien) les robots aspirateurs et laveurs **Roborock** et tout particulièrement :
- **Roborock S7 / S7+ / S7 MaxV / S7 MaxV Ultra / S7 Pro Ultra** (`roborock.vacuum.a15`, `a27`, `a62`, `a65`)
- **Roborock Qrevo Curv / Qrevo Edge / Qrevo Master / Qrevo Pro / Qrevo MaxV / Qrevo S** (`roborock.vacuum.a135`, `a134`, `a117`, `a104`, `a101`, `a75`)
- **Roborock S8 / S8 Pro Ultra / S8 MaxV Ultra** (`roborock.vacuum.a51`, `a70`, `a97`) ainsi que les séries **S5 Max, S6, Q5, Q7 Max, Q8 Max**.

Comme les plugins `altCambridgeAudio` et `altSiemens`, il repose sur un démon Python asynchrone léger (`resources/altRoborockd.py`) qui maintient une connexion **TCP locale chiffrée sur le port `58867`** directement avec chaque robot sur votre réseau local, en supportant nativement les deux générations de protocole local Roborock :
- **Protocole `1.0` (AES-128-ECB + CRC32)** - utilisé nativement par le **Roborock S7**, S5 Max, S6, Q7 Max…
- **Protocole `L01` (AES-256-GCM + Handshake `connect_nonce` / `ack_nonce` + CRC32)** - utilisé nativement par le **Roborock Qrevo Curv**, Qrevo Master, Qrevo Slim, S8 MaxV Ultra…
- **Négociation automatique (`auto`)** : bascule transparente entre `L01` et `1.0` selon le modèle et la réponse du robot.

---
### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Pilotage 100 % local LAN sans dépendance au cloud** : communication directe chiffrée en réseau local sur le port TCP `58867` prenant en charge les protocoles **1.0 (AES-128-ECB)** et **L01 (AES-256-GCM avec poignée de main nonce)** pour les séries S7, S8, Q, Qrevo et le modèle amiral **Qrevo Curv** (18 500 Pa, SmartPlan).
- **Assistant d'extraction ponctuelle de clé locale & sauvegarde hors-ligne** : obtention simple de la clé locale (`localKey`) via l'assistant intégré avec export/import permanent en fichier JSON hors-ligne, garantissant la pérennité totale de vos robots sans abonnement ni service tiers.
- **Nettoyage haute précision par pièce et par zone** : lancement de cycles personnalisés ciblés (segmentation par pièces avec 1x, 2x ou 3x passages, zones rectangulaires, coordonnées cibles, pilotage D-Pad manuel).
- **Contrôle et télémétrie complète des stations multifonctions** : lavage des serpillières à l'eau chaude jusqu'à 75 °C, séchage air chaud à 45 °C, auto-vidange du bac à poussière, niveaux des réservoirs d'eau propre et sale, et réinitialisation des compteurs d'entretien de la station.
- **Suivi rigoureux de l'usure des consommables** : brosses principale et latérale, filtre HEPA, capteurs optiques et compteurs cumulatifs réels.
- **Code propriétaire sans bibliothèque Copyleft** : implémentation native assurant la conformité totale aux exigences du Jeedom Market.

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis application & réseau :**
  - Le robot doit être appairé à l'application mobile officielle **Roborock** afin de permettre l'extraction unique de sa clé de chiffrement locale (`localKey`).
  - Robot et box Jeedom connectés au même réseau local (dialogue 100 % local sur le port TCP `58867` et découverte UDP `58866`).
- **Matériels physiquement testés et validés par l'auteur :**
  - **Roborock S7** (Protocole local `1.0` AES-128-ECB)
  - **Roborock Qrevo Curv** avec **Station Multifonction 3.0** (Protocole local `L01` AES-256-GCM)
- **Autres robots compatibles (protocoles locaux Roborock `1.0` & `L01`) :**
  - **Gamme Qrevo :** Qrevo Edge, Qrevo Master, Qrevo Slim, Qrevo Pro, Qrevo MaxV, Qrevo S, Qrevo.
  - **Gamme S :** S8, S8+, S8 Pro Ultra, S8 MaxV Ultra, S7+, S7 MaxV, S7 MaxV Ultra, S7 Pro Ultra, S6, S6 MaxV, S5 Max.
  - **Gamme Q :** Q5, Q5 Pro, Q7, Q7 Max, Q8 Max.

---

## Fonctionnalités dédiées aux Roborock S7 & Roborock Qrevo Curv

1. **Pilotage & Statut Temps Réel (`get_status`)** :
   - Démarrer (`start`), Pause (`pause`), Reprendre (`resume`), Arrêter (`stop`), Retour à la station (`charge`), Nettoyage localisé (`spot`), Localiser le robot (`find_me`)
   - État détaillé temps réel (*En charge*, *Nettoyage en cours*, *Nettoyage de pièce(s)*, *Vidange du bac à poussière*, *Lavage des serpillères*, *Séchage à l'air chaud*, *Retour à la station*…)
   - Niveau de batterie (`%`), surface nettoyée (`m²`), durée de session (`min`), code et message d'erreur détaillés

2. **Aspiration, Lavage VibraRise (S7) & Double Serpillère Rotative / SmartPlan IA (Qrevo Curv)** :
   - **Puissance d'aspiration (`fan_power`)** : *Silencieux (101)*, *Équilibré (102)*, *Turbo (103)*, *Max (104)*, *Désactivé / Lavage seul (105)*, *Personnalisé (106)*, ainsi que ***Max+ 18 500 Pa (108)*** et ***SmartPlan IA (110)*** sur **Qrevo Curv**
   - **Débit d'eau (`water_box_mode`)** : *Désactivé (200)*, *Faible (201)*, *Moyen (202)*, *Intense (203)*, *Personnalisé (204)*, *Débit sur mesure (207)* et ***SmartPlan IA (209)***
   - **Débit d'eau fin (`water_flow_custom`)** : Curseur de `1` à `30` pour le dosage précis des serpillères rotatives du **Qrevo Curv**
   - **Parcours de nettoyage (`mop_mode`)** : *Standard (300)*, *Approfondi / Deep (301)*, *Approfondi+ / Deep+ (303)*, *Rapide / Fast (304)*, *SmartPlan IA (306)*
   - **Gestion des tapis** : *Boost Tapis Auto* (`carpet_boost`) et *Comportement sur tapis* (`carpet_clean_mode` : *Éviter*, *Soulever les serpillères (VibraRise / Lift)*, *Ignorer*)

3. **Station Multifonction 3.0 (Qrevo Curv) & Station d'Auto-Vidange (S7+)** :
   - **Vidange automatique du bac à poussière** : Démarrer (`empty_bin_start`) / Arrêter (`empty_bin_stop`), Interrupteur d'auto-vidange automatique (`auto_empty_enabled`, `auto_empty_on`, `auto_empty_off`, `auto_empty_toggle`) et mode de vidange (`dust_collection_mode_select`)
   - **Lavage des serpillères à l'eau chaude (75 °C sur Qrevo Curv)** : Démarrer (`wash_mop_start`) / Arrêter (`wash_mop_stop`), mode de lavage (`wash_towel_mode_select`) et **Fréquence de lavage des serpillères (`smart_wash_interval` / `smart_wash_select`)** (*Par pièce*, *Toutes les 10 min*, *15 min*, *20 min*, *25 min*)
   - **Séchage à l'air chaud (45 °C)** : Démarrer (`dryer_start`), Arrêter (`dryer_stop`), durée de séchage (`2 h`, `3 h`, `4 h`), état du séchage (`is_drying`) et durée restante (`drying_remaining`)
   - **Diagnostic des réservoirs de la station (`dss`)** : Détection du type de station (`dock_type_label`), état du réservoir d'eau propre (`clean_water_ok`), du réservoir d'eau sale (`dirty_water_full`) et du sac à poussière (`dust_bag_ok`, `dock_status`)
   - **Consommables dédiés à la station** : Usure et remise à zéro du **Filtre d'eau de la station** (`strainer_percent` / `reset_strainer`), de la **Brosse haute vitesse de lavage** (`cleaning_brush_percent` / `reset_cleaning_brush`) et compteur du **Nombre de vidanges du sac à poussière** (`dust_collection_count`)

4. **Nettoyage par Pièces (Segments), Zones, Point Cible, Télécommande & Multi-Cartes (Étages)** :
   - Découverte automatique des pièces (`get_room_mapping`) et association avec les noms de pièces de votre domicile
   - Sélection directe d'une ou plusieurs pièces depuis le widget Dashboard ou par scénario (`clean_room_<id>`, `clean_segments` avec répétition `1x`, `2x` ou `3x`)
   - **Nettoyage de zone (`clean_zone`)** : lancement d'une ou plusieurs zones rectangulaires par coordonnées (`x1,y1,x2,y2[,repeat]`)
   - **Aller au point cible (`goto_target`)** : déplacement autonome du robot vers un point précis (`x,y`) par ex. près de la poubelle pour l'entretien
   - **Pilotage manuel télécommandé (`rc_start`, `rc_stop`, `rc_forward`, `rc_backward`, `rc_left`, `rc_right`)** : commandes directionnelles pas-à-pas en local (`app_rc_move`)
   - Gestion jusqu'à **4 cartes / étages** (`get_multi_maps_list`, sélecteur `map_select`)

5. **Consommables, Rapport du Dernier Cycle, IA, Confort & Diagnostic Réseau** :
   - Pourcentage d'usure restant et boutons de remise à zéro (`reset_*`) pour : *Brosse principale (300 h)*, *Brosse latérale (200 h)*, *Filtre lavable (150 h)*, *Capteurs (30 h)*, *Filtre à eau station*, *Brosse de lavage station*
   - **Rapport détaillé du dernier cycle (`get_clean_record`)** : Date/heure de début (`last_clean_start`) et de fin (`last_clean_end`), durée (`last_clean_duration`), surface (`last_clean_area`), cycle terminé sans interruption (`last_clean_complete`), origine du déclenchement (`last_clean_source` : *Application / Jeedom*, *Bouton physique*, *Programmation horaire*...) et type de nettoyage (`last_clean_type` : *Nettoyage global*, *Nettoyage de zone*, *Nettoyage de pièce(s)*)
   - Historique cumulé à vie : *Surface totale (`total_clean_area` en `m²`)*, *Temps total (`total_clean_time` en `h`)*, *Nombre total de cycles (`total_clean_count`)*
   - **Évitement d'obstacles IA (`Reactive AI`)** (`obstacle_avoidance`, `obstacle_avoidance_on/off/toggle`) et **LED d'état du robot** (`led_status`, `led_on/off/toggle`)
   - **Mode Ne Pas Déranger (DND) programmable** (`dnd_enabled`, `dnd_window`, `dnd_on/off`, `dnd_set` au format `HH:MM-HH:MM`) et **Recharge Heures Creuses** (`off_peak_charging`, `off_peak_window`, `off_peak_on/off`, `off_peak_set` au format `HH:MM-HH:MM`)
   - *Volume vocal (`0-100 %`)*, *Sécurité enfant (`child_lock`)*
   - **Diagnostic réseau Wi-Fi & matériel** : SSID Wi-Fi (`wifi_ssid`), signal Wi-Fi en `dBm` avec hystérésis (`wifi_rssi`), adresse MAC (`mac_address`) et numéro de série matériel (`serial_number`)
   - **Compatibilité native Kiosk TV 10-Foot (`altTvDashboard`)** : contrôle grand format à la télécommande TV (état, batterie, pièces, modes d'aspiration/eau et actions de station)

6. **Périmètre 100 % Local vs Fonctionnalités Cloud Roborock** :
   - **100 % en local (TCP `58867`)** : l'intégralité des commandes et informations ci-dessus fonctionne en autonomie complète sur votre réseau local, même si l'accès Internet du robot est bloqué dans votre routeur.
   - **Éléments dépendant par conception du Cloud Roborock (non sollicités en mode 100 % local)** :
     1. Le flux binaire de la **carte graphique 2D (`get_map_v1`)**, que le firmware Roborock compresse et publie exclusivement vers le broker MQTT Cloud Roborock (endpoint `301`).
     2. Le flux **vidéo/audio en direct de la caméra embarquée** (modèles *MaxV* / *Qrevo Curv*), qui transite par un serveur de signalisation P2P propriétaire Roborock.

---

## Récupération unique des clés locales (`localKey`) & Découverte LAN

Pour dialoguer en local sur le port TCP `58867`, chaque robot Roborock nécessite son identifiant unique (`DUID`) et sa clé de chiffrement locale de 16 caractères (`localKey`). Le plugin propose **3 méthodes** au choix :

1. **Assistant Roborock Cloud (1x - Code e-mail OTP ou Mot de passe)** :
   - Depuis la page du plugin, cliquez sur **Assistant Clés Locales**.
   - Saisissez l'adresse e-mail de votre compte Roborock, cliquez sur **1. Recevoir un code par e-mail**, puis saisissez le code à 6 chiffres reçu et cliquez sur **2. Récupérer mes robots & clés locales**.
   - Le plugin récupère automatiquement vos robots (`DUID`, `localKey`, modèle, firmware, protocole `1.0` ou `L01` et noms des pièces), les associe aux adresses IP détectées sur votre réseau local (broadcast UDP `58866` + sonde TCP `58867`) et crée les équipements dans Jeedom.
2. **Sauvegarde & Import JSON hors-ligne (`localKey`)** :
   - Dès que vos clés locales sont récupérées (ou à tout moment depuis l'onglet **Méthode 3 : Sauvegarder / Importer les clés (.json)** ou via le bouton **`.json`** sur la fiche d'un robot), vous pouvez **télécharger un fichier `.json` de sauvegarde** contenant vos `localKey`, `DUID`, modèle, protocole (`1.0` / `L01`), IP et pièces.
   - Conservez ce fichier `.json` de côté : en cas de réinstallation future de Jeedom, il vous suffira de l'importer dans l'onglet **Méthode 3** (ou d'importer un export `python-roborock` / `core.config_entries` Home Assistant) sans jamais avoir à vous reconnecter au Cloud Roborock.
   - **Validité permanente de la `localKey`** : tant que vous ne supprimez pas ou ne réappairez pas le robot dans l'application mobile Roborock (et que vous n'effectuez pas une réinitialisation Wi-Fi / usine du robot), sa `localKey` de 16 caractères et son `DUID` **ne changent jamais**. Votre fichier `.json` mis de côté restera donc valable indéfiniment.
3. **Saisie manuelle** :
   - Créez un équipement avec **Ajouter un robot** et renseignez directement son **Adresse IP**, son **DUID** et sa **Clé locale (`localKey`)**.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Toutes les commandes du robot et de sa station sont utilisables dans les scénarios Jeedom via `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** (`info / binary`, `info / numeric`, `info / string`) : utilisables comme **déclencheurs** ou dans les conditions **`SI` / `TANT QUE`**.
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** (`action / other` sans paramètre, `action / slider` via `#slider#`, `action / select` via `#select#`, `action / message` via `#message#`).

### 1. Robot Aspirateur & Laveur Roborock (Tous modèles : S7, S8, Q & Qrevo)

#### État général, Batterie, Alertes & Télémétrie de session

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Connecté en local** | `connected` | `info / binary` | `1` = session TCP locale chiffrée (`:58867`) établie avec le robot, `0` = injoignable. |
| **Protocole local actif** | `protocol_active` | `info / string` | Protocole LAN négocié : `1.0` (AES-128-ECB, ex. S7) ou `L01` (AES-256-GCM, ex. Qrevo Curv / S8 MaxV). |
| **Statut** / **Code statut** | `state` / `state_code` | `info / string` & `info / numeric` | Libellé traduit (*En charge*, *Nettoyage en cours*, *Lavage des serpillières*, *Retour à la station*...) et code numérique Roborock. |
| **En nettoyage** / **En pause** | `is_cleaning` / `is_paused` | `info / binary` | `1` lorsque le robot nettoie activement (`is_cleaning`) ou est mis en pause (`is_paused`). |
| **Sur la station** / **Retour station en cours** | `is_docked` / `is_returning` | `info / binary` | `1` lorsque le robot est posé sur sa base (`is_docked`) ou regagne la station (`is_returning`). |
| **Batterie** | `battery` | `info / numeric` | Niveau de charge de la batterie (`0` à `100 %`, historisé par défaut). |
| **Surface nettoyée** / **Durée nettoyage** | `clean_area` / `clean_time` | `info / numeric` | Surface parcourue (`m²`) et durée écoulée (`min`) sur la session en cours. |
| **En erreur** / **Code erreur** / **Erreur** | `is_error` / `error_code` / `error_label` | `info / binary`, `numeric`, `string` | Alerte de blocage matériel (`is_error = 1`), code d'anomalie et description traduite (*Roue suspendue*, *Brosse bloquée*, *Filtre obstrué*...). |
| **Message d'alerte** | `alert_message` | `info / string` | Synthèse lisible des alertes robot et station (réservoirs, sac, capteurs ou erreur active). |

#### Nettoyage Global, Nettoyage Ciblé par Pièce(s) / Zone / Point Cible & Multi-Cartes

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Nettoyer / Démarrer** | `start` | `action / other` | Lance un nettoyage complet du logement ou reprend le cycle (`app_start`). |
| **Pause** / **Arrêter** | `pause` / `stop` | `action / other` | Met le cycle en pause (`app_pause`) ou l'interrompt définitivement (`app_stop`). |
| **Retour à la station** | `dock` | `action / other` | Ordonne au robot de rentrer immédiatement se recharger sur sa station (`app_charge`). |
| **Nettoyage localisé (Spot)** | `spot` | `action / other` | Nettoie une zone carrée de `1,5 m × 1,5 m` autour de la position actuelle du robot (`app_spot`). |
| **Localiser le robot** / **Rafraîchir** | `find_me` / `refresh` | `action / other` | Fait parler le robot pour le retrouver (`find_me`) ou force la lecture immédiate des états et pièces (`refresh`). |
| **Nombre de passages** / **Choisir Passages (1x/2x/3x)** | `clean_repeat` / `clean_repeat_select` | `info / numeric` & `action / select` | Définit le nombre de passages appliqué aux nettoyages par pièce(s) et par zone (`#select#` : `1` = *1 passage (1x)*, `2` = *2 passages (2x)*, `3` = *3 passages (3x)*). |
| **Nettoyer `<Nom de la pièce>`** | `clean_room_<ID>` | `action / other` | Commandes créées automatiquement pour chaque pièce découverte (ex. `clean_room_16` *Nettoyer Cuisine*, `clean_room_17` *Nettoyer Salon*), appliquant le nombre de passages `clean_repeat`. |
| **Nettoyer Pièce(s) (IDs)** | `clean_segments` | `action / message` | Nettoie simultanément une liste d'identifiants de pièces passée dans `#message#` (ex. `16,17,19`), avec répétition `clean_repeat`. |
| **Nettoyer Zone (x1,y1,x2,y2,passages)** | `clean_zone` | `action / message` | Nettoie une ou plusieurs zones rectangulaires séparées par `;` dans `#message#` (ex. `24500,25100,26800,27400,2`). |
| **Aller au point cible (x,y)** | `goto_target` | `action / message` | Déplace le robot vers les coordonnées `x,y` indiquées dans `#message#` (ex. `25500,26200` près de la poubelle pour vider le bac). |
| **Carte active** / **Changer de carte / étage** | `active_map` / `map_select` | `info / string` & `action / select` | Nom de la carte courante et bascule entre les étages mémorisés (`load_multi_map`, jusqu'à 4 cartes). |

#### Puissance d'Aspiration, Débit d'Eau, Parcours & Gestion des Tapis

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Puissance d'aspiration** / **Code aspiration** | `fan_power` / `fan_power_code` | `info / string` & `info / numeric` | Mode d'aspiration actif et code numérique (`101` à `110`). |
| **Choisir Aspiration** | `fan_power_select` | `action / select` | Sélectionne la puissance (`#select#` : `101` = *Silencieux*, `102` = *Équilibré*, `103` = *Turbo*, `104` = *Max*, `105` = *Désactivé (Lavage seul)*, `106` = *Personnalisé (Par pièce)* ; + sur profil **Qrevo Curv** : `108` = *Max+* 18 500 Pa et `110` = *SmartPlan IA*). |
| **Aspiration Silencieux / Équilibré / Turbo / Max / Désactivée** | `fan_quiet`, `fan_balanced`, `fan_turbo`, `fan_max`, `fan_off` | `action / other` | Raccourcis directs de puissance d'aspiration pour les scénarios (+ `fan_max_plus` et `fan_smartplan` sur **Qrevo Curv**). |
| **Niveau d'eau** / **Code niveau d'eau** | `water_box_mode` / `water_box_mode_code` | `info / string` & `info / numeric` | Intensité d'humidification active et code (`200` à `209`). |
| **Choisir Niveau d'eau** | `water_mode_select` | `action / select` | Règle le débit d'eau (`#select#` : `200` = *Désactivé*, `201` = *Faible*, `202` = *Moyen*, `203` = *Intense*, `204` = *Personnalisé (Par pièce)* ; + sur **Qrevo Curv** : `207` = *Sur mesure (1-30)* et `209` = *SmartPlan IA*). |
| **Eau Désactivée / Faible / Moyen / Intense** | `water_off`, `water_low`, `water_medium`, `water_high` | `action / other` | Actions directes de niveau d'eau (+ `water_smartplan` sur **Qrevo Curv**). |
| **Débit d'eau sur mesure (1-30)** / **Régler Débit d'eau (1-30)** | `water_custom_level` / `water_custom_set` | `info / numeric` & `action / slider` | Dosage fin des serpillières rotatives de `1` à `30` via `#slider#` (spécifique profil **Qrevo Curv**). |
| **Mode de parcours** *(+ Code)* / **Choisir Parcours** | `mop_mode` / `mop_mode_select` | `info / string` & `action / select` | Trajectoire de lavage (`#select#` : `300` = *Standard*, `301` = *Approfondi*, `303` = *Approfondi+*, `302` = *Personnalisé* ; + `304` = *Rapide* et `306` = *SmartPlan IA* sur **Qrevo Curv**). |
| **Réservoir d'eau installé** / **Support serpillière installé** | `water_box_installed` / `mop_installed` | `info / binary` | `1` = module réservoir ou patins de lavage enclenchés sur le robot. |
| **Boost Tapis** / **Boost Tapis On / Off / Basculer** | `carpet_boost` / `carpet_boost_on`, `carpet_boost_off`, `carpet_boost_toggle` | `info / binary` & `action / other` | Surpuissance automatique lors de la montée sur un tapis. |
| **Comportement Tapis** / **Choisir Comportement Tapis** | `carpet_clean_mode` / `carpet_clean_mode_select` | `info / string` & `action / select` | Gestion des serpillières sur tapis (`#select#` : `0` = *Éviter les tapis*, `1` = *Lever la serpillière (VibraRise / Lift)*, `2` = *Ignorer (Aspirer et laver)*). |

#### Options IA, Confort, Consommables Robot, Rapport du Dernier Cycle & Télécommande

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Évitement obstacles IA** *(+ On / Off / Basculer)* | `obstacle_avoidance`, `obstacle_avoidance_on`, `obstacle_avoidance_off`, `obstacle_avoidance_toggle` | `info / binary` & `action / other` | État et pilotage de la détection d'obstacles *Reactive AI*. |
| **LED d'état du robot** *(+ Allumer / Éteindre / Basculer)* | `led_status`, `led_on`, `led_off`, `led_toggle` | `info / binary` & `action / other` | Éclairage du voyant supérieur du robot (pratique la nuit). |
| **Sécurité enfant** *(+ On / Off / Basculer)* | `child_lock`, `child_lock_on`, `child_lock_off`, `child_lock_toggle` | `info / binary` & `action / other` | Verrouillage des boutons physiques du robot. |
| **Ne pas déranger (DND)** / **Plage horaire DND** | `dnd_enabled` / `dnd_window` | `info / binary` & `info / string` | État du mode silencieux nocturne et plage active (ex. `22:00-08:00`). |
| **Activer Ne pas déranger (22h-08h)** / **Désactiver Ne pas déranger** / **Régler Plage DND (HH:MM-HH:MM)** | `dnd_on` / `dnd_off` / `dnd_set` | `action / other` & `action / message` | Active/coupe le DND ou programme une plage personnalisée `HH:MM-HH:MM` dans `#message#` (ex. `21:30-07:30`). |
| **Recharge Heures Creuses** / **Plage Heures Creuses** | `off_peak_charging` / `off_peak_window` | `info / binary` & `info / string` | Optimisation de la recharge sur tarif heures creuses. |
| **Activer Recharge Heures Creuses (22h-06h)** / **Désactiver Recharge Heures Creuses** / **Régler Plage Heures Creuses (HH:MM-HH:MM)** | `off_peak_on` / `off_peak_off` / `off_peak_set` | `action / other` & `action / message` | Programme la recharge différée (`22h-06h` avec `off_peak_on`, ou `HH:MM-HH:MM` dans `#message#` avec `off_peak_set`). |
| **Volume vocal** / **Régler Volume vocal** | `sound_volume` / `sound_volume_set` | `info / numeric` & `action / slider` | Volume des annonces vocales du robot (`#slider#` de `0` à `100 %`). |
| **Brosse principale / Brosse latérale / Filtre HEPA / Capteurs** | `main_brush_percent`, `side_brush_percent`, `filter_percent`, `sensor_percent` *(+ `*_hours_left`)* | `info / numeric` | Pourcentage de vie restant (`%`) et autonomie restante en heures (`h`) de chaque consommable du robot. |
| **Réinitialiser Brosse principale / Brosse latérale / Filtre HEPA / Capteurs** | `reset_main_brush`, `reset_side_brush`, `reset_filter`, `reset_sensors` | `action / other` | Remet à `100 %` le compteur d'usure après remplacement ou nettoyage. |
| **Dernier cycle - Début / Fin / Durée / Surface / Terminé avec succès / Source de départ / Mode** | `last_clean_start`, `last_clean_end`, `last_clean_duration`, `last_clean_area`, `last_clean_complete`, `last_clean_source`, `last_clean_type` | `info / string`, `numeric`, `binary` | Rapport complet du dernier nettoyage achevé (`min`, `m²`, succès `0/1`, origine du départ et type de cycle). |
| **Surface totale nettoyée / Temps total de nettoyage / Nombre total de nettoyages** | `total_clean_area`, `total_clean_time`, `total_clean_count` | `info / numeric` | Compteurs cumulés sur toute la durée de vie du robot (`m²`, `h`, cycles). |
| **Réseau Wi-Fi (SSID)** / **Signal Wi-Fi (RSSI)** / **Adresse MAC** / **Numéro de série** | `wifi_ssid`, `wifi_rssi`, `mac_address`, `serial_number` | `info / string` & `numeric` | Diagnostic radio (`dBm`) et identifiants matériels. |
| **Télécommande manuelle - Activer / Quitter / Avancer / Reculer / Tourner à gauche / Tourner à droite** | `rc_start`, `rc_stop`, `rc_forward`, `rc_backward`, `rc_left`, `rc_right` | `action / other` | Déplacement pas-à-pas télécommandé en local. |

### 2. Commandes de la Station d'Accueil (Auto-Videuse S7+ & Multifonction Ultra / Qrevo)

Ces commandes pilotent l'extraction de poussière (stations **Auto-Empty Dock S7+ / Q7+ / S8+**) ainsi que le lavage à l'eau chaude et le séchage à l'air chaud des serpillières (stations **RockDock Ultra & Multifonction 3.0 Qrevo / Qrevo Curv / S8 MaxV Ultra**) :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Type de station** / **Statut station** | `dock_type_label` / `dock_status` | `info / string` | Modèle de station détecté et diagnostic global de la base (*OK*, *Réservoir eau propre vide*, *Bac eau sale plein*...). |
| **Bac eau propre OK** | `clean_water_ok` | `info / binary` | `1` = niveau d'eau propre suffisant dans la station, `0` = réservoir vide ou retiré (stations Ultra / Qrevo). |
| **Bac eau sale plein** | `dirty_water_full` | `info / binary` | `1` = réservoir d'eaux usées plein à vider, `0` = normal (stations Ultra / Qrevo). |
| **Sac à poussière OK** | `dust_bag_ok` | `info / binary` | `1` = sac à poussière présent et opérationnel, `0` = sac absent ou plein. |
| **Vidage poussière en cours** | `is_emptying_bin` | `info / binary` | `1` pendant l'aspiration du bac du robot vers le sac de la station. |
| **Vider le bac à poussière** / **Arrêter vidage poussière** | `empty_bin_start` / `empty_bin_stop` | `action / other` | Déclenche ou interrompt immédiatement l'auto-vidange à la station (`app_start_collect_dust`). |
| **Vidange auto activée** *(+ Activer / Désactiver / Basculer)* | `auto_empty_enabled`, `auto_empty_on`, `auto_empty_off`, `auto_empty_toggle` | `info / binary` & `action / other` | Active ou suspend la vidange automatique en fin de cycle (utile la nuit pour éviter le bruit de turbine). |
| **Mode vidage auto** / **Choisir Mode vidage auto** | `dust_collection_mode` / `dust_collection_mode_select` | `info / string` & `action / select` | Puissance d'extraction (`#select#` : `0` = *Intelligent*, `1` = *Léger*, `2` = *Équilibré*, `3` = *Max*, `4` = *Désactivé*). |
| **Lavage serpillières en cours** | `is_washing_mop` | `info / binary` | `1` pendant le cycle de lavage des patins à la station. |
| **Laver les serpillières (Station)** / **Arrêter lavage serpillières** | `wash_mop_start` / `wash_mop_stop` | `action / other` | Lance ou stoppe le nettoyage des serpillières sur la station (`app_start_wash`). |
| **Mode lavage serpillières** / **Choisir Mode lavage serpillières** | `wash_towel_mode` / `wash_towel_mode_select` | `info / string` & `action / select` | Intensité du lavage en station (`#select#` : `0` = *Éco / Léger*, `1` = *Équilibré / Moyen*, `2` = *Intense / Approfondi*, `3` = *Intelligent (Smart)*). |
| **Fréquence retour lavage serpillières** / **Choisir Fréquence retour lavage** | `smart_wash_interval` / `smart_wash_select` | `info / string` & `action / select` | Cadence de retour à la station en cours de ménage (`#select#` : `0` = *Par pièce*, `10` = *Toutes les 10 min*, `15` = *15 min*, `20` = *20 min*, `25` = *25 min*). |
| **Séchage air chaud en cours** / **Temps séchage restant** | `is_drying` / `drying_remaining` | `info / binary` & `info / numeric` | État du séchage à 45 °C (`0`/`1`) et temps restant avant arrêt (`min`). |
| **Démarrer séchage air chaud** / **Arrêter séchage air chaud** | `dryer_start` / `dryer_stop` | `action / other` | Lance ou coupe manuellement la soufflerie d'air chaud de la station. |
| **Durée séchage configurée** / **Choisir Durée séchage** | `dryer_duration` / `dryer_duration_select` | `info / numeric` & `action / select` | Durée cible du cycle de séchage (`#select#` : `2` = *2 heures*, `3` = *3 heures*, `4` = *4 heures*). |
| **Filtre à eau station restant** / **Réinitialiser Filtre à eau station** | `strainer_percent` / `reset_strainer` | `info / numeric` & `action / other` | État d'encrassement (`%`) et remise à zéro de la crépine d'eau de la station. |
| **Brosse d'entretien station restante** / **Réinitialiser Brosse d'entretien station** | `cleaning_brush_percent` / `reset_cleaning_brush` | `info / numeric` & `action / other` | Usure restante (`%`) et remise à zéro de la brosse haute vitesse de lavage de la station. |
| **Compteur vidanges sac station** | `dust_collection_count` | `info / numeric` | Nombre total d'extractions effectuées dans le sac à poussière de la station. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Nettoyage Automatique Intégral en l'Absence des Occupants
- **Déclencheur** : Départ de la maison confirmé par serrure, alarme et véhicule.
- **Action & Synergie** : Démarrage du cycle complet dès que le départ est acté par la serrure, l'alarme et l'éloignement de la voiture.
- **Plugins complémentaires associés** :
  - [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) : confirmation de fermeture de porte d'entrée.
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : coordination d'alarme et luminosité ambiante.
  - [Alt Électromobilité & Charge (Tesla)](https://alt-erre.github.io/jeedom-docs/altTesla/) : confirmation d'éloignement du foyer.

### 2. Retour Anticipé à la Base avant l'Arrivée de la Famille
- **Déclencheur** : Approche d'un membre du foyer en transit ou en voiture.
- **Action & Synergie** : Ordre de retour immédiat au dock 10 minutes avant le retour pour trouver des sols propres et secs.
- **Plugins complémentaires associés** :
  - [Alt Transports & Mobilités Urbaines](https://alt-erre.github.io/jeedom-docs/altTransit/) & [Alt Électromobilité & Charge (Tesla)](https://alt-erre.github.io/jeedom-docs/altTesla/) : anticipation de l'heure d'arrivée.

### 3. Nettoyage Rapide de la Cuisine après la Préparation des Repas
- **Déclencheur** : Fin d'utilisation de la machine à café ou cuisson terminée.
- **Action & Synergie** : Aspiration ciblée de la zone cuisine après l'utilisation de la machine à café ou la cuisson.
- **Plugins complémentaires associés** :
  - [Alt Café & Home Connect (Siemens)](https://alt-erre.github.io/jeedom-docs/altSiemens/) : déclencheur de fin d'activité en cuisine.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 4.3 et 4.8) :

- **Pilotage 100 % local chiffré** : En fonctionnement normal, toutes les communications entre Jeedom et vos robots Roborock s'effectuent directement sur votre réseau local via le port TCP `58867` chiffré en **AES-128-ECB** (Protocole `1.0`) ou **AES-256-GCM** (Protocole `L01`), sans aucune dépendance au cloud Roborock.
- **Avis de confidentialité (Assistant Roborock Cloud & Clés locales)** :
  - **Utilisation éphémère de l'Assistant Cloud** : Si vous utilisez l'assistant intégré pour récupérer vos clés locales (`localKey`), votre code de vérification à usage unique (OTP) ou votre mot de passe est transmis au script local via un fichier temporaire protégé (`chmod 0600`) immédiatement détruit après lecture (`@unlink`). Il n'est **jamais** passé en argument de ligne de commande (`ps aux`) ni enregistré dans les logs ou la base de données Jeedom. **Aucun jeton d'authentification Cloud (`token` / `rriot`) n'est conservé** après l'importation des équipements.
  - **Stockage sécurisé des clés locales (`localKey`)** : Les clés locales de 16 caractères ne servent qu'au chiffrement local LAN avec vos robots. Elles sont stockées dans la configuration de l'équipement Jeedom, masquées dans l'interface et les logs, et transmises au démon Python via un fichier temporaire sécurisé dans `jeedom::getTmpFolder('altRoborock')` (`chmod 0600`, supprimé dès l'arrêt du démon). Tout répertoire interne de profils (`data/profiles/`) est protégé contre l'accès HTTP direct par un fichier `.htaccess` (`Require all denied`).
  - Toutes ces données sont supprimées lors de la suppression de l'équipement ou de la désinstallation du plugin.
- **Mesures de sécurité réseau** :
  - Le démon écoute uniquement en local sur `127.0.0.1` (port `55093` par défaut) et vérifie systématiquement la clé API interne Jeedom (`jeedom::apiAccess`).
  - Attribuez un bail DHCP statique (IP fixe) à vos robots Roborock sur votre routeur local et n'exposez jamais les ports `58866` / `58867` de vos robots sur Internet.
  - **Isolation WAN / VLAN IoT** : vous pouvez couper l'accès Internet sortant de vos robots Roborock dans le pare-feu de votre routeur ; veillez simplement à autoriser le port **UDP `123` (NTP)** vers votre routeur local afin que le robot puisse synchroniser son horloge interne après un redémarrage électrique (le chiffrement local Roborock dérivant ses clés de session à partir de l'horodatage Unix).

---

## Auteur & Licence

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Copyright** : © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Beijing Roborock Technology Co., Ltd.).
- **Licence** : Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.
