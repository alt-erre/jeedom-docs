# Alt Caméras & Sécurité (Arlo) (`altArlo`)

Plugin pour **Jeedom v4** permettant l'intégration complète, la supervision en temps réel (SSE) et le pilotage de l'écosystème de sécurité connectée **Arlo** : stations de base **SmartHub**, caméras sans fil et sur secteur (**Arlo Pro**, **Pro 2**, **Pro 3**, **Pro 4**, **Pro 5S 2K**, **Ultra / Ultra 2 4K**, **Essential**), projecteurs **Arlo Pro 3 Floodlight**, sonnettes vidéo (**Arlo Video Doorbell**) et **Arlo Baby**.

> **Mention légale sur les marques :** *Arlo, Arlo Pro, Arlo Ultra, Arlo Essential et SmartHub sont des marques déposées d'Arlo Technologies, Inc., citées uniquement à titre de référence nécessaire pour indiquer la destination et la compatibilité matérielle de ce plugin indépendant.*

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Double authentification 2FA 100 % autonome et résiliente** : renouvellement automatique de session sans aucune intervention humaine via le modem 4G interne/USB de Jeedom (lecture sécurisée des SMS) ou par relève de courriels IMAP SSL.
- **Flux d'événements temps réel continu Server-Sent Events (SSE)** : latence de détection sub-100 ms sur mouvements, détections audio et sonnettes sans sollicitation agressive des serveurs ni décharge inutile des batteries.
- **Prise en charge intégrale des modes personnalisés (*Custom Modes*)** : détection et pilotage direct des modes utilisateur créés dans Arlo en plus des modes standards Armé, Désarmé et Planning.
- **Préservation active du stockage flash eMMC** : traitement des captures d'instantanés et flux directs en mémoire vive `tmpfs` (`/tmp/jeedom/altArlo`), évitant l'usure prématurée des cellules de stockage des box comme la Jeedom Luna.
- **Sécurité Zero-Secret** : stockage chiffré des jetons sous permissions strictes `0600` et masquage absolu de toute information sensible dans `ps aux`.

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis techniques & compte Arlo :**
  - Connexion Internet active (flux temps réel Cloud SSE Arlo `/hmsweb/client/subscribe`) et paquet `ffmpeg` (installé automatiquement par les dépendances pour le flux Direct Live et la conversion H.264).
  - **Recommandation importante :** créer un **compte invité Arlo dédié à Jeedom** (*Paramètres → Autoriser l'accès* dans l'app Arlo) avec droits d'administration afin d'éviter toute déconnexion mutuelle avec votre smartphone (Arlo n'autorisant qu'une session SSE active par compte).
  - Pour le renouvellement automatique 2FA tous les 14 jours : accès IMAP SSL à la boîte mail du compte invité ou réception SMS sur le modem 4G de la box Jeedom.
- **Matériels physiquement testés et validés par l'auteur :**
  - **Stations de base & SmartHubs :** **Arlo SmartHub `VMB5000r4`**, **Station de base `VMB3010r2`**.
  - **Caméras :** **Arlo Pro 5 (`H53`)**, **Arlo Ultra (`H7` et `H10`)**, **Arlo Pro 4 (`H4`)**, **Arlo Pro 2 (`H5`)**, **Arlo Wire-Free (`H7` et `H11`)**.
  - **Projecteur Floodlight :** **Arlo Pro 3 Wire-Free Floodlight (`H6` / `FB1001B`)**.
  - **Sonnette vidéo :** **Arlo Essential Video Doorbell Wire-Free**.
  - **Caméra intérieure / Babyphone :** **Arlo Baby Cam (`ABC1000r7`)**.
- **Autres équipements compatibles (même API Arlo HMSWeb) :**
  - Bases `VMB3000`, `VMB4000`, `VMB4500`, `VMB4540`, ainsi que les gammes Arlo Pro, Pro 3, Ultra 2, Essential (Indoor / Outdoor / XL) et Video Doorbell (`AVD1001`, `AVD2001B`).

---

## 1. Fonctionnalités Principales

- **Auto-découverte complète du parc Arlo** :
  - **Stations de base & SmartHubs** (`VMB3000`, `VMB4000`, `VMB4500`, `VMB4540`, `VMB5000`) ;
  - **Caméras toutes générations** (`VMC3030` Wire-Free, `VMC4030P` Pro 2, `VMC4041PB` Pro 4, `VMC4060B` Pro 5S 2K, `VMC5040` Ultra / Ultra 2 4K, gamme Essential) ;
  - **Caméras à projecteur haute puissance** (`FB1001B` Arlo Pro 3 Floodlight) ;
  - **Sonnettes vidéo** (`AVD1001`, `AVD2001B` Essential Video Doorbell Wire-Free) ;
  - **Caméras intérieures & Babyphone** (`ABC1000` Arlo Baby avec capteurs environnementaux).
- **Support natif des Modes Standards, Plannings et Modes Personnalisés (*Custom Modes*)** :
  - Récupération automatique depuis `/hmsweb/users/automation/definitions` des modes **Armé** (`mode1`), **Désarmé** (`mode0`), **Planning** (`schedule.1`) ainsi que de **tous les modes personnalisés créés dans l'application Arlo** (ex. *« Activé à domicile »* `mode2`, *« Nuit »*, *« Extérieur seul »*) ;
  - Création dynamique d'une commande action dédiée par mode personnalisé sur l'équipement SmartHub et affichage automatique dans le widget **Dark Glass**.
- **Flux d'événements Temps Réel SSE (`/hmsweb/client/subscribe`) sans drainage de batterie** :
  - Remontée instantanée des détections de **mouvement** (`motionDetected`), d'**audio** (`audioDetected`), d'**appui sur la sonnette** (`buttonPressed`) et des changements de mode ;
  - Lecture non intrusive de l'état des caméras depuis le cache du SmartHub (`notify` `cameras` / `doorbells` / `modes`) pour préserver l'autonomie des batteries.
- **Distinction intelligente de l'alimentation (`chargerTech` vs `chargingState`)** :
  - Identification précise du type d'alimentation branché sur chaque caméra : **🔌 Secteur** (`Regular` / `QuickCharger`), **☀️ Panneau Solaire** (`SolarCharger`) ou **🔋 Batterie seule** (`None`), y compris lorsque la batterie est à 100 % et que le BMS a coupé le cycle de charge (`chargingState = Off`).
- **Pilotage des Projecteurs (Spotlight / Floodlight), Sirènes & Confidentialité** :
  - Allumage, extinction et réglage d'intensité (`0–100 %`) du projecteur **Floodlight** (`FB1001B`) et du **Spotlight LED** intégré (`VMC5040`, `VMC4041PB`, `VMC4060B`) ;
  - Déclenchement et arrêt de la **sirène** (SmartHub ou caméra équipée) ;
  - Activation / Désactivation à distance de chaque caméra (*Privacy Mode*).
- **Dashboard Accueil Dédié (`Accueil -> Alt Caméras & Sécurité (Arlo)`)** :
  - **Centre de supervision complet dans le menu Accueil de Jeedom** permettant de visualiser et piloter l'ensemble du parc Arlo d'un seul coup d'œil, classé par **5 familles métier** (*Stations d'accueil & SmartHubs*, *Caméras de Surveillance*, *Sonnettes Vidéo & Accès*, *Projecteurs & Caméras Floodlight*, *Arlo Baby & Capteurs Environnementaux*) ou **par Pièce / Zone Jeedom** ;
  - **En-tête Temps Réel & 6 Cartes KPI Interactives** : état du démon SSE et de la session Cloud Arlo (*Navigateur de confiance 14j*), pastilles par SmartHub (mode actif + stockage local SD/USB), arrêt d'urgence des sirènes, et actions groupées en un clic (**Armer**, **Désarmer**, **Caméras ON / Veille**, **Capturer toutes les photos**, **Tout éteindre** projecteurs) ;
  - **4 modes d'affichage instantanés** : **Synthèse** (cartes Dark/Light Glass v1.5 WCAG AAA avec vignettes 16:9, badges d'état/batterie/alimentation/signal RF, sélecteurs de modes SmartHub et réglages d'intensité projecteur), **Mur Vidéo** (grille multi-caméras grand format 16:9), **Widgets** (rendu natif des tuiles Dashboard Jeedom) et **Tableau** (inventaire technique complet trié avec barre de batterie et actions rapides), accompagnés d'une modale **Direct (Live) & Bibliothèque Cloud / SD-USB** unifiée.
- **Flux Vidéo en Direct (« 🔴 Live »), Vignettes Snapshots, Enregistrement Vidéo, Galerie en Grille & Widgets « Dark Glass » (`alt-erre`)** :
  - **Bouton « 🔴 Live » (Flux vidéo temps réel dans le navigateur)** : réveil de la caméra Arlo (`/hmsweb/users/devices/startStream`), relais local RTSPS → TLS sécurisé (zéro jeton exposé dans `ps aux`) et affichage en direct dans une fenêtre modale dédiée (100 % en RAM `/tmp/jeedom/altArlo/`, avec arrêt automatique à la fermeture de la fenêtre ou au bout de 90 s pour préserver la batterie) ;
  - **Zéro saturation du stockage Jeedom** : les vidéos déclenchées via le bouton **🎥 Vidéo** (`record_video`) ou sur détection de mouvement sont enregistrées dans la **Bibliothèque Cloud Arlo** (`my.arlo.com`), sur la **carte microSD / clé USB de la base SmartHub** (`VMB5000`, `VMB4540`, `VMB4500`, `VMB4000`) et dans un tampon circulaire éphémère en RAM (`/tmp/jeedom/altArlo/clips/`, max 3 clips). Pour les photos, un historique circulaire léger des **12 dernières photos `.jpg` distinctes** (`< 800 Ko` au total par caméra) est maintenu dans `data/snapshots/history/<deviceId>/` ;
  - **Pilotage & Lecture directe du Stockage Local SmartHub (*Direct Storage Access / RATLS LAN*)** : activation/désactivation à distance de l'enregistrement local (`local_storage_on` / `local_storage_off` avec écrasement circulaire `overwrite: true` et résolution maximale `bestLocalResolution: true`) sur le widget de la station de base, et lecture en streaming direct sur le réseau local (`https://<ip_locale_base>:<port_ratls>/hmsweb/users/library` relayé via `core/php/snapshot.php?type=hub_stream`) même sans abonnement Cloud Arlo ;
  - Boutons **🔴 Live**, **📸 Photo** (`take_snapshot`) et **🎥 Vidéo** (`record_video` - enregistrement d'un clip de 15 s) directement sur le widget ;
  - **Modale Galerie en Grille de Vignettes & Onglet Direct (Live)** (clic sur l'image 16:9 ou sur le badge **Galerie**) affichant une vraie grille visuelle de vignettes (Cloud Arlo **☁️**, Base SD/USB **💾**, Clips 15s **🎬** et Photos **📸**) avec filtre *« Cette caméra » / « Toutes les caméras »*, lecteur intégré compatible tous navigateurs (streaming `HTTP 206` et conversion automatique à la demande HEVC 2K/4K → MP4 H.264 en RAM) et téléchargement en un clic ;
  - 9 thèmes de couleur sélectionnables par équipement (*Noir / Dark Glass*, *Blanc / Light Glass*, *Bleu Profond*, *Cyan / Turquoise*, *Vert Émeraude*, *Ambre / Or*, *Orange / Cuivré*, *Rouge / Carmin*, *Violet / Améthyste*).

---

## 2. Authentification Cloud Arlo (2FA) & Recommandation Compte Invité

Arlo impose la double authentification (2FA) et n'autorise qu'**un seul flux temps réel (SSE) actif simultanément par compte utilisateur**.

### Bonne pratique recommandée : Créer un compte invité dédié à Jeedom
1. Dans votre application mobile Arlo principale, ouvrez **Paramètres → Autoriser l'accès → Ajouter**.
2. Invitez une adresse e-mail dédiée à votre domotique Jeedom en lui accordant les droits d'administration sur vos caméras et votre station.
3. Utilisez ce compte dédié dans la configuration du plugin `altArlo` : ainsi, votre application mobile Arlo et votre box Jeedom disposent chacune de leur propre session permanente sans jamais se déconnecter mutuellement.

### Deux méthodes de connexion initiale dans la configuration du plugin
- **Méthode 1 - Connexion interactive 2FA** : Saisissez l'adresse e-mail et le mot de passe du compte Arlo, choisissez le canal de réception (*E-mail* ou *SMS*), cliquez sur **1. Demander un code 2FA**, puis saisissez le code à 6 chiffres reçu et cliquez sur **2. Valider le code 2FA**.
- **Méthode 2 - Import rapide de session / Commande cURL (`my.arlo.com`)** : Depuis un navigateur connecté à `https://my.arlo.com`, ouvrez l'onglet *Réseau (F12)*, faites un clic droit sur une requête `devices` → *Copier en tant que cURL* (ou copiez l'en-tête `Authorization`) et collez-le dans la zone dédiée.

### Reconnexion Automatique 2FA 100 % autonome (Module 4G / SMS Jeedom & E-mail IMAP SSL)
Les jetons Cloud Arlo ayant une durée de vie limitée côté serveur (~10 à 14 jours), le plugin intègre un moteur d'**Auto-Reconnexion 2FA** capable de renouveler tout seul la session dès qu'un jeton expire (`error: 2015` ou déconnexion SSE `action: logout`) :
1. **Via le Module 4G / SMS de la box Jeedom (`SMS`)** : si le numéro de téléphone de votre carte SIM 4G Jeedom est enregistré comme facteur 2FA SMS sur le compte Arlo dédié, le démon demande un SMS à Arlo et lit automatiquement le code à 6 chiffres reçu par votre équipement SMS/4G Jeedom (auto-détecté ou sélectionné via `#[Objet][Modem 4G][Message]#`), **y compris si votre plugin `SMS` est verrouillé pour n'accepter que les numéros autorisés** et rejette l'expéditeur alphanumérique `Arlo` dans son journal (extraction en lecture seule durcie contre le *Log Forging* et l'usurpation d'expéditeur).
2. **Via E-mail IMAP SSL (`EMAIL`)** : le démon se connecte en IMAP SSL (`port 993`) à la boîte mail du compte Arlo pour extraire le code à 6 chiffres envoyé par `do_not_reply@arlo.com`.
3. **Modes hybrides avec bascule automatique** (*SMS 4G en priorité puis E-mail IMAP en secours* ou inversement) et bouton **Tester le renouvellement automatique maintenant** directement dans la page de configuration.

---

## 3. Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans le moteur de scénarios Jeedom, appelez chaque commande via la syntaxe `#[Objet][Équipement][Nom de la commande]#` :
- Les commandes **`info`** (alimentées en temps réel `< 100 ms` par le flux SSE Arlo) s'utilisent en **déclencheurs** ou dans les blocs conditionnels **`SI`** (ex. `#[Jardin][Caméra Terrasse][Mouvement]# == 1` ou `#[Entrée][Sonnette Arlo][Appui sonnette]# == 1`).
- Les commandes **`action`** s'exécutent dans les blocs **`ACTION`** sans paramètre (`action / other`) ou avec un curseur numérique `#slider#` de `0` à `100` (`action / slider` pour l'intensité du projecteur / Floodlight).

### 3.1. Station de Base / SmartHub (`basestation` - ex. `VMB5000`, `VMB4540`, `VMB4000`, `VMB3010`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **État station** | `state` | `info / string` | État de connexion et de provisioning de la base (`provisioned`, `unavailable`, etc.). |
| **ID Mode actif** | `active_mode` | `info / string` | Identifiant technique du mode de sécurité actif (`mode0`, `mode1`, `mode2`..., `schedule.1`...). |
| **Mode actif** | `active_mode_label` | `info / string` | Libellé humain du mode actif (*Désarmé*, *Armé*, *Activé à domicile*, *Planning : ...*). |
| **État sirène** | `siren_state` | `info / binary` | `1` si la sirène intégrée à la station SmartHub retentit, `0` sinon. |
| **Stockage local USB/SD** | `local_storage_state` | `info / string` | État du support microSD ou USB inséré dans le SmartHub (`Actif (SD/USB)`, `ready`, `notAvailable`, `Désactivé`...). |
| **Enregistrement local actif** | `local_storage_enabled` | `info / binary` | `1` si l'enregistrement vidéo local sur la carte microSD / clé USB de la base est activé, `0` sinon. |
| **Mode : Désarmé** | `mode_mode0` | `action / other` | Désarme immédiatement la station et toutes ses caméras rattachées (`mode0`). |
| **Mode : Armé** | `mode_mode1` | `action / other` | Arme la surveillance complète de la station (`mode1`). |
| **Mode : \<Nom Custom\>** | `mode_mode2`, `mode_mode3`... | `action / other` | Créée dynamiquement pour **chaque mode personnalisé** configuré dans votre application Arlo (ex. *Mode : Nuit*, *Mode : Jardin seul*). |
| **Planning : \<Nom\>** | `mode_schedule.1`... | `action / other` | Active le planning horaire automatique Arlo correspondant. |
| **Activer stockage local USB/SD** | `local_storage_on` | `action / other` | Active l'enregistrement local sur le support USB/microSD du SmartHub (avec écrasement circulaire et meilleure résolution locale). |
| **Désactiver stockage local USB/SD** | `local_storage_off` | `action / other` | Coupe l'enregistrement local sur le support USB/microSD du SmartHub. |
| **Sirène ON** / **Sirène OFF** | `siren_on` / `siren_off` | `action / other` | Déclenche ou arrête immédiatement la sirène de la station de base. |
| **Rafraîchir** | `refresh` | `action / other` | Interroge l'état temps réel de la station et de l'ensemble de ses caméras. |

### 3.2. Caméras sans fil & filaires (`camera`, `arloq`)

Commandes communes à toutes les caméras Arlo (*Arlo Wire-Free*, *Pro / Pro 2 / Pro 3 / Pro 4 / Pro 5S*, *Ultra / Ultra 2*, *Essential*, *Arlo Q*, ainsi qu'aux *Floodlights*, *Doorbells* et *Arlo Baby*) :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **État provisioning** | `state` | `info / string` | Statut matériel d'appairage Arlo (`provisioned`, etc.). |
| **Disponibilité** | `connection_state` | `info / string` | État de joignabilité radio/réseau (`available`, `batteryCritical`, `unavailable`, `offline`). |
| **Activité** | `activity_state` | `info / string` | Activité flux en cours (`idle`, `alertStreamActive`, `userStreamActive`, `fullFrameSnapshot`). |
| **Batterie** | `battery` | `info / numeric` | Niveau de batterie de `0` à `100` `%` (forcé à `0 %` si la caméra sur batterie est hors tension / déchargée, synchronisé avec la vue Batteries Jeedom). |
| **Alimentation** | `charger_type` | `info / string` | Source d'énergie détectée : `Secteur` (`Regular` / `QuickCharger`), `Solaire` (`SolarCharger`) ou `Batterie` (`None`). |
| **En charge** | `charging` | `info / binary` | `1` lorsque le chargeur ou le panneau solaire recharge activement la cellule, `0` sinon. |
| **Signal RF** | `signal_strength` | `info / numeric` | Niveau de réception radio avec le SmartHub ou le Wi-Fi sur une échelle de `0` à `4` (`/4`). |
| **Mouvement** | `motion_detected` | `info / binary` | `1` dès qu'un mouvement PIR est détecté en SSE, `0` à la fin de l'alerte. |
| **Audio / Bruit** | `audio_detected` | `info / binary` | `1` lors d'une détection sonore au-dessus du seuil configuré, `0` sinon. |
| **Caméra active** | `camera_active` | `info / binary` | `1` si la caméra est active, `0` si elle est placée en veille / mode confidentialité (`privacyActive`). |
| **Horodatage Snapshot** | `last_snapshot_ts` | `info / numeric` | Timestamp Unix de la dernière vignette photo capturée dans `data/snapshots/<deviceId>.jpg`. |
| **Firmware** | `sw_version` | `info / string` | Version logicielle installée sur la caméra. |
| **Activer caméra** / **Désactiver caméra** | `camera_on` / `camera_off` | `action / other` | Réveille la caméra (`privacyActive = false`) ou la met en mode confidentialité / intimité (`privacyActive = true`). |
| **Prendre un instantané** | `take_snapshot` | `action / other` | Capture une nouvelle photo haute définition, met à jour l'aperçu du widget et archive le cliché localement (exploitable ensuite en MMS via `altCellular`). |
| **Enregistrer une vidéo** | `record_video` | `action / other` | Déclenche immédiatement l'enregistrement d'un clip vidéo de `15 s` dans la bibliothèque Arlo / stockage SmartHub et en cache RAM. |
| **Rafraîchir** | `refresh` | `action / other` | Demande au démon SSE de rafraîchir les propriétés de la caméra. |

### 3.3. Projecteurs Floodlight, Caméras à Spotlight LED & Sirène intégrée (`lights`, `siren`, options `hasFloodlight` / `hasSpotlight` / `hasSiren`)

Sur les projecteurs haute puissance **Arlo Pro 3 Floodlight** (`FB1001B`, libellés préfixés par **`Floodlight`**) et les caméras dotées d'un projecteur LED intégré (*Pro 3/4/5S, Ultra/Ultra 2, Essential*, libellés préfixés par **`Projecteur`**) ou d'une sirène intégrée :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **État Projecteur** *(ou **État Floodlight**)* | `light_state` | `info / binary` | `1` si le projecteur LED ou Floodlight est allumé, `0` s'il est éteint. |
| **Intensité Projecteur** *(ou **Intensité Floodlight**)* | `light_brightness` | `info / numeric` | Luminosité actuelle du projecteur de `0` à `100` `%`. |
| **Projecteur ON** *(ou **Floodlight ON**)* | `light_on` | `action / other` | Allume immédiatement le Spotlight LED ou le projecteur Floodlight. |
| **Projecteur OFF** *(ou **Floodlight OFF**)* | `light_off` | `action / other` | Éteint immédiatement le Spotlight LED ou le projecteur Floodlight. |
| **Régler intensité Projecteur** *(ou **Régler intensité Floodlight**)* | `set_light_brightness` | `action / slider` | Ajuste la puissance d'éclairage du projecteur (`#slider#` de `0` à `100` `%`, éteint à `0`). |
| **État sirène** | `siren_state` | `info / binary` | *(Si caméra / sirène équipée)* `1` si la sirène intégrée retentit, `0` sinon. |
| **Sirène ON** / **Sirène OFF** | `siren_on` / `siren_off` | `action / other` | *(Si caméra / sirène équipée)* Déclenche ou coupe la sirène dissuasive intégrée à la caméra. |

### 3.4. Sonnette Vidéo Arlo (`doorbell` - ex. `AVD1001`, `AVD2001B`)

En complément des commandes de caméra (section 3.2), toute sonnette vidéo Arlo expose les commandes suivantes :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Appui sonnette** | `button_pressed` | `info / binary` | Passe à `1` en temps réel dès qu'un visiteur appuie sur le bouton de la sonnette Arlo, `0` ensuite. Déclencheur idéal pour carillon multiroom ou ouverture de portail. |
| **Mode silence** | `silent_mode` | `info / binary` | `1` lorsque le carillon traditionnel / appel entrant de la sonnette est mis en sourdine, `0` en fonctionnement normal. |
| **Mode silence ON** / **Mode silence OFF** | `silent_on` / `silent_off` | `action / other` | Active ou désactive à distance le mode silence de la sonnette (ex. pendant la sieste d'un enfant ou la nuit). |

### 3.5. Caméra Intérieure & Capteurs Environnementaux Arlo Baby (`arlobaby` - `ABC1000`)

En complément des commandes de caméra (section 3.2), la caméra **Arlo Baby** remonte ses sondes d'ambiance de chambre :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Température** | `temperature` | `info / numeric` | Température ambiante mesurée dans la chambre en `°C`. |
| **Humidité** | `humidity` | `info / numeric` | Taux d'humidité relative mesuré en `%`. |
| **Qualité de l'air** | `air_quality` | `info / numeric` | Indice / concentration de composés organiques volatils (COV / équivalent CO2) en `ppm`. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Bouclier Périmétrique Anti-Intrusion & Levée de Doute
- **Déclencheur** : Détection de mouvement suspect la nuit dans le jardin ou autour de la maison.
- **Action & Synergie** : Allumage du projecteur Arlo Floodlight, fermeture des volets au rez-de-chaussée et envoi d'un MMS avec capture d'écran via GSM en cas de coupure Internet.
- **Plugins complémentaires associés** :
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : verrouillage des volets et armement alarme Tyxal+.
  - [Alt Téléphonie, MMS & Portail GSM](https://alt-erre.github.io/jeedom-docs/altCellular/) : expédition MMS de secours avec photo.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : stroboscope ou balisage lumineux dissuasif.

### 2. Portier Vidéo Intelligent & Déverrouillage d'Accès
- **Déclencheur** : Appui sur la sonnette Arlo Video Doorbell.
- **Action & Synergie** : Carillon multiroom immédiat, affichage direct du flux vidéo sur téléviseur et déverrouillage de la porte pour un livreur ou un proche.
- **Plugins complémentaires associés** :
  - [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) : déverrouillage sécurisé à distance.
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) & [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) : annonce vocale et carillon.
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : affichage du flux caméra sur l'écran TV.

### 3. Mode Intimité & Confidentialité Famille
- **Déclencheur** : Retour au domicile validé par le déverrouillage de la serrure ou l'arrivée du véhicule.
- **Action & Synergie** : Coupure automatique des caméras intérieures dès le retour des membres du foyer.
- **Plugins complémentaires associés** :
  - [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) : déclenchement par ouverture de serrure.
  - [Alt Électromobilité & Charge (Tesla)](https://alt-erre.github.io/jeedom-docs/altTesla/) : détection de l'arrivée du véhicule.

---

## 4. Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux bonnes pratiques de sécurité Jeedom et au RGPD :
- **Stockage strictement local des secrets (`0600` & `.htaccess`)** : Le jeton de session Arlo est conservé exclusivement sur votre box Jeedom dans `plugins/altArlo/data/profiles/session.json` avec des permissions restreintes (`0600`) et un fichier `.htaccess` interdisant tout accès HTTP direct (`Require all denied`). Le mot de passe utilisé lors de l'étape 2FA initiale n'est jamais stocké sur disque.
- **Zéro secret en ligne de commande (`ps aux`)** : La clé API interne Jeedom (`apikey`) et les paramètres du démon sont transmis via le fichier temporaire `/tmp/jeedom/altArlo/daemon_config.json` verrouillé en `0600` et supprimé dès l'arrêt du démon.
- **Proxy d'image signé par HMAC** : Les vignettes snapshots téléchargées dans `data/snapshots/` (`0600`) ne sont jamais exposées publiquement ; elles sont servies au Dashboard Jeedom via `core/php/snapshot.php` après vérification d'une signature cryptographique HMAC-SHA256.
- **Aucune télémétrie tierce** : Le plugin communique exclusivement entre votre installation Jeedom et les serveurs officiels d'Arlo (`ocapi-app.arlo.com` et `myapi.arlo.com`) en HTTPS (TLS 1.2/1.3).
