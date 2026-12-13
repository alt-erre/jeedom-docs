# Alt Électromobilité & Charge (Tesla) - Plugin Jeedom (`altTesla`)

**Alt Électromobilité & Charge (Tesla)** (`altTesla`) est un plugin Jeedom de **supervision et de pilotage 100 % Local Bluetooth Low Energy (Zéro Cloud, Zéro Internet, Zéro abonnement Fleet API)** dédié aux véhicules électriques compatibles Tesla stationnés à portée radio de votre box domotique (garage, carport, allée).

Il communique directement de votre contrôleur Bluetooth Linux (`hci0` / `hciX`) vers le véhicule via le **Tesla Vehicle Command Protocol over BLE** chiffré de bout en bout (clé virtuelle locale **ECDSA NIST P-256 `prime256v1`** autorisée une seule fois avec votre carte clé NFC sur la console centrale) et vous permet de :
- **Détecter automatiquement l'arrivée et le départ du véhicule au garage** par écoute passive non-intrusive des balises Bluetooth Low Energy (`S<sha1(VIN)[:16]>C`), avec mesure du signal radio RSSI (`dBm`), sans jamais réveiller l'ordinateur de bord.
- **Lire l'état de sécurité et des ouvrants sans réveiller la voiture (`VCSEC` Sleep-Safe)** : verrouillage, état d'endormissement (`online` / `asleep`), portes avant/arrière, coffre arrière, coffre avant (*Frunk*), trappe de charge et présence de la carte/clé utilisateur.
- **Piloter localement la recharge électrique et le surplus solaire (`5 A` à `32 A`)** : démarrage/arrêt de la charge, réglage fin de l'intensité en ampères (`charge_amps_set` de `5 A` à `32 A` au pas de `1 A`), modification de la limite de batterie (`charge_limit_set` de `50 %` à `100 %`), ouverture et déverrouillage du câble de la trappe de charge, suivi temps réel du SoC (`%`), de l'autonomie (`km`), de la puissance (`kW`), de la tension (`V`), du courant (`A`), de l'énergie ajoutée (`kWh`) et du temps restant (`min`).
- **Piloter la climatisation, les ouvrants et la sécurité en local** : pré-conditionnement de l'habitacle (`climate_on` / `climate_off`), consigne de température (`15 °C` à `28 °C`), mode **Sentinelle** (`sentry_on` / `sentry_off`), verrouillage/déverrouillage, ouverture des coffres, aération/fermeture des vitres, appel de phares et klaxon.
- **Protéger la batterie contre toute consommation fantôme (*Vampire Drain*)** grâce au moteur **Smart Sleep Guard** qui sépare strictement les requêtes basses consommations (`VCSEC`) des lectures complètes (`Infotainment`) et interdit toute interrogation de l'ordinateur principal lorsqu'une phase d'endormissement est en cours.

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Pilotage 100 % local BLE, gratuit et sans abonnement** : contrôle direct par Bluetooth Low Energy via le protocole officiel chiffré ECDSA P-256 (BlueZ), éliminant toute dépendance aux serveurs distants ou forfaits Fleet API payants.
- **Architecture bi-niveau respectueuse du sommeil (*Anti-Vampire Drain*)** : écoute passive continue des trames radio et lecture de sécurité `VCSEC` sans réveiller l'ordinateur de bord principal (`Infotainment`), garantissant zéro perte d'autonomie fantôme.
- **Régulation dynamique du courant de charge au pas de 1 A (5 à 32 A)** : modulation fine en direct de l'intensité de recharge idéale pour le délestage dynamique du compteur et l'optimisation maximale du surplus solaire photovoltaïque.
- **Autonomie totale en cas de coupure Internet** : ouverture des coffres, trappe de charge, préchauffage et verrouillage restant 100 % opérationnels même sans connexion réseau externe.

---

## 1. Prérequis, Véhicules & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, Mini-PC Debian 11 / 12, Python ≥ 3.9).
- **Véhicule cible de référence :**
  - **Tesla Model X millésime 2023 (Palladium / Hardware 4 - HW4)** *(adaptateur USB Bluetooth BLE externe pour la Jeedom Luna en cours de sélection/validation parmi les chipsets supportés par BlueZ ARM64)*.

### 1.1. Modèles de véhicules compatibles (Protocole BLE local)
- **Tesla Model 3** : toutes années (2018+, y compris *Highland*).
- **Tesla Model Y** : toutes années (y compris *Juniper*).
- **Tesla Model S & Model X** : millésimes **2021 et ultérieurs** (*Palladium* dotés de la clé sur téléphone Bluetooth Low Energy).
- **Tesla Cybertruck** : toutes années.

> **Important :** Les anciennes **Model S et Model X produites avant 2021** (*Legacy* MCU1/MCU2 dépourvues du contrôleur Bluetooth BLE `VCSEC` et de la fonction *Clé sur téléphone*) ne prennent pas en charge le protocole local Tesla BLE.

### 1.2. Contrôleur Bluetooth sur la box Jeedom (Cas particulier de la Jeedom Luna)
La portée utile du Bluetooth Low Energy entre la box Jeedom et la voiture est typiquement de **5 à 12 mètres** (idéal lorsque la box Jeedom est installée dans le garage ou une pièce attenante) :
- **Jeedom Luna** : la carte mère de la Jeedom Luna commerciale ne comporte **pas** de puce Bluetooth interne soudée (`hci0` absent d'origine). Il suffit de brancher sur son port USB 2.0 libre un **dongle USB Bluetooth 4.0 BLE Plug-and-Play sous Linux ARM (`BlueZ`)** :
  - **Modèles recommandés (reconnus immédiatement sans pilote externe)** : **ASUS USB-BT400** (chipset Broadcom `BCM20702`) ou **TP-Link UB400** (chipset Qualcomm/CSR `CSR8510`).
  - **À éviter sur box ARM** : les clés génériques Bluetooth 5.1 / 5.3 à puce Realtek (`RTL8761B`) qui nécessitent souvent un firmware propriétaire absent des noyaux ARM embarqués.
  - **Astuce radio** : si le véhicule est stationné à plus de 6-8 mètres ou séparé par un mur porteur, utilisez une courte **rallonge USB 2.0 de 30 à 50 cm** pour éloigner le dongle du châssis de la box et de son port Zigbee interne (`2,4 GHz`).
- **Jeedom Atlas, Raspberry Pi 3B+ / 4 / 5, Mini-PC Debian 11/12** : contrôleur Bluetooth intégré (`hci0`) ou dongle USB BLE dédié (`hci0` / `hci1`).

---

## 2. Installation & Appairage Local Hors-Ligne (Carte NFC)

Aucun compte Tesla Cloud, identifiant, mot de passe ou clé développeur n'est requis :

1. **Installation des dépendances (`Configuration -> Dépendances`)** :
   - Installe automatiquement la pile Linux `BlueZ`, le paquet `golang-go` de compilation locale, un environnement virtuel Python isolé (`resources/venv` avec `bleak`, `cryptography`, `requests`, `certifi`) et compile localement l'utilitaire officiel open-source `tesla-control` (`teslamotors/vehicle-command`, licence Apache-2.0) dans `resources/bin/tesla-control` avec les capacités noyau `cap_net_admin,cap_net_raw=eip`.
   - Exécuté en priorité basse (`nice -n 19` / `ionice -c 3`) pour préserver la réactivité de la Jeedom Luna.
2. **Création du véhicule & Détection BLE au garage** :
   - Créez un équipement dans `Plugins -> Énergie -> Alt Électromobilité & Charge (Tesla)` et renseignez les **17 caractères du VIN** de votre véhicule (visible en bas du pare-brise côté conducteur ou dans l'onglet *Logiciel* de l'écran central).
   - Le plugin calcule automatiquement le nom radio BLE du véhicule (`S<sha1(VIN)[:16]>C`). Cliquez sur **`Scanner les Tesla BLE à portée`** pour vérifier la réception radio dans le garage (`RSSI`).
3. **Assistant d'appairage local en 4 étapes (onglet Équipement)** :
   - **Étape 1** : Cliquez sur **`Générer la paire de clés locale`** (crée une clé privée ECDSA `prime256v1` stockée uniquement sur votre box en permissions `0600`).
   - **Étape 2** : Munissez-vous de votre **carte clé NFC officielle Tesla** et assurez-vous que moins de 20 clés sont enregistrées dans le menu *Verrouillage* du véhicule.
   - **Étape 3** : Cliquez sur **`Envoyer la demande d'appairage BLE`**, puis **posez votre carte clé NFC sur la console centrale** (ou le montant conducteur selon modèle) et validez la notification d'ajout de clé affichée sur l'écran tactile de la voiture.
   - **Étape 4** : Cliquez sur **`Vérifier l'enrôlement sur le véhicule`** pour confirmer que la clé publique Jeedom est reconnue par le domaine `VCSEC`.

---

## 3. Architecture « Smart Sleep Guard » (Zéro Vampire Drain)

Une Tesla possède deux domaines électroniques distincts accessibles en Bluetooth Low Energy :

| Domaine BLE | Consommation véhicule | Informations & Actions disponibles | Stratégie `altTesla` |
| :--- | :---: | :--- | :--- |
| **1. `VCSEC` (*Vehicle Security Controller*)** | **Quasi nulle** (ne réveille **pas** l'ordinateur principal) | Présence garage (`present`), signal `RSSI`, état veille/éveil (`sleep_state`), verrouillage (`locked`), portes, coffres, trappe de charge, présence utilisateur | Interrogé périodiquement (`120 s` par défaut) + écoute BLE passive (`30 s`) en toute innocuité, même la nuit. |
| **2. `Infotainment` (*Car Computer*)** | **Élevée si réveillé** (~`150-250 W` tant qu'éveillé) | Niveau batterie `%`, autonomie `km`, puissance `kW`, tension `V`, ampères `A`, consigne et limite de charge, températures int./ext., Sentinelle, odomètre, commandes de charge et de climatisation | Interrogé **uniquement** lorsque le véhicule est **déjà éveillé** ou **en cours de charge**, et suspendu automatiquement après la fenêtre *Sleep Guard* (`15 min` par défaut) pour laisser le véhicule s'endormir. |

> **Réveil à la demande :** Lorsqu'un scénario Jeedom (ex. démarrage du surplus solaire ou préchauffage matinal) ou l'utilisateur exécute une commande `charge_start`, `charge_amps_set`, `climate_on` ou `wake`, le démon réveille automatiquement le domaine `Infotainment` via BLE avant d'exécuter l'ordre chiffré.

---

## 4. Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Toutes les commandes de l'équipement **`Véhicule Tesla (BLE Local)`** sont utilisables dans les scénarios Jeedom sous la forme `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** (`binary`, `numeric`, `string`) : utilisables comme **déclencheurs** (ex. arrivée au garage sur `#[Garage][Ma Tesla][Présent au garage]# == 1`) ou dans les conditions **`SI` / `TANT QUE`**.
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** (`action / other` sans paramètre, `action / slider` en transmettant la consigne numérique via `#slider#` ou une formule de calcul).

Afin de garantir **zéro consommation fantôme (*Anti-Vampire Drain*)**, les **61 commandes** (`38 info` + `23 action`) d'un équipement **`Véhicule Tesla (BLE Local)`** sont réparties entre le domaine basse consommation **`VCSEC`** (qui n'interrompt jamais le sommeil de la voiture) et le domaine **`Infotainment`** (ordinateur principal).

### 4.1. Domaine Passif `VCSEC` & Balises BLE (*Sleep-Safe* - Ne réveillent pas le véhicule)

Ces **13 commandes `info`** et **9 commandes `action`** interrogent ou pilotent exclusivement les annonces radio Bluetooth Low Energy et le contrôleur de sécurité carrosserie (`VCSEC` / `body-controller-state`), sans réveiller l'ordinateur principal (`Infotainment`) :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres (`VCSEC` sans réveil) |
| :--- | :--- | :--- | :--- |
| **Présent au garage** | `present_home` | `info / binary` | **Déclencheur d'arrivée / départ sans réveil** : `1` = balise BLE du véhicule captée au garage, `0` = véhicule absent. |
| **Signal BLE garage** | `ble_rssi` | `info / numeric` | Niveau du signal radio Bluetooth Low Energy mesuré en `dBm` (`-120` à `0`). |
| **État veille** | `sleep_status` | `info / string` | État du véhicule : `awake` (éveillé), `asleep` (endormi au garage), `away` (hors portée BLE) ou `unknown`. |
| **Éveillé** | `online_state` | `info / binary` | `1` si l'ordinateur principal (`Infotainment`) est actuellement éveillé, `0` s'il dort ou est hors portée. |
| **Verrouillé** | `locked` | `info / binary` | `1` = portes verrouillées, `0` = véhicule déverrouillé (lu sur `VCSEC` sans réveiller la voiture). |
| **Occupant présent** | `user_present` | `info / binary` | `1` = conducteur / clé détecté à bord (`userPresence`), `0` = habitacle inoccupé. |
| **Portes ouvertes** | `doors_open` | `info / binary` | `1` si au moins une portière avant ou arrière est ouverte, `0` si toutes sont fermées. |
| **Vitres entrouvertes** | `windows_open` | `info / binary` | `1` si au moins une vitre est ouverte ou en position d'aération, `0` si toutes sont fermées. |
| **Coffre avant ouvert** | `frunk_open_state` | `info / binary` | `1` = coffre avant (*Frunk*) ouvert, `0` = fermé. |
| **Coffre arrière ouvert** | `trunk_open_state` | `info / binary` | `1` = coffre arrière ouvert, `0` = fermé. |
| **Trappe de charge ouverte** | `charge_port_open_state` | `info / binary` | `1` = trappe de charge ouverte, `0` = fermée. |
| **Clé BLE appairée** | `key_paired` | `info / binary` | `1` = clé cryptographique locale Jeedom appairée et reconnue par le véhicule, `0` = non enrôlée. |
| **Dernière synchro BLE** | `last_sync` | `info / string` | Horodatage de la dernière communication BLE locale réussie. |
| **Rafraîchir (Sans réveil)** | `refresh` | `action / other` | Interroge immédiatement l'état de sécurité et des ouvrants (`VCSEC`) **sans réveiller** le véhicule. |
| **Verrouiller** | `lock` | `action / other` | Verrouille immédiatement le véhicule en BLE local (`VCSEC`, sans réveiller l'Infotainment). |
| **Déverrouiller** | `unlock` | `action / other` | Déverrouille le véhicule en BLE local (`VCSEC`, sans réveiller l'Infotainment). |
| **Ouvrir coffre avant (Frunk)** | `frunk_open` | `action / other` | Déverrouille l'ouverture du coffre avant (*Frunk*) via `VCSEC`. |
| **Actionner coffre arrière** | `trunk_toggle` | `action / other` | Ouvre ou referme le hayon / coffre arrière motorisé (`trunk-move` via `VCSEC`). |
| **Ouvrir trappe de charge** | `charge_port_open` | `action / other` | Ouvre et déverrouille la trappe de charge en BLE local (`VCSEC`). |
| **Fermer trappe de charge** | `charge_port_close` | `action / other` | Referme la trappe de charge motorisée (`VCSEC`). |
| **Entrouvrir les vitres** | `windows_vent` | `action / other` | Entrouvre les 4 vitres en position d'aération estivale (`windows-vent` via `VCSEC`). |
| **Fermer les vitres** | `windows_close` | `action / other` | Remonte complètement les 4 vitres (`windows-close` via `VCSEC`). |

---

### 4.2. Domaine `Infotainment` - Batterie, Régulation de Charge (`5-32 A`), Climatisation & Véhicule

Les **25 commandes `info`** ci-dessous sont lues automatiquement lorsque le véhicule est éveillé ou en cours de charge (puis protégées par le *Smart Sleep Guard*). Lorsqu'un scénario exécute l'une des **14 commandes `action`** de cette section alors que la voiture dort (`sleep_status == "asleep"`), le démon réveille automatiquement le véhicule en BLE avant d'envoyer l'ordre chiffré :

#### Batterie & Pilotage de la Recharge (`5 A` à `32 A`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres (`Infotainment`) |
| :--- | :--- | :--- | :--- |
| **Batterie** | `battery_level` | `info / numeric` | Niveau de charge SoC de la batterie de traction en `%` (`0` à `100`, historisé par défaut). |
| **Batterie utilisable** | `usable_battery_level` | `info / numeric` | Pourcentage de batterie réellement utilisable hors réserve froide en `%` (`0` à `100`). |
| **Autonomie estimée** | `battery_range_km` | `info / numeric` | Autonomie restante estimée en `km`. |
| **État de charge** | `charging_state` | `info / string` | État courant : `Disconnected`, `Stopped`, `Starting`, `Charging` ou `Complete`. |
| **Câble branché** | `plugged_in` | `info / binary` | `1` = câble de recharge raccordé au véhicule, `0` = câble débranché. |
| **Puissance de charge** | `charger_power_kw` | `info / numeric` | Puissance de recharge instantanée mesurée en `kW` (historisé par défaut). |
| **Intensité mesurée** | `charger_amps` | `info / numeric` | Courant réel appelé par le chargeur embarqué en `A` (`0` à `48 A`). |
| **Consigne intensité charge** | `charge_amps_request` | `info / numeric` | Consigne d'intensité active enregistrée dans le véhicule en `A` (`5` à `32 A`). |
| **Tension de charge** | `charger_voltage` | `info / numeric` | Tension électrique mesurée par le chargeur embarqué en `V`. |
| **Phases de charge** | `charger_phases` | `info / numeric` | Nombre de phases actives détectées (`1` en monophasé à `3` en triphasé). |
| **Limite de charge** | `charge_limit_soc` | `info / numeric` | Seuil d'arrêt automatique de charge configuré sur le véhicule en `%` (`50` à `100 %`). |
| **Temps restant charge** | `minutes_to_full` | `info / numeric` | Durée restante estimée jusqu'à la limite de charge en `min`. |
| **Énergie ajoutée session** | `charge_energy_added` | `info / numeric` | Énergie rechargée au cours de la session courante en `kWh`. |
| **Réveiller & Actualiser tout** | `wake` | `action / other` | Réveille volontairement l'ordinateur principal en BLE et rafraîchit toutes les mesures Batterie, Climatisation, Ouvrants et Pneus. |
| **Démarrer la charge** | `charge_start` | `action / other` | Démarre la recharge électrique (réveil BLE automatique si le véhicule dormait). |
| **Arrêter la charge** | `charge_stop` | `action / other` | Interrompt la recharge électrique en cours (`charging-stop`). |
| **Régler intensité de charge** | `charge_amps_set` | `action / slider` | Module en direct le courant de charge au pas de `1 A` (`#slider#` de `5` à `32 A`) pour le suivi du surplus solaire ou le délestage dynamique. |
| **Régler limite de charge** | `charge_limit_set` | `action / slider` | Définit le plafond SoC de fin de charge (`#slider#` de `50` à `100 %`, ex. `80` au quotidien, `100` avant un long trajet). |

#### Climatisation (`15 °C` à `28 °C`), Dégivrage, Sentinelle, Pneus (TPMS) & Conduite

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres (`Infotainment`) |
| :--- | :--- | :--- | :--- |
| **Température intérieure** | `inside_temp` | `info / numeric` | Température mesurée à l'intérieur de l'habitacle en `°C`. |
| **Température extérieure** | `outside_temp` | `info / numeric` | Température extérieure mesurée par le véhicule en `°C`. |
| **Climatisation active** | `climate_on_state` | `info / binary` | `1` = conditionnement thermique de l'habitacle actif, `0` = arrêté. |
| **Consigne climatisation** | `climate_setpoint` | `info / numeric` | Température cible réglée dans l'habitacle en `°C` (`15` à `28 °C`). |
| **Dégivrage actif** | `defrost_state` | `info / binary` | `1` = dégivrage avant/arrière actif, `0` = inactif. |
| **Mode Sentinelle** | `sentry_state` | `info / binary` | `1` = surveillance vidéo **Sentinelle** active, `0` = désactivée. |
| **Pression pneu AVG** | `tpms_fl` | `info / numeric` | Pression TPMS du pneu avant gauche en `bar`. |
| **Pression pneu AVD** | `tpms_fr` | `info / numeric` | Pression TPMS du pneu avant droit en `bar`. |
| **Pression pneu ARG** | `tpms_rl` | `info / numeric` | Pression TPMS du pneu arrière gauche en `bar`. |
| **Pression pneu ARD** | `tpms_rr` | `info / numeric` | Pression TPMS du pneu arrière droit en `bar`. |
| **Rapport engagé** | `shift_state` | `info / string` | Position de transmission (`P`, `D`, `R`, `N`). |
| **Vitesse** | `speed_kmh` | `info / numeric` | Vitesse instantanée en `km/h`. |
| **Activer climatisation** | `climate_on` | `action / other` | Démarre le préchauffage ou le rafraîchissement de l'habitacle (`climate-on`). |
| **Arrêter climatisation** | `climate_off` | `action / other` | Coupe le conditionnement thermique de l'habitacle (`climate-off`). |
| **Régler température habitacle** | `climate_temp_set` | `action / slider` | Ajuste la consigne de température de l'habitacle (`#slider#` de `15` à `28 °C` au pas de `0,5 °C`). |
| **Activer dégivrage** | `defrost_on` | `action / other` | Lance le préchauffage / dégivrage hivernal avant départ. |
| **Arrêter dégivrage** | `defrost_off` | `action / other` | Coupe le dégivrage et la climatisation. |
| **Activer Sentinelle** | `sentry_on` | `action / other` | Active le mode de surveillance **Sentinelle** (`sentry-mode on`). |
| **Désactiver Sentinelle** | `sentry_off` | `action / other` | Désactive le mode **Sentinelle** (`sentry-mode off`, ex. automatiquement à l'arrivée dans votre garage privé pour éviter sa consommation). |
| **Appel de phares** | `flash_lights` | `action / other` | Émet un appel de phares (`flash-lights`). |
| **Klaxonner** | `honk` | `action / other` | Déclenche un coup de klaxon (`honk`, ex. dissuasion sur alarme périmétrique du garage). |

---

## 5. Exemple de Scénario Local : Régulation de Charge sur Surplus Solaire (`5-32 A`)

Déclencheur : changement de votre mesure locale de surplus photovoltaïque (ex. pince ampèremétrique locale ou TIC Linky local), programmé toutes les 2 à 3 minutes en journée :

1. **`SI`** `#[Garage][Ma Tesla][Présent au garage]# == 1` **`ET`** `#[Garage][Ma Tesla][Câble branché]# == 1` **`ET`** `#[Garage][Ma Tesla][Batterie]# < #[Garage][Ma Tesla][Limite de charge]#` :
   - Calculer l'intensité disponible : `floor(#surplus_watts# / 230)` (en monophasé `230 V`).
   - **`SI`** intensité ≥ 5 A :
     - Si `#[Garage][Ma Tesla][État de charge]# != "Charging"`, exécuter `#[Garage][Ma Tesla][Démarrer la charge]#`.
     - Exécuter `#[Garage][Ma Tesla][Régler intensité de charge]#` avec `min(32, max(5, floor(#surplus_watts# / 230)))`.
   - **`SINON`** (surplus insuffisant pendant plus de 5 min) :
     - Exécuter `#[Garage][Ma Tesla][Arrêter la charge]#`.

Toute la boucle (compteur d'énergie local → Jeedom → Bluetooth BLE → chargeur embarqué de la voiture) fonctionne **même en cas de coupure totale de fibre/Internet ou d'indisponibilité des serveurs Tesla**.

---

## 6. Widgets « Dark Glass » `v1.4` & Compatibilité Kiosk TV (`altTvDashboard`)

- **Widgets Dashboard & Mobile « Dark Glass » (`alt-erre` v1.4)** :
  - Supportent les **9 thèmes de couleur** (*Noir / Dark Glass*, *Blanc / Light Glass*, *Bleu Profond*, *Cyan / Turquoise*, *Vert Émeraude*, *Ambre / Or*, *Orange / Cuivré*, *Rouge / Carmin*, *Violet / Améthyste*) ainsi que l'option globale **`widgetCategoryHeader`** colorant la barre de titre selon la catégorie Jeedom (*Énergie*).
  - **3 onglets intégrés** (*Charge & Énergie*, *Climatisation*, *Accès & Sécurité*) avec jauge visuelle SoC vs Limite, curseurs `5-32 A` / `50-100 %` / `15-28 °C` et boutons de barre de titre circulaires `26x26 px` (*Rafraîchir VCSEC sans réveil* et *Réveiller véhicule*).
- **Compatibilité Kiosk TV 10-Foot (`altTvDashboard`)** :
  - Implémente nativement `getKioskWidgetData()` dans la catégorie *Climat, Chauffage & Énergie* avec paliers rapides à la télécommande (`6 A`, `10 A`, `13 A`, `16 A`, `24 A`, `32 A` et limites `60 %` à `100 %`).

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Régulation Solaire Dynamique & Zéro Énergie Réseau
- **Déclencheur** : Variation du surplus de production photovoltaïque en journée.
- **Action & Synergie** : Modulation continue du courant de charge (5 A à 32 A) en BLE local selon le surplus photovoltaïque mesuré.
- **Plugins complémentaires associés** :
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : mesure en temps réel du surplus solaire.

### 2. Pré-Climatisation Matinale & Dégivrage Hivernal Automatique
- **Déclencheur** : Heure de départ calculée selon l'agenda ou les cours des enfants.
- **Action & Synergie** : Dégivrage et préchauffage de l'habitacle synchronisés avec les horaires de cours ou de travail.
- **Plugins complémentaires associés** :
  - [Alt Vie Scolaire (Pronote)](https://alt-erre.github.io/jeedom-docs/altPronote/) & [Alt Vie Sportive (SportEasy)](https://alt-erre.github.io/jeedom-docs/altSportEasy/) : synchronisation des horaires de départ.
  - [Alt Café & Home Connect (Siemens)](https://alt-erre.github.io/jeedom-docs/altSiemens/) : préparation de la boisson matinale.
  - [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) : confort d'accès immédiat.

### 3. Accueil du Véhicule & Sécurisation Extérieure
- **Déclencheur** : Détection BLE de l'approche du véhicule près du garage.
- **Action & Synergie** : Ouverture du portail, allumage des projecteurs d'allée et déverrouillage de la porte dès l'arrivée de la voiture.
- **Plugins complémentaires associés** :
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : motorisation du portail.
  - [Alt Caméras & Sécurité (Arlo)](https://alt-erre.github.io/jeedom-docs/altArlo/) & [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : allée lumineuse sécurisée.
  - [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) : ouverture automatique de la porte.

---

## 7. Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux Conditions Générales d'Utilisation du Jeedom Market :
- **Fonctionnement 100 % Local (Zéro Cloud)** : Toutes les communications s'effectuent exclusivement en Bluetooth Low Energy directement entre votre box Jeedom et votre véhicule. Aucun identifiant de compte Tesla, jeton OAuth, coordonnée GPS ni numéro VIN n'est transmis sur Internet ou vers un serveur tiers. Le plugin n'expose par ailleurs volontairement aucune commande de géolocalisation GPS afin de préserver la confidentialité des déplacements des occupants du foyer.
- **Protection absolue des secrets (Zéro secret dans `ps aux`)** : Ni la clé API interne Jeedom (`apikey`), ni le numéro VIN, ni les chemins des clés cryptographiques ne sont passés en argument de ligne de commande (`ps aux`) ou affichés en clair dans les logs. La configuration du démon est transmise via `/tmp/jeedom/altTesla/daemon_config.json` verrouillé en permissions `0600` et supprimé automatiquement à l'arrêt du démon (`@unlink`), et les paramètres sensibles de `tesla-control` sont passés exclusivement par variables d'environnement de processus enfant (`TESLA_VIN`, `TESLA_KEY_FILE`, `TESLA_CACHE_FILE`).
- **Stockage cryptographique durci & Écriture atomique POSIX** : Les paires de clés locales ECDSA `prime256v1` sont conservées dans `data/keys/` protégé par un fichier `.htaccess` (`Require all denied`), des permissions `0700` sur le dossier et `0600` sur chaque clé privée, avec écriture atomique POSIX (`.tmp` + `fflush`/`fsync` + `rename`) protégeant la mémoire eMMC (notamment sur **Jeedom Luna**) contre toute corruption en cas de coupure électrique.
- **Isolation technique & Licences permissives** : Le plugin n'écrit aucun fichier en dehors de son répertoire d'installation, de `/tmp/jeedom/altTesla` (cache de session BLE en RAM `tmpfs` borné par rotation LRU) et de ses propres journaux Jeedom. Il s'appuie exclusivement sur des composants sous licences permissives compatibles (`teslamotors/vehicle-command` sous Apache-2.0, `bleak` sous MIT, `cryptography` sous Apache-2.0/BSD, `requests` et `certifi` sous Apache-2.0/MPL-2.0) sans aucune dépendance Copyleft GPL/AGPL.

---

## 8. Licence & Mentions Légales

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Licence** : Propriétaire - Tous droits réservés (avec réinstallations illimitées sur les propres équipements de l'acheteur conformément aux CGU du Jeedom Market).
- **Non-affiliation** : Ce plugin est une création originale et indépendante. Il n'est ni affilié, ni approuvé, ni sponsorisé, ni édité par Jeedom SAS ou Tesla, Inc. La marque Tesla et les noms de modèles cités appartiennent à leurs propriétaires respectifs et sont mentionnés exclusivement à titre de référence nécessaire pour indiquer la destination et la compatibilité technique du logiciel (Art. L.713-6 I b du Code de la propriété intellectuelle).
