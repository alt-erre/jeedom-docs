# Alt Serrure & Accès (Nuki) - Plugin Jeedom (`altNuki`)

**Alt Serrure & Accès (Nuki)** (`altNuki`) est un plugin Jeedom permettant de piloter et de superviser en **temps réel** et en **100 % Local LAN (Zéro Cloud)** l'intégralité de vos équipements **Nuki** :
- **Serrures connectées Nuki Smart Lock 1.0, 2.0, 3.0, 3.0 Pro, 4.0, 4.0 Pro et Smart Lock Ultra**
- **Claviers à code et biométriques Nuki Keypad 1.0 & Nuki Keypad 2.0 Fingerprint** (suivi intégré à la serrure + équipement Keypad dédié avec identification temps réel des utilisateurs, journal horodaté des passages, pavé numérique PIN interactif et alerte d'intrusion)
- **Interphones connectés Nuki Opener** (ouverture de gâche électrique, mode *Ring to Open (RTO)*, *Mode Continu* et détection de sonnerie en temps réel)
- **Capteurs d'ouverture magnétiques Nuki Door Sensor** (état d'ouverture de la porte et niveau de batterie)
- **Serrures motorisées intégrées Nuki Smart Door & Nuki Box**
- **Passerelles locales Nuki Bridge** (Hardware Bridge & Android Software Bridge)

---
### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Double connectivité 100 % locale au choix** : communication locale haute vélocité via l'API HTTP locale Nuki Bridge avec Webhooks temps réel (< 100 ms) chiffrés SHA-256 **OU** via le protocole MQTT local natif sans aucune passerelle matérielle requise pour les serrures **Nuki Smart Lock 3.0 Pro, 4.0 Pro et Smart Lock Ultra**.
- **Auto-apprentissage et identification nominative Keypad 1.0 & 2.0** : reconnaissance immédiate de l'utilisateur ayant saisi son code ou posé son empreinte digitale (`CodeId` / `AuthId` auto-appris et nommés dans Jeedom) avec journal horodaté des accès.
- **Pavé numérique PIN virtuel sécurisé** : saisie interactive sur widget Dark Glass avec hachage local SHA-256 et verrouillage automatique anti-effraction (`keypad_tamper_alert`) après tentatives infructueuses répétées.
- **Préservation absolue des piles (0 % de surconsommation)** : écoute passive d'événements push (Webhooks ou MQTT) sans requêtes de réveil intempestives sur le moteur de verrouillage.
- **Prise en charge intégrale Nuki Opener** : contrôle d'interphone en local (gâche électrique, Ring-To-Open, Mode Continu, sonnette).

---

## Aperçu des Widgets (Dashboard Dark Glass)

![Vue d'ensemble des widgets Alt Serrure & Accès (Nuki) : Serrure Smart Lock, Clavier Keypad & Pavé PIN](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altNuki/assets/altNuki_market_01_widgets_overview.png)

| Widget Serrure Nuki Smart Lock | Widget Clavier Nuki Keypad & Pavé PIN |
| :---: | :---: |
| ![Widget Serrure Nuki Smart Lock](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altNuki/assets/altNuki_widget_01_smartlock.png) | ![Widget Clavier Nuki Keypad et Pavé PIN](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altNuki/assets/altNuki_widget_02_keypad.png) |

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis réseau & passerelle :**
  - **Soit un Nuki Bridge** sur le même réseau local que Jeedom (API HTTP locale port `8080` + Webhook local vers le port `55100` de Jeedom).
  - **Soit un broker MQTT local** (ex. Mosquitto sur `127.0.0.1:1883`) pour les serrures dotées du Wi-Fi / Thread intégré (*Smart Lock 3.0 Pro, 4.0, 4.0 Pro, Ultra*). *Rappel : sur les Smart Lock 3.0 Pro et 4.0 Pro, l'activation du Wi-Fi intégré désactive la liaison avec le Nuki Bridge.*
- **Matériels physiquement testés et validés par l'auteur :**
  - **Serrure connectée Nuki Smart Lock 3.0 Pro**
  - **Passerelle Nuki Bridge**
  - **Clavier à code Nuki Keypad (1re génération)**
- **Autres équipements compatibles (API officielle Nuki Bridge HTTP & MQTT Local) :**
  - **Serrures :** Nuki Smart Lock 1.0, 2.0, 3.0, 4.0, 4.0 Pro et Smart Lock Ultra, Nuki Smart Door, Nuki Box.
  - **Accessoires :** Nuki Keypad 2.0 Fingerprint (empreinte digitale), interphone Nuki Opener, capteur magnétique Nuki Door Sensor.

---

## 1. Architecture Hybride 100 % Locale (Bridge HTTP + MQTT Local Natif)

Le démon Python asynchrone (`altNukid.py`) prend en charge simultanément ou individuellement les deux protocoles locaux officiels de l'écosystème Nuki :

1. **API HTTP Locale Nuki Bridge + Webhooks Temps Réel (`port 8080`)** :
   - Compatible avec les **Smart Lock 1.0, 2.0, 3.0, 4.0**, **Nuki Opener** et **Nuki Smart Door** rattachés à un Nuki Bridge.
   - **Authentification chiffrée `SHA-256` (`ts` UTC + `nonce` 16 bits + `token`)** : votre jeton local ne circule jamais en clair sur le réseau local, avec repli transparent pour les Bridges logiciels Android.
   - **Appairage en 1 clic (`/auth`)** : appuyez sur le bouton physique de votre Nuki Bridge puis cliquez sur *« Appairer en 1 clic (/auth) »* dans Jeedom pour récupérer et enregistrer automatiquement le jeton local.
   - **Serveur HTTP local de Webhooks dédié (`port 55100`)** : le démon enregistre automatiquement son URL `http://<IP_JEEDOM>:55100/nuki/webhook` auprès du Nuki Bridge (`/callback/add`) afin de recevoir chaque changement d'état en moins de `100 ms` sans être bloqué par une redirection HTTPS Apache/Nginx.

2. **Protocole MQTT Local Natif Nuki (`nuki/<id>/#`)** :
   - Compatible nativement (sans aucun Bridge matériel) avec les **Nuki Smart Lock 3.0 Pro, 4.0, 4.0 Pro et Smart Lock Ultra** connectées en Wi-Fi ou Thread/Matter à votre broker MQTT local (Mosquitto sur `127.0.0.1:1883` ou serveur MQTT du LAN).
   - Souscription temps réel à `nuki/#` (`state`, `doorsensorState`, `batteryChargeState`, `batteryCritical`, `batteryCharging`, `keypadBatteryCritical`, **`lockActionEvent`**) et publication instantanée des ordres sur `nuki/<id>/lockAction`.

### 1.1. Nuki Bridge vs MQTT Local : Lequel choisir ? Cohabitation & Autonomie des piles

Sur les **Nuki Smart Lock 3.0 Pro et 4.0 Pro**, **le Wi-Fi intégré et la passerelle externe Nuki Bridge ne peuvent pas cohabiter simultanément sur une même serrure** : lorsque vous activez le Wi-Fi intégré dans l'application mobile Nuki (nécessaire pour le MQTT sans Thread), la serrure coupe automatiquement sa liaison avec le Nuki Bridge (et inversement).

Voici le comparatif complet pour choisir le mode adapté à votre installation :

| Critère / Fonctionnalité | Mode **Nuki Bridge HTTP** (`port 8080`) | Mode **MQTT Local Natif** (`nuki/<id>/#`) |
| :--- | :---: | :---: |
| **Appareils compatibles** | Smart Lock 1.0, 2.0, 3.0, 3.0 Pro, 4.0, 4.0 Pro, **Nuki Opener**, Smart Door | Smart Lock **3.0 Pro, 4.0, 4.0 Pro, Ultra** (via Wi-Fi intégré ou Thread) |
| **Commandes locales** (`Verrouiller`, `Déverrouiller`, `Ouvrir le pêne`, `Lock 'n' Go`) | ✅ Oui | ✅ Oui |
| **États temps réel** (Serrure, Capteur de porte Door Sensor, Piles serrure & Keypad) | ✅ Oui (Webhooks `< 100 ms` + `/list`) | ✅ Oui (Push MQTT instantané) |
| **Identification de l'utilisateur du Nuki Keypad physique (`CodeId` / `AuthId` / Empreinte)** | ❌ **Non** *(non transmis par l'API du Bridge)* | ✅ **Oui** *(via `nuki/<id>/lockActionEvent`)* |
| **Pavé numérique virtuel à code PIN sur le Widget Jeedom** | ✅ Oui | ✅ Oui |
| **Impact du plugin Jeedom sur les piles (Serrure, Keypad, Door Sensor)** | **0 %** *(lecture du cache RAM `/list` du Bridge sur secteur 230 V, zéro appel `/lockState` en boucle)* | **0 % côté plugin** *(simple abonné passif MQTT ; noter que le maintien du Wi-Fi intégré par la serrure consomme un peu plus que le Bluetooth du Bridge, sauf en MQTT via Thread sur 4.0/Ultra)* |

> **En résumé : le Nuki Bridge a-t-il encore un intérêt si vous activez le MQTT sur votre Smart Lock Pro ?**
> - **Si vous souhaitez identifier en local qui déverrouille la porte sur le boîtier Nuki Keypad physique** (code à 6 chiffres ou empreinte digitale sur Keypad 2.0) : vous devez activer le **MQTT Local** sur votre Smart Lock Pro/Ultra. Pour cette serrure, **le Nuki Bridge n'a alors plus d'utilité** (vous pouvez même le débrancher s'il ne sert pas à un autre appareil comme un **Nuki Opener** d'interphone ou une ancienne Smart Lock non-Pro).
> - **Si vous privilégiez l'autonomie maximale de la batterie de la serrure** (liaison Bluetooth BLE basse consommation via le Nuki Bridge sur secteur, sans activer le Wi-Fi de la serrure) et n'avez pas besoin de savoir quel code physique du Keypad a ouvert la porte : conservez le **Nuki Bridge**.

---

## 2. Fonctionnement Détaillé des Claviers Nuki Keypad (1.0 & 2.0 Fingerprint) & Auto-Apprentissage

### 2.1. Pourquoi le code secret à 6 chiffres n'apparaît-il jamais en clair ? (Sécurité Nuki)

Lorsque vous tapez un code à 6 chiffres ou posez votre doigt sur le **boîtier physique Nuki Keypad fixé à votre porte** :
1. **Le code PIN à 6 chiffres ne sort jamais de la serrure en clair** (ni en Bluetooth, ni vers le Bridge, ni en MQTT) pour des raisons évidentes de sécurité.
2. C'est la serrure Nuki qui vérifie le code dans sa mémoire chiffrée, puis elle publie en **MQTT Local** sur le topic `nuki/<id>/lockActionEvent` une trame contenant uniquement **les identifiants numériques internes** du code ou de l'empreinte :
   ```text
   LockAction,Trigger,AuthId,CodeId,AutoUnlock
   Exemple : 1,172,54321,101,0
   ```
   - `LockAction = 1` : Déverrouillage (`2` = Verrouillage, `3` = Ouverture du pêne)
   - `Trigger = 172` : Action déclenchée par le Nuki Keypad
   - `AuthId = 54321` : Identifiant interne de l'autorisation dans la serrure
   - `CodeId = 101` : Numéro d'emplacement du code PIN ou de l'empreinte dans la serrure

### 2.2. Auto-Apprentissage automatique des utilisateurs du Keypad physique (Mode MQTT)

Vous n'avez **pas besoin de chercher ni de deviner** les numéros `CodeId` ou `AuthId` de vos membres de la famille :
1. Activez le **MQTT Local** sur votre serrure Nuki et dans la configuration du plugin.
2. **Tapez une première fois votre code (ou posez votre doigt)** sur votre Nuki Keypad physique pour ouvrir la porte.
3. Le plugin détecte automatiquement ce nouvel identifiant (`CodeId` / `AuthId`) et **crée tout seul la ligne correspondante** dans l'onglet **Clavier Nuki Keypad & Utilisateurs** de votre équipement avec le badge **`Auto-détecté - renommez-moi`** (ex. `Code Keypad #101` ou `Empreinte / Keypad #54321`).
4. Cliquez sur **Actualiser les codes auto-détectés** dans l'onglet **Clavier Nuki Keypad & Utilisateurs**, remplacez simplement le libellé par le prénom souhaité (ex. *Aurélien*, *Enfants*, *Nounou*) et cliquez sur **Enregistrer les utilisateurs Keypad**.
5. Dès lors, chaque ouverture par ce code ou cette empreinte affichera immédiatement le prénom sur le widget (**`Dernier accès : Aurélien`**), dans le journal des 15 derniers passages et dans la commande **`Dernier utilisateur Keypad`** (`last_keypad_user`) pour vos scénarios Jeedom !

### 2.3. Différence entre le Boîtier Nuki Keypad physique et le Pavé numérique virtuel du Widget Jeedom

Le plugin gère **deux types de claviers complémentaires** :
1. **Le boîtier physique Nuki Keypad (1.0 & 2.0 Fingerprint) fixé sur votre porte** :
   - Les codes à 6 chiffres et empreintes digitales sont enregistrés dans la serrure via l'application smartphone Nuki.
   - La remontée du nom de l'utilisateur à Jeedom s'effectue via les identifiants `CodeId` / `AuthId` en **MQTT Local**.
2. **Le pavé numérique virtuel intégré au Widget Jeedom (Dashboard / Mobile / Tablette murale Kiosk)** :
   - Accessible en cliquant sur le bouton **`Code PIN`** du widget Jeedom.
   - Il utilise la colonne **« Code PIN Local Jeedom (SHA-256) »** (et les dates de validité optionnelles *Valide du ... au ...*) de l'onglet **Clavier Nuki Keypad & Utilisateurs**.
   - Ce pavé virtuel est vérifié localement par Jeedom et **fonctionne aussi bien avec le Nuki Bridge qu'en MQTT Local** : il est idéal pour déverrouiller la porte depuis une tablette murale d'entrée et gère une alerte d'intrusion (`keypad_tamper_alert`) après N codes erronés (3 par défaut).

---

## 3. Widget Personnalisé « Dark Glass » Adaptatif (`alt-erre`)

Chaque équipement bénéficie du widget signature **Dark Glass `alt-erre`** (avec **9 thèmes de couleur** : *Noir / Dark Glass*, *Blanc / Light Glass*, *Bleu Profond*, *Cyan / Turquoise*, *Vert Émeraude*, *Ambre / Or*, *Orange / Cuivré*, *Rouge / Carmin*, *Violet / Améthyste*) qui adapte automatiquement son interface et sa vignette SVG dynamique :
- **Smart Lock / Smart Door** : cylindre Nuki animé (anneau LED Vert verrouillé, Ambre déverrouillé, Cyan pêne ouvert, Rouge moteur bloqué), état du capteur de porte (`🚪 Fermée` / `🚪 Ouverte`), boutons `Verrouiller`, `Déverrouiller`, `Ouvrir le pêne (Unlatch)` (avec confirmation anti-ouverture accidentelle), `Lock 'n' Go`, et tiroirs *Clavier PIN* & *Journal d'accès Keypad*.
- **Nuki Keypad (1.0 & 2.0 Fingerprint)** : vignette biométrique Cyan/Or, dernier utilisateur identifié, actions rapides sur la serrure associée, pavé numérique PIN et historique des passages.
- **Nuki Opener (Interphone)** : ouverture de gâche électrique, activation/désactivation *Ring to Open (RTO)* et *Mode Continu*, témoin de sonnerie d'interphone.
- **Passerelle Nuki Bridge** : état Wi-Fi, firmware, nombre de serrures appairées, réenregistrement du Webhook temps réel et redémarrage.

---

## 4. Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans le moteur de scénarios Jeedom, chaque commande s'appelle via la syntaxe `#[Objet][Équipement][Nom de la commande]#` :
- Les commandes **`info`** (mises à jour instantanément par Webhook Bridge `< 100 ms` ou Push MQTT) s'utilisent en **déclencheurs** ou dans les conditions **`SI`** (ex. `#[Entrée][Serrure Nuki][Verrouillée]# == 1`, `#[Entrée][Keypad - Serrure][Dernier utilisateur Keypad]# == "Enfants"` ou `#[Immeuble][Nuki Opener][Sonnerie interphone détectée]# == 1`).
- Les commandes **`action`** s'exécutent dans les blocs **`ACTION`** sans paramètre (`action / other`) ou via `#title#` / `#message#` pour la validation par scénario d'un code PIN local (`Saisir code PIN Keypad`).

### 4.1. Passerelle Locale Nuki Bridge (`bridge`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **En ligne** | `online` | `info / binary` | `1` si le Nuki Bridge répond en HTTP local sur le LAN, `0` sinon. |
| **Version Firmware** | `firmware` | `info / string` | Version logicielle du Nuki Bridge. |
| **Uptime** | `uptime` | `info / numeric` | Durée de fonctionnement continu du Bridge depuis son dernier démarrage en secondes (`s`). |
| **Wi-Fi connecté** | `wlan_connected` | `info / binary` | `1` lorsque l'interface Wi-Fi du Bridge est connectée, `0` sinon. |
| **Serveur Nuki connecté** | `server_connected` | `info / binary` | `1` si le Bridge est connecté aux serveurs Cloud Nuki (optionnel en fonctionnement 100 % local), `0` sinon. |
| **Serrures appairées** | `connected_locks_count` | `info / numeric` | Nombre d'équipements Nuki (Smart Lock / Opener) rattachés au Bridge. |
| **Enregistrer Webhook Temps Réel** | `register_webhook` | `action / other` | Réenregistre l'URL locale de callback Jeedom (`port 55100`) dans `/callback/add` sur le Bridge. |
| **Vérifier mise à jour Firmware** | `fw_update_bridge` | `action / other` | Demande au Nuki Bridge de rechercher et appliquer une mise à jour firmware (`/fwupdate`). |
| **Redémarrer le Bridge** | `reboot_bridge` | `action / other` | Redémarre à distance la passerelle Nuki Bridge (`/reboot`). |
| **Rafraîchir** | `refresh` | `action / other` | Rafraîchit immédiatement l'état du Bridge et de tous ses appareils rattachés. |

### 4.2. Serrure Connectée Nuki Smart Lock & Smart Door (`smartlock`, `smartdoor`)

Regroupe l'état du cylindre motorisé, du capteur magnétique **Nuki Door Sensor** ainsi que le suivi intégré du clavier **Nuki Keypad** associé :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **En ligne** | `online` | `info / binary` | `1` si la serrure est joignable (via Bridge ou MQTT local), `0` sinon. |
| **Verrouillée** | `locked_binary` | `info / binary` | `1` si la serrure est complètement verrouillée (`state == 1`), `0` dans tous les autres états (déverrouillée, pêne ouvert, en mouvement). |
| **État** | `state_label` | `info / string` | Libellé français de l'état : *Verrouillée*, *Déverrouillage en cours*, *Déverrouillée*, *Verrouillage en cours*, *Pêne ouvert (Unlatched)*, *Déverrouillée (Lock 'n' Go)*, *Moteur bloqué !*, etc. |
| **Code état** | `state` | `info / numeric` | Code numérique officiel Nuki (`1` = verrouillée, `2` = déverrouillage, `3` = déverrouillée, `4` = verrouillage, `5` = pêne ouvert, `6` = Lock 'n' Go, `254` = moteur bloqué). |
| **Alerte moteur bloqué** | `motor_blocked` | `info / binary` | Passe à `1` si le pêne rencontre un blocage mécanique (`state == 254`), `0` sinon. Idéal pour déclencher une notification immédiate. |
| **Porte ouverte** | `door_open` | `info / binary` | *(Nuki Door Sensor)* `1` si le battant de la porte est physiquement ouvert, `0` s'il est fermé (avec prise en compte de l'option d'inversion `invertDoorSensor`). |
| **État porte (Door Sensor)** / **Code capteur de porte** | `door_state_label` / `door_state` | `info / string` & `info / numeric` | État détaillé du capteur magnétique : *Porte fermée* (`2`), *Porte ouverte* (`3`), *Capteur retiré / Sabotage* (`240`), *Inconnu* (`255`). |
| **Batterie capteur de porte faible** | `door_battery_critical` | `info / binary` | `1` lorsque la pile du Nuki Door Sensor doit être remplacée, `0` sinon. |
| **Batterie** | `battery_level` | `info / numeric` | Niveau de charge de la batterie / Power Pack de la serrure de `0` à `100` `%`. |
| **Batterie faible** / **Batterie en charge** | `battery_critical` / `battery_charging` | `info / binary` | `1` en cas de seuil critique de piles, et `1` lorsque le Power Pack USB-C est en cours de recharge. |
| **Dernier déclencheur** / **Code dernier déclencheur** | `last_trigger_label` / `last_trigger` | `info / string` & `info / numeric` | Origine de la dernière manoeuvre : *Système / Jeedom / Bluetooth* (`0`), *Manuel (Clé / Molette)* (`1`), *Bouton (Serrure ou Touche ← Keypad)* (`2`), *Auto-Lock* (`4`), *Télécommande Nuki Fob* (`171`), *Keypad (Code PIN / Empreinte)* (`172`). |
| **Batterie Keypad faible** | `keypad_battery_critical` | `info / binary` | `1` si la pile du boîtier Nuki Keypad associé est faible, `0` sinon. |
| **Dernier utilisateur Keypad** | `last_keypad_user` | `info / string` | Prénom de l'utilisateur ayant ouvert via le Keypad physique (en MQTT) ou via le pavé PIN virtuel Jeedom (ex. `Aurélien`, `Enfants`, `Touche Verrouillage (←)`). |
| **Dernier CodeId Keypad** / **Dernier AuthId Keypad** | `last_keypad_code_id` / `last_keypad_auth_id` | `info / numeric` | Identifiants numériques internes du code ou de l'empreinte utilisés lors du dernier accès MQTT. |
| **Dernière action Keypad** / **Date dernier accès Keypad** | `last_keypad_action` / `last_keypad_ts` | `info / string` | Action réalisée via le Keypad (*Déverrouillage*, *Verrouillage*, *Lock 'n' Go*...) et son horodatage `AAAA-MM-JJ HH:MM:SS`. |
| **Compteur accès Keypad** / **Tentatives code erronées** | `keypad_access_count` / `keypad_failed_attempts` | `info / numeric` | Compteur cumulé d'accès valides et nombre consécutif d'échecs sur le pavé PIN virtuel. |
| **Alerte intrusion Keypad** | `keypad_tamper_alert` | `info / binary` | Passe à `1` après N tentatives de code PIN erronées (3 par défaut) sur le pavé PIN Jeedom. |
| **Journal accès Keypad (JSON)** | `keypad_history_json` | `info / string` | Tableau JSON des 15 derniers passages horodatés. |
| **Verrouiller** | `lock` | `action / other` | Verrouille le cylindre (`lockAction = 2`). |
| **Déverrouiller** | `unlock` | `action / other` | Déverrouille le cylindre sans tirer le demi-tour (`lockAction = 1`). |
| **Ouvrir la porte (Pêne)** | `unlatch` | `action / other` | Déverrouille et tire le demi-tour / la gâche pendant quelques secondes (`lockAction = 3`). |
| **Lock 'n' Go** | `lock_n_go` | `action / other` | Déverrouille puis reverrouille automatiquement après le délai configuré ou la fermeture de la porte (`lockAction = 4`). |
| **Lock 'n' Go + Pêne** | `lock_n_go_unlatch` | `action / other` | Ouvre le pêne puis reverrouille automatiquement après sortie (`lockAction = 5`). |
| **Verrouillage total (720°)** | `full_lock` | `action / other` | Force un verrouillage complet double tour `720°` (`lockAction = 101`, créé avec `Visible = 0`). |
| **Basculer Verrouiller / Déverrouiller** | `toggle` | `action / other` | Déverrouille si la serrure est verrouillée (`state == 1`), verrouille dans le cas contraire. |
| **Saisir code PIN Keypad** | `keypad_enter_pin` | `action / message` | Vérifie un code PIN local SHA-256 passé dans `#message#` et exécute l'action indiquée dans `#title#` (`unlock` par défaut, ou `lock`, `unlatch`, `lock_n_go`). |
| **Réinitialiser alerte Keypad** | `reset_keypad_alert` | `action / other` | Remet à `0` le compteur `keypad_failed_attempts` et l'alerte `keypad_tamper_alert`. |
| **Rafraîchir** | `refresh` | `action / other` | Interroge l'état de la serrure. |

### 4.3. Interphone Connecté Nuki Opener (`opener`)

En plus des commandes communes d'état, de batterie et de suivi Keypad ci-dessus, un équipement **Nuki Opener** dispose des commandes dédiées à la gestion d'interphone d'immeuble / portillon :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Mode Opener** / **Code mode Opener** | `mode_label` / `mode` | `info / string` & `info / numeric` | Mode actif de l'Opener : *Mode Porte (Normal)* (`2`), *Mode Continu* (`3`) ou *Ring to Open (RTO)*. |
| **Ring to Open (RTO) actif** | `rto_active` | `info / binary` | `1` lorsque l'ouverture automatique sur prochain coup de sonnette (*Ring to Open*) est armée, `0` sinon. |
| **Mode Continu actif** | `cm_active` | `info / binary` | `1` lorsque le *Mode Continu* (ouverture automatique permanente sur sonnerie, ex. cabinet / journée) est actif, `0` sinon. |
| **Sonnerie interphone détectée** | `ring_action_state` | `info / binary` | Passe à `1` dès que quelqu'un sonne à l'interphone de l'immeuble, `0` sinon. |
| **Dernière sonnerie interphone** | `ring_action_ts` | `info / string` | Horodatage de la dernière sonnerie d'interphone détectée. |
| **Ouvrir la gâche électrique** | `unlatch` | `action / other` | Déclenche immédiatement l'ouverture de la gâche électrique de l'immeuble (`lockAction = 3`). |
| **Activer Ring to Open (RTO)** / **Désactiver Ring to Open (RTO)** | `activate_rto` / `deactivate_rto` | `action / other` | Arme (`lockAction = 1`) ou annule (`lockAction = 2`) l'ouverture automatique au prochain coup de sonnette (idéal à l'approche du domicile). |
| **Activer Mode Continu** / **Désactiver Mode Continu** | `activate_cm` / `deactivate_cm` | `action / other` | Active (`lockAction = 4`) ou coupe (`lockAction = 5`) le Mode Continu sur plages horaires via scénario. |
| **Rafraîchir** | `refresh` | `action / other` | Rafraîchit l'état de l'Opener. |

### 4.4. Clavier Dédié Nuki Keypad 1.0 & 2.0 Fingerprint (`keypad`)

Lorsqu'un équipement **Nuki Keypad** dédié est rattaché à une serrure, il centralise l'identification nominative des accès (codes à 6 chiffres, empreintes digitales Keypad 2.0 et pavé PIN virtuel) tout en permettant de piloter directement la serrure parente :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **En ligne** | `online` | `info / binary` | `1` si la serrure associée au Keypad est en ligne, `0` sinon. |
| **Batterie Keypad faible** / **État batterie Keypad** | `keypad_battery_critical` / `keypad_battery_status` | `info / binary` & `info / string` | `1` (*Batterie faible (à remplacer / recharger)*) en cas de piles faibles, `0` (*OK*) sinon. |
| **État serrure associée** / **Code état serrure** | `parent_lock_state_label` / `parent_lock_state` | `info / string` & `info / numeric` | Miroir temps réel de l'état de verrouillage de la serrure parente. |
| **État porte associée** | `parent_door_state_label` | `info / string` | Miroir temps réel du capteur d'ouverture de la porte parente (*Porte fermée*, *Porte ouverte*...). |
| **Dernier utilisateur Keypad** | `last_keypad_user` | `info / string` | Prénom résolu du dernier utilisateur ayant badgé son empreinte ou composé son code (déclencheur idéal pour scénarios personnalisés par personne). |
| **Dernier CodeId Keypad** / **Dernier AuthId Keypad** | `last_keypad_code_id` / `last_keypad_auth_id` | `info / numeric` | Identifiants numériques MQTT `CodeId` et `AuthId` du dernier passage. |
| **Dernière action Keypad** | `last_keypad_action` | `info / string` | Libellé de l'action déclenchée (*Déverrouillage*, *Verrouillage*, *Ouverture du pêne (Unlatch)*...). |
| **Date dernier accès Keypad** | `last_keypad_ts` | `info / string` | Horodatage `AAAA-MM-JJ HH:MM:SS` du dernier accès validé. |
| **Compteur accès Keypad** | `keypad_access_count` | `info / numeric` | Nombre total d'accès validés sur ce clavier. |
| **Tentatives code erronées** | `keypad_failed_attempts` | `info / numeric` | Nombre d'erreurs consécutives sur le pavé PIN virtuel. |
| **Alerte intrusion Keypad** | `keypad_tamper_alert` | `info / binary` | `1` lorsque le seuil maximal de codes erronés est atteint, `0` sinon. |
| **Journal accès Keypad (JSON)** | `keypad_history_json` | `info / string` | Historique JSON des 15 derniers passages. |
| **Verrouiller** / **Déverrouiller** / **Ouvrir la porte (Pêne)** / **Lock 'n' Go** | `lock` / `unlock` / `unlatch` / `lock_n_go` | `action / other` | Pilote directement la serrure parente rattachée au clavier. |
| **Saisir code PIN Keypad** | `keypad_enter_pin` | `action / message` | Soumet un code PIN dans `#message#` avec l'action cible optionnelle dans `#title#` (`unlock`, `lock`, `unlatch`, `lock_n_go`). |
| **Réinitialiser alerte intrusion** | `reset_keypad_alert` | `action / other` | Acquitte l'alerte `keypad_tamper_alert` et remet le compteur d'échecs à `0`. |
| **Rafraîchir** | `refresh` | `action / other` | Rafraîchit l'état depuis la serrure parente. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Scénario « Départ Maison Sécurisé » en 1 Clic / Empreinte
- **Déclencheur** : Verrouillage par appui long sur le bouton Nuki ou empreinte sur le Keypad.
- **Action & Synergie** : Verrouillage du pêne, armement complet de l'alarme Tyxal+, fermeture des volets et démarrage de l'aspirateur robot.
- **Plugins complémentaires associés** :
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : armement alarme et volets.
  - [Alt Robot Vacuum (Roborock)](https://alt-erre.github.io/jeedom-docs/altRoborock/) : nettoyage des sols en l'absence des habitants.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : extinction générale des lumières.

### 2. Accueil Personnalisé par Empreinte Digitale (Keypad 2.0)
- **Déclencheur** : Déverrouillage réussi par empreinte digitale sur le Nuki Keypad 2.0.
- **Action & Synergie** : Désarmement de l'alarme, carillon sonore d'accueil et vocalisation des devoirs scolaires selon l'enfant identifié.
- **Plugins complémentaires associés** :
  - [Alt Vie Scolaire (Educartable)](https://alt-erre.github.io/jeedom-docs/altEducartable/) : vocalisation personnalisée des devoirs.
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) : carillon d'accueil.
  - [Alt Caméras & Sécurité (Arlo)](https://alt-erre.github.io/jeedom-docs/altArlo/) : extinction des caméras intérieures.

### 3. Livraison de Colis Sécurisée à Distance
- **Déclencheur** : Sonnette du livreur et échange vidéo à l'entrée.
- **Action & Synergie** : Déverrouillage temporaire après identification vidéo sur la sonnette et reverrouillage automatique.
- **Plugins complémentaires associés** :
  - [Alt Caméras & Sécurité (Arlo)](https://alt-erre.github.io/jeedom-docs/altArlo/) : visiophonie d'entrée.

---

## 5. Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux Conditions Générales d'Utilisation du Jeedom Market :
- **Fonctionnement 100 % Local (Zéro Cloud)** : Toutes les communications s'effectuent exclusivement sur votre réseau local (entre Jeedom et votre Nuki Bridge en HTTP signé `SHA-256`, et/ou entre Jeedom et votre broker MQTT local pour les Smart Lock 3.0/4.0 Pro & Ultra). Aucune donnée d'état ni aucun code d'accès n'est transmis à un serveur externe.
- **Protection absolue des secrets (Zéro secret dans `ps aux`)** : Le Token API du Nuki Bridge, le mot de passe du broker MQTT local et la clé API interne Jeedom ne sont **jamais** passés en argument de ligne de commande (`ps aux`) ni affichés dans les journaux (`logs`). Ils sont transmis au démon Python via le fichier éphémère `/tmp/jeedom/altNuki/daemon_config.json` verrouillé avec les permissions strictes `0600` et supprimé automatiquement à l'arrêt du démon (`@unlink`).
- **Hachage cryptographique des codes PIN (`SHA-256`)** : Les codes PIN locaux configurés dans l'onglet *Clavier Nuki Keypad & Utilisateurs* sont immédiatement hachés en `SHA-256` avant sauvegarde (`pin_hash`) et ne sont jamais stockés en clair.
- **Isolation technique** : Le plugin n'écrit aucun fichier en dehors de son répertoire, de `/tmp/jeedom/altNuki` et de ses propres journaux Jeedom, et utilise uniquement un environnement virtuel Python isolé (`resources/venv`) composé de bibliothèques sous licences permissives compatibles (`aiohttp`, `requests`, `paho-mqtt`, `certifi`).

---

## 6. Licence & Mentions Légales

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Licence** : Propriétaire - Tous droits réservés (réinstallations illimitées sur les propres équipements de l'acheteur conformément aux CGU du Jeedom Market).
- **Non-affiliation** : Ce plugin est une création originale et indépendante. Il n'est ni affilié, ni approuvé, ni édité par Jeedom SAS ou Nuki Home Solutions GmbH. Les marques citées appartiennent à leurs propriétaires respectifs et sont mentionnées uniquement à titre de référence de compatibilité nécessaire (Art. L.713-6 CPI).
