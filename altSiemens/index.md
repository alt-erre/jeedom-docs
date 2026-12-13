# Plugin Jeedom - Alt Café & Home Connect (Siemens) (`altSiemens`)

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés  
**Catégorie :** Automatisme / Électroménager Connecté Local  

---

## Présentation

Le plugin **Alt Siemens** (`altSiemens`) permet de piloter en **100 % local** (sans dépendance au cloud ni limite de quota d'appels API) les appareils électroménagers **Siemens / BSH Home Connect** et tout particulièrement la machine à café expresso broyeur **Siemens EQ900** (`TQ903`, `TQ905`, `TQ907`...) ainsi que les séries **EQ700 / EQ.9**.

Comme le plugin `altCambridgeAudio`, il repose sur un démon Python asynchrone léger (`resources/altSiemensd.py`) qui maintient une connexion **WebSocket locale chiffrée** directement avec chaque appareil sur votre réseau local :
- **Mode AES-CBC + HMAC-SHA256** (`ws://<ip>:80/homeconnect`) - utilisé nativement par la **Siemens EQ900**
- **Mode TLS-PSK** (`wss://<ip>:443/homeconnect`) - utilisé par certains gros électroménagers BSH

---
### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Communication directe 100 % locale LAN sans aucun cloud au quotidien** : dialogue direct sur réseau local via WebSocket chiffré (**AES-CBC + HMAC-SHA256** sur port 80 ou **TLS-PSK** sur port 443), fonctionnant même lors d'une coupure Internet totale et sans être tributaire des quotas d'appels API Cloud.
- **Contrôles Barista d'exception pour machines à café expresso broyeurs** : prise en charge intégrale de la **Siemens EQ.900 DualBean** (sélection du bac à grains gauche/droit, intensité barista jusqu'à TripleShot, volume précis au millilitre de 20 à 500 ml, température d'extraction de 88 à 96 °C, débit d'arôme Standard/Intense/Intense+ et recettes spécialités du monde).
- **Supervision multi-appareils Home Connect** : compatibilité homogène avec les fours, lave-linge, sèche-linge, lave-vaisselle, hottes et réfrigérateurs connectés.
- **Télémétrie d'entretien préventif** : alertes en temps réel pour le remplissage d'eau, de grains ou de lait, bac à marc plein, détartrage et nettoyage requis.
- **Sauvegarde et restauration autonome des clés locales** : assistant d'appairage ponctuel avec export/import sécurisé des identifiants et clés de chiffrement en fichier JSON hors-ligne.

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis réseau & clés locales :**
  - Appareil électroménager connecté au Wi-Fi local (ports locaux TCP `80` ou `443`) et déjà associé une première fois à votre compte **Home Connect / SingleKey ID** afin d'extraire ses clés de chiffrement locales (`PSK`, `IV`) et son profil XML via l'assistant intégré.
- **Matériel physiquement testé et validé par l'auteur :**
  - **Machine à café expresso broyeur Siemens EQ900 (`TQ905DF9`)**.
- **Autres équipements compatibles (protocole local BSH Home Connect) :**
  - **Machines à café :** Siemens EQ900 (`TQ903`, `TQ905`, `TQ907`), EQ700, EQ.9, machines encastrables Siemens/Bosch/Gaggenau/Neff.
  - **Électroménager BSH Home Connect :** Lave-vaisselle, fours, lave-linge, sèche-linge, réfrigérateurs, caves à vin et hottes compatibles Home Connect.

---

## Fonctionnalités dédiées à la machine à café Siemens EQ900

1. **Alimentation & Statut Temps Réel** :
   - Allumer (`On`), Mise en veille (`Off` / `Standby`), Basculer (`power_toggle`)
   - Statut de fonctionnement temps réel (`Prêt`, `En cours`, `En veille`, `Action requise`, `Terminé`)
   - Progression en `%` et temps restant formaté
   - État de la porte et autorisation du démarrage à distance (`RemoteStartAllowed`)

2. **Catalogue complet des boissons (Specialty & CoffeeWorld)** :
   - *Espresso*, *Espresso Macchiato*, *Double Espresso (Doppio)*, *Ristretto*
   - *Caffè Crema*, *Americano*, *Verlängerter*, *Cafetière (Pot)*
   - *Cappuccino*, *Latte Macchiato*, *Café au lait*, *Flat White*, *Cortado*, *Wiener Melange*
   - *Mousse de lait*, *Lait chaud*, *Eau chaude*
   - Programmes d'entretien : *Rinçage rapide*, *Nettoyage système lait*, *calc'nClean*
   - Découverte dynamique de toutes les boissons supplémentaires présentes dans le profil XML de votre machine.

3. **Contrôles Barista (`baristaMode` & `DualBean`)** :
   - **Intensité du café (`BeanAmount`)** : *Très doux (1 grain)* à *Très fort (5 grains)*, *DoubleShot*, *DoubleShot+*, *DoubleShot++*, *TripleShot*
   - **Volume de la boisson (`FillQuantity`)** : Curseur de `20 ml` à `500 ml` + boutons rapides `-10 ml` / `+10 ml`
   - **Température d'infusion (`CoffeeTemperature`)** : `88 °C` à `96 °C` (*Normale*, *Élevée*, *Très élevée*)
   - **Sélection du bac à grains (`BeanContainerSelection`)** : *Bac à grains 1 (Gauche)* ou *Bac à grains 2 (Droite)* (spécifique EQ900 DualBean)
   - **Profil d'arôme / Vitesse d'extraction (`FlowRate`)** : *Standard*, *Intense*, *Intense+*
   - **Mode 2 Tasses (`MultipleBeverages`)** et **Chauffe-tasses (`CupWarmer`)**

4. **Capteurs d'alertes & Entretien** :
   - Alerte *Réservoir d'eau vide* (`water_tank_empty`)
   - Alerte *Bac à marc / égouttoir plein* (`drip_tray_full`)
   - Alerte *Bac à grains vide* (`bean_container_empty`)
   - Alerte *Réservoir de lait* (`milk_container_empty`)
   - Alertes *Détartrage requis* (`descaling_needed`) et *Nettoyage requis* (`cleaning_needed`)
   - Synthèse textuelle des alertes (`alert_message`)

5. **Support des autres appareils électroménagers Siemens** :
   - **Lave-vaisselle** (*Eco 50°C*, *Auto 45-65°C*, *Intensif 70°C*, *Express 60°C*, *Silence 50°C*...)
   - **Four** (*Chaleur tournante 4D*, *Convection naturelle*, *Position Pizza*...)
   - **Lave-linge & Sèche-linge** (*Coton*, *Eco 40-60*, *Synthétiques*, *Mix*, *Délicat/Soie*, *Laine*...)
   - **Réfrigérateur / Cave à vin / Hotte / Table de cuisson**

---

## Récupération unique des clés locales (`PSK` / `IV`) & Sauvegarde `.json` hors-ligne

Pour dialoguer en local sur le port `80` (`AES-CBC + HMAC-SHA256`) ou `443` (`TLS-PSK`), chaque appareil Siemens nécessite ses clés de chiffrement locales (`PSK` et `IV`) ainsi que son dictionnaire XML (`_FeatureMapping.xml` et `_DeviceDescription.xml`). Le plugin propose **3 méthodes** au choix :

1. **Assistant intégré SingleKey ID (1x - OAuth2 PKCE)** :
   - Depuis la page du plugin, cliquez sur **Assistant Clés Locales**, puis sur **1. Générer le lien de connexion SingleKey ID**.
   - **Option A (Zéro-F12 - Interception automatique sur Mac ou Windows)** :
     - Cliquez sur le bouton **« Copier la commande d'activation automatique (Mac - Terminal) »** (ou **Windows - PowerShell**) dans l'Étape 1 et exécutez-la sur votre ordinateur. Elle enregistre localement un mini-capteur pour le protocole `hcauth://`.
     - Cliquez ensuite simplement sur **« Ouvrir dans un nouvel onglet »** (compatible tous navigateurs, y compris **Safari**) et connectez-vous à SingleKey ID : à la fin de la connexion, votre ordinateur intercepte automatiquement l'URL `hcauth://auth/prod?code=...` et la copie tout seul dans votre presse-papiers !
     - Revenez sur l'onglet Jeedom : le champ de l'**Étape 2** détecte et colle automatiquement la clé (ou cliquez sur **Coller** / `Cmd+V`).
   - **Option B (Manuelle via l'inspecteur du navigateur)** :
     - Utilisez **Chrome, Brave, Edge ou Firefox** (évitez Safari sur Mac sans l'Option A).
     - Ouvrez manuellement un **nouvel onglet vierge** dans votre navigateur et ouvrez l'inspecteur dans ce nouvel onglet **avant** de coller le lien (**Clic droit → Inspecter**, ou `Cmd + Option + I` sur Mac / `F12` sur PC).
     - Allez dans l'onglet **Console** de l'inspecteur, cliquez sur la roue crantée ⚙️ en haut à droite de la console et cochez **« Preserve log » / « Conserver le journal »**. Collez le lien SingleKey ID dans la barre d'adresse et connectez-vous. Dès la connexion validée, une erreur rouge apparaît dans la **Console** :
       `Failed to launch 'hcauth://auth/prod?code=...' because the scheme does not have a registered handler.`
       Copiez cette ligne (ou l'URL `hcauth://auth/prod?code=...`) et collez-la à l'**Étape 2** de l'assistant !
   - **Option C (Depuis un iPhone ou un iPad - iOS / iPadOS)** :
     - Sur iOS/iPadOS, Safari ne dispose pas de l'outil `F12` par défaut et, si l'application mobile officielle **Home Connect** est installée sur votre iPhone/iPad, iOS intercepte le lien `hcauth://` pour ouvrir l'application (ce qui consomme et invalide immédiatement le code à usage unique !).
     - Si vous souhaitez réaliser l'opération directement depuis votre iPhone ou iPad : installez l'extension Safari gratuite **[Web Inspector](https://apps.apple.com/fr/app/web-inspector/id1584825745)** sur l'App Store, activez-la via le bouton `aA` / Puzzle de Safari (onglet **Console**), connectez-vous à SingleKey ID, et lorsque iOS affiche la fenêtre *« Ouvrir cette page dans Home Connect ? »*, appuyez impérativement sur **« Annuler »** (jamais sur *Ouvrir*), puis copiez l'adresse `hcauth://auth/prod?code=...` affichée dans la Console de *Web Inspector*.
     - *Astuce :* une fois vos clés récupérées une première fois (depuis Mac/PC ou iOS) et votre sauvegarde `.json` enregistrée dans **iCloud Drive / Fichiers**, vous pourrez toujours restaurer vos équipements en 1 clic depuis votre iPhone ou iPad via l'onglet **Méthode 2 (.json)** sans plus jamais passer par `hcauth://`.
   - Le plugin télécharge alors automatiquement vos clés locales (`PSK` / `IV`) et les fichiers XML, puis crée vos équipements Siemens dans Jeedom.
2. **Sauvegarde & Import JSON / ZIP hors-ligne (`PSK` / `IV` / `XML`)** :
   - Dès que vos clés locales sont récupérées (ou à tout moment depuis l'onglet **Méthode 2 : Sauvegarde & Import Hors-Ligne (.json / .zip)** ou via le bouton **`.json`** situé à droite du champ **Clé locale PSK** sur la fiche d'un équipement), vous pouvez **télécharger un fichier `.json` de sauvegarde autonome** contenant vos clés `PSK` et `IV`, le `HAID`, l'adresse IP et l'intégralité du dictionnaire XML (`features`, `programs`, `errors`).
   - Conservez précieusement ce fichier `.json` en dehors de Jeedom : en cas de réinitialisation ou de changement de box Jeedom dans le futur, il vous suffira de l'importer dans l'onglet **Méthode 2** (ou d'importer une archive `.zip` / `devices.json` issue de `homeconnect-profile-downloader` ou `hcpy`) pour restaurer votre machine à café **100 % hors-ligne**, sans jamais avoir à vous reconnecter à SingleKey ID.
   - **Validité permanente des clés locales (`PSK` / `IV`)** : tant que vous ne supprimez pas ou ne réappairez pas l'appareil dans l'application mobile Home Connect (et que vous n'effectuez pas une réinitialisation d'usine de la machine), sa clé `PSK`, son vecteur `IV` et son `HAID` **n'expirent et ne changent jamais**. Votre fichier `.json` mis de côté restera donc valable indéfiniment.
3. **Saisie manuelle** :
   - Créez un équipement avec **Ajouter** et renseignez directement son **Adresse IP**, sa **Clé locale (`PSK`)**, son **Vecteur d'initialisation (`IV`)** et son **HAID**.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Toutes les commandes des appareils **Siemens / BSH Home Connect Local** s'appellent dans les scénarios Jeedom sous la forme `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** (`info / binary`, `info / numeric`, `info / string`) : utilisables comme **déclencheurs** (ex. fin de préparation, réservoir d'eau vide) ou dans les conditions **`SI` / `TANT QUE`**.
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** (`action / other` sans paramètre, `action / slider` via `#slider#`, `action / select` via `#select#`).

### 1. Commandes Communes à Tous les Appareils BSH Home Connect Local

Ces commandes sont créées sur l'ensemble des équipements du plugin (machines à café **Siemens EQ900 / EQ**, lave-vaisselle, fours, lave-linge, sèche-linge, réfrigérateurs et hottes) :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Etat** | `power_state` | `info / binary` | `1` = appareil allumé, `0` = en veille ou éteint (`BSH.Common.Setting.PowerState`). |
| **On** / **Off** / **Basculer Alimentation** | `on` / `off` / `power_toggle` | `action / other` | Allume l'appareil (`On`, lance le préchauffage et le rinçage initial sur machine à café), le met en veille (`Standby`) ou bascule son état. |
| **Rafraîchir** | `refresh` | `action / other` | Force la synchronisation immédiate de tous les états via le démon WebSocket local. |
| **Connecté en local** | `connected` | `info / binary` | `1` = liaison WebSocket locale chiffrée (`AES-CBC` port `80` ou `TLS-PSK` port `443`) établie, `0` = déconnecté. |
| **Statut fonctionnement** | `operation_state` | `info / string` | État opérationnel traduit en français : `Prêt`, `En cours`, `En veille`, `En pause`, `Terminé`, `Action requise`, `Erreur`... |
| **Statut brut BSH** | `operation_state_raw` | `info / string` | Valeur technique Home Connect (`Ready`, `Run`, `Inactive`, `Pause`, `Finished`, `ActionRequired`, `Aborting`). |
| **Porte** | `door_state` | `info / string` | État de la porte de façade ou de service (`Fermée`, `Ouverte`, `Verrouillée`). |
| **Démarrage distant actif** / **Contrôle distant actif** | `remote_start_allowed` / `remote_control_active` | `info / binary` | `1` lorsque l'appareil autorise le lancement de programme à distance (`RemoteStartAllowed`). |
| **Programme actif** / **Programme sélectionné** | `active_program` / `selected_program` | `info / string` | Libellé de la boisson ou du cycle actuellement en cours d'exécution (`active_program`) ou présélectionné (`selected_program`). |
| **Progression** | `program_progress` | `info / numeric` | Avancement du cycle ou de l'extraction en cours (`0` à `100 %`). |
| **Temps restant** / **Temps restant (s)** | `remaining_time_formatted` / `remaining_time` | `info / string` & `info / numeric` | Durée restante formatée (`mm:ss` ou `XhYY`) et valeur brute en secondes (`s`). |
| **Lancer la préparation** | `start_selected` | `action / other` | Démarre la boisson ou le programme actuellement sélectionné en lui transmettant les options Barista courantes. |
| **Stop / Annuler** | `stop_program` | `action / other` | Interrompt immédiatement la préparation ou le programme en cours (`abort_program`). |
| **Pause** / **Reprendre** | `pause_program` / `resume_program` | `action / other` | Met en pause ou relance le cycle sur les appareils supportant la mise en pause. |

### 2. Machine à Café Expresso Broyeur Siemens EQ900 / Série EQ (`CoffeeMaker`)

Lorsque l'équipement est typé **`CoffeeMaker`** (ex. **Siemens EQ900 `TQ903` / `TQ905` / `TQ907`**, **EQ700**, **EQ.9**), le plugin crée l'ensemble des réglages Barista, des capteurs d'entretien et des boissons :

#### Réglages Barista (`baristaMode` & `DualBean`)

> **Astuce Scénario :** Réglez d'abord vos paramètres Barista (`bean_amount_set`, `fill_quantity_set`, `coffee_temperature_set`, `bean_container_set`, `flow_rate_set`), puis appelez la commande `Boisson : <Recette>` souhaitée : le plugin embarque automatiquement toutes ces options dans l'ordre de percolation local !

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Intensité café** / **Régler Intensité café** | `bean_amount` / `bean_amount_set` | `info / string` & `action / select` | Force du café (`#select#` : `VeryMild` = *Très doux (1 grain)*, `Mild` = *Doux (2 grains)*, `Normal` = *Normal (3 grains)*, `Strong` = *Fort (4 grains)*, `VeryStrong` = *Très fort (5 grains)*, `DoubleShot`, `DoubleShotPlus` = *DoubleShot+*, `DoubleShotPlusPlus` = *DoubleShot++*, `TripleShot`). |
| **Volume boisson** / **Régler Volume (ml)** | `fill_quantity` / `fill_quantity_set` | `info / numeric` & `action / slider` | Quantité en tasse au millilitre près (`#slider#` de `20` à `500 ml`). |
| **Volume +10 ml** / **Volume -10 ml** | `fill_quantity_up` / `fill_quantity_down` | `action / other` | Incrémente ou décrémente le volume cible par pas de `10 ml`. |
| **Température café** / **Régler Température café** | `coffee_temperature` / `coffee_temperature_set` | `info / string` & `action / select` | Température d'infusion (`#select#` : `88C` = *88 °C (Douce)*, `90C` = *90 °C (Normale)*, `92C` = *92 °C (Optimale)*, `94C` = *94 °C (Élevée)*, `95C` = *95 °C (Très élevée)*, `96C` = *96 °C (Max Barista)*, ou `Normal` / `High` / `VeryHigh` sur séries EQ antérieures). |
| **Bac à grains actif** / **Choisir Bac à grains** | `bean_container` / `bean_container_set` | `info / string` & `action / select` | Choix du moulin sur modèles *DualBean* (`#select#` : `BeanContainer1` = *Bac à grains 1 (Gauche)*, `BeanContainer2` = *Bac à grains 2 (Droite)*). |
| **Profil Arôme (FlowRate)** / **Choisir Profil Arôme** | `flow_rate` / `flow_rate_set` | `info / string` & `action / select` | Vitesse de percolation Barista (`#select#` : `Normal` = *Arôme Standard*, `Intense` = *Arôme Intense*, `IntensePlus` = *Arôme Intense+*). |
| **Proportion de lait** / **Régler Proportion de lait** | `milk_ratio` / `milk_ratio_set` | `info / numeric` & `action / slider` | Ratio de lait pour les boissons lactées compatibles (`#slider#` de `0` à `100 %`). |
| **Mode 2 Tasses** / **Basculer 2 Tasses** | `multiple_beverages` / `multiple_beverages_toggle` | `info / binary` & `action / other` | Active (`1`) ou désactive (`0`) la distribution simultanée de deux tasses. |
| **Etat Chauffe-tasses** / **Chauffe-tasses** *(+ On / Off)* | `cup_warmer` / `cup_warmer_toggle`, `cup_warmer_on`, `cup_warmer_off` | `info / binary` & `action / other` | État et pilotage du plateau chauffe-tasses supérieur (`CupWarmer`). |

#### Préparation de Boissons, Favoris XML & Programmes de Rinçage / Entretien

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Sélectionner Boisson** | `program_select` | `action / select` | Présélectionne une boisson sur l'écran tactile de la machine sans lancer immédiatement l'écoulement (`#select#` = clé BSH du programme). |
| **Boisson : Espresso / Espresso Macchiato / Double Espresso (Doppio) / Ristretto** | `prog_Espresso`, `prog_EspressoMacchiato`, `prog_EspressoDoppio`, `prog_Ristretto` | `action / other` | Lance directement l'extraction d'un expresso court, macchiato, double ou ristretto avec les réglages Barista actifs. |
| **Boisson : Caffè Crema / Americano / Verlängerter (Allongé) / Cafetière (Pot)** | `prog_Coffee`, `prog_Americano`, `prog_Verlaengerter`, `prog_KaffeeKanne` | `action / other` | Lance directement un café long, un Americano, un allongé ou un pot complet. |
| **Boisson : Cappuccino / Latte Macchiato / Café au lait / Flat White / Cortado / Wiener Melange** | `prog_Cappuccino`, `prog_LatteMacchiato`, `prog_CaffeLatte`, `prog_FlatWhite`, `prog_Cortado`, `prog_WienerMelange` | `action / other` | Prépare immédiatement la spécialité lactée choisie (*Specialty & CoffeeWorld*). |
| **Boisson : Mousse de lait / Lait chaud / Eau chaude** | `prog_MilkFroth`, `prog_WarmMilk`, `prog_HotWater` | `action / other` | Délivre de la mousse de lait, un verre de lait chaud ou de l'eau chaude pour le thé. |
| **Boisson : Rinçage rapide** / **Boisson : Nettoyage système lait** | `prog_Rinse` / `prog_MilkSystemClean` | `action / other` | Déclenche un cycle de rinçage des buses café ou de nettoyage vapeur du circuit à lait. |
| **Boisson : `<Spécialité ou Favori XML>`** | `prog_<Identifiant>` | `action / other` | Toute recette *CoffeeWorld* ou boisson personnalisée additionnelle découverte dans le profil XML/JSON de votre machine est automatiquement exposée sous forme de commande `prog_<Nom>`. |

#### Capteurs d'Alertes Réservoirs & Entretien Préventif

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Alerte Réservoir d'eau vide** | `water_tank_empty` | `info / binary` | `1` = réservoir d'eau à remplir, `0` = niveau OK. |
| **Alerte Bac à marc / égouttoir plein** | `drip_tray_full` | `info / binary` | `1` = bac à marc ou bac d'égouttage plein à vider, `0` = OK. |
| **Alerte Bac à grains vide** | `bean_container_empty` | `info / binary` | `1` = bac à grains actif vide, `0` = grains présents. |
| **Alerte Réservoir à lait** | `milk_container_empty` | `info / binary` | `1` = réservoir à lait vide ou absent, `0` = OK. |
| **Alerte Détartrage requis** / **Alerte Nettoyage requis** | `descaling_needed` / `cleaning_needed` | `info / binary` | `1` lorsqu'un cycle de détartrage ou de nettoyage (*calc'nClean*) est demandé par la machine. |
| **Message d'alerte synthèse** | `alert_message` | `info / string` | Résumé textuel en français de toutes les alertes actives (vide ou `Aucune` lorsque tout est nominal). |

### 3. Autres Appareils Électroménagers BSH Home Connect (`Dishwasher`, `Oven`, `Washer`, `Dryer`...)

Pour les gros électroménagers Siemens / Bosch / Neff / Gaggenau connectés en local, les **commandes communes de la section 1** (`power_state`, `on`, `off`, `operation_state`, `door_state`, `remote_start_allowed`, `active_program`, `program_progress`, `remaining_time_formatted`, `start_selected`, `stop_program`) sont complétées automatiquement par les programmes propres au type d'appareil (enrichis par son descripteur XML local) :

| Type d'appareil (`applianceType`) | Commande de sélection (`action / select`) | Commandes de lancement direct (`action / other`) |
| :--- | :--- | :--- |
| **Lave-vaisselle (`Dishwasher`)** | **Sélectionner Programme** (`program_select`) | `prog_Eco50` (*Programme : Eco 50°C*), `prog_Auto2` (*Auto 45-65°C*), `prog_Intensiv70` (*Intensif 70°C*), `prog_Kurz60` (*Express 60°C*), `prog_Glas40` (*Verres 40°C*), `prog_Silent50` (*Silence 50°C*), `prog_MachineCare` (*Entretien Machine*), `prog_PreRinse` (*Prélavage*). |
| **Four (`Oven`)** | **Sélectionner Programme** (`program_select`) | `prog_HotAir` (*Programme : Chaleur tournante 4D*), `prog_TopBottomHeating` (*Convection naturelle*), `prog_HotAirEco` (*Chaleur tournante Eco*), `prog_PizzaSetting` (*Position Pizza*), `prog_HotAirGrilling` (*Gril air pulsé*), `prog_PreHeating` (*Préchauffage rapide*). |
| **Lave-linge (`Washer` / `WasherDryer`)** | **Sélectionner Programme** (`program_select`) | `prog_Cotton` (*Programme : Coton*), `prog_CottonEco` (*Eco 40-60*), `prog_EasyCare` (*Synthétiques*), `prog_Mix` (*Mix rapide*), `prog_DelicatesSilk` (*Délicat / Soie*), `prog_Wool` (*Laine*). |
| **Sèche-linge (`Dryer`)** | **Sélectionner Programme** (`program_select`) | `prog_Cotton` (*Programme : Coton*), `prog_Synthetic` (*Synthétiques*), `prog_Mix` (*Mix*), `prog_TimeCold` (*Minuterie air froid*), `prog_TimeWarm` (*Minuterie air chaud*). |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Réveil Sensoriel & Préparation du Café Matinal
- **Déclencheur** : Sonnerie du réveil matinal.
- **Action & Synergie** : Démarrage du préchauffage et percolation de la recette favorite sur sonnerie du réveil matinal, avec diffusion du trafic.
- **Plugins complémentaires associés** :
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) & [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) : réveil sonore et annonce vocale.
  - [Alt Transports & Mobilités Urbaines](https://alt-erre.github.io/jeedom-docs/altTransit/) : météo et temps de parcours au réveil.
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : ouverture des volets de cuisine.

### 2. Pause Café en Télétravail & Ambiance Détente
- **Déclencheur** : Déclenchement d'un expresso via télécommande ou smartphone.
- **Action & Synergie** : Lancement d'un expresso intense en 1 clic à la télécommande TV, accompagné d'une ambiance musicale lounge.
- **Plugins complémentaires associés** :
  - [Alt Audio (Cambridge)](https://alt-erre.github.io/jeedom-docs/altCambridgeAudio/) : fond musical relaxant.
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : commande 1 clic sur TV.

### 3. Alerte Visuelle d'Entretien (Eau & Grains de Café)
- **Déclencheur** : Bac à marc plein ou réservoir d'eau vide.
- **Action & Synergie** : Impulsion ambrée dans la cuisine et pastille sur le tableau de bord lorsque le réservoir d'eau est vide.
- **Plugins complémentaires associés** :
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : rappel visuel discret.
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : statut de maintenance affiché sur TV.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 4.3 et 4.8) :

- **Pilotage 100 % local chiffré** : En fonctionnement normal, toutes les communications entre Jeedom et vos appareils Siemens / BSH s'effectuent directement sur votre réseau local via une session WebSocket chiffrée de bout en bout (**AES-CBC + HMAC-SHA256** sur le port `80` ou **TLS-PSK** sur le port `443`), sans aucune dépendance au cloud Home Connect.
- **Avis de confidentialité (Assistant SingleKey ID & Clés locales)** :
  - **Utilisation éphémère de SingleKey ID** : Si vous utilisez l'assistant intégré OAuth2 PKCE (Méthode 1), l'authentification s'effectue directement dans votre navigateur sur la page officielle SingleKey ID. Vos identifiants (adresse e-mail et mot de passe) ne sont jamais saisis dans Jeedom. Le code d'autorisation n'est utilisé qu'une seule fois en mémoire pour télécharger les clés locales (`PSK` / `IV`) et les descripteurs XML de vos appareils ; **aucun jeton d'accès Cloud (`access_token` / `refresh_token`) n'est conservé** par le plugin après cette opération.
  - **Stockage sécurisé des clés locales (`PSK` / `IV`)** : Les clés cryptographiques locales et les fichiers de profils ne servent qu'au chiffrement local avec vos appareils. Ils sont stockés exclusivement sur votre box Jeedom avec des permissions restreintes (`chmod 0600`), protégés contre tout accès HTTP direct par un fichier `.htaccess` (`Require all denied`), et transmis au démon via un fichier temporaire sécurisé (`chmod 0600`, supprimé à l'arrêt du démon).
  - Toutes ces données sont supprimées lors de la suppression de l'équipement ou de la désinstallation du plugin.
- **Mesures de sécurité réseau** :
  - Le démon écoute uniquement en local sur `127.0.0.1` (port `55092` par défaut) et vérifie systématiquement la clé API interne Jeedom (`jeedom::apiAccess`).
  - Attribuez un bail DHCP statique (IP fixe) à vos appareils Siemens sur votre routeur local et n'exposez jamais leurs ports `80`/`443` sur Internet.
  - **Isolation WAN / VLAN IoT** : une fois vos clés locales récupérées et sauvegardées en `.json`, vous pouvez couper l'accès Internet sortant de votre machine à café Siemens EQ900 dans le pare-feu de votre routeur tout en maintenant la communication locale avec Jeedom.

---

## Auteur & Licence

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Copyright** : © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS, Siemens AG ni BSH Hausgeräte GmbH).
- **Licence** : Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.

