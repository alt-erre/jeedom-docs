# Plugin Jeedom - Alt Éclairages, Rubans RGBIC & Ambiances (Govee) (`altGovee`)

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés  
**Catégorie :** Objets connectés (`devicecommunication`)  
**Protocole :** API Locale **Govee LAN UDP** (`Multicast 239.255.255.250` ports `4001 / 4002 / 4003` + Trames binaires locales `ptReal`) + **OpenAPI v2 Govee** optionnelle (`openapi.api.govee.com`)  
**Version :** `0.1.0-beta.13`  
**Compatibilité :** Jeedom ≥ 4.2 (Luna, Atlas, Smart, Raspberry Pi, Docker, VM Debian 11 / 12, Python ≥ 3.9)

---

## Présentation

Le plugin **Alt Éclairages, Rubans RGBIC & Ambiances (Govee) (`altGovee`)** permet de découvrir, piloter et superviser **100 % en local** (via l'API LAN UDP officielle Govee et les trames binaires `ptReal`, avec enrichissement OpenAPI v2 optionnel) l'ensemble des éclairages connectés et décorations matricielles **Govee** :

- **Rideaux Matriciels LED & Groupes Assemblés (1x, 2x ou 3x) :** **Govee Curtain Lights Pro (`H70B3`, `H70B4`, `H70B5` - `30×32 = 960 LEDs` par panneau)** et **Govee Curtain Lights (`H70B1`, `H70B2` - `20×26 = 520 LEDs` par panneau)**, avec prise en charge native de l'**association de 2 ou 3 rideaux entre eux** pour former une fresque panoramique géante unifiée jusqu'à **`90×32 = 2880 LEDs`** !
- **Rubans LED RGBIC & Néons Flexibles :** **Govee RGBIC Pro Strip Lights (`H619A`, `H619C`, `H618A`)**, **Govee LED Strip Light M1 Matter (`H61E1`)**, **Govee Neon Rope Light 1 & 2 (`H61A0`, `H61D5`)**
- **Panneaux & Barres Murales :** **Govee Glide Hexa Light Panels (`H6061`)**, **Govee Glide Wall Light (`H6062`)**, **Govee Glide Y Lights (`H6065`)**
- **Rétroéclairages TV & HDMI Sync Box :** **Govee Envisual TV Backlight T2 / T3 (`H605B`, `H6099`, `H6199`)**, **Govee AI Gaming Sync Box (`H6602`)**
- **Lampadaires & Lampes d'Ambiance :** **Govee Lyra / Floor Lamp Pro (`H6072`, `H6076`, `H6079`)**, **Govee Aura / Flow Plus (`H6052`, `H6056`)**
- **Éclairages Extérieurs :** **Govee Permanent Outdoor Lights (`H705A`, `H706A`)**, **Outdoor String Lights (`H7020`)**

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Prise en charge native des 3 Govee Curtain Lights Pro associés entre eux (`Fresque Panoramique 3x - 90×32 / 2880 LEDs`)** : assistant d'assemblage en 1 clic, découpage panoramique des dégradés et animations de gauche à droite sur les 3 panneaux de `30×32` associés (`Rideau #1 Gauche`, `Rideau #2 Centre`, `Rideau #3 Droite`), routage automatique vers le rideau Maître et aperçu matriciel 2D temps réel.
- **Pilotage 100 % Local LAN UDP (< 15 ms) + Protocole `ptReal` Multi-Segments** : fonctionnement immédiat en PHP direct sans démon (ports UDP `4001/4002/4003`) ou avec le démon Python Temps Réel (port socket local dédié **`55110`**) pour diffuser des ondes lumineuses continues sans solliciter le Cloud.
- **Studio RGBIC Multi-Segments & 24 Ambiances / Fresques Panoramiques Calibrées** : définissez vos dégradés de 2 à 5 couleurs interpolées sur les 15 segments RGBIC ou lancez en 1 clic l'une des 24 ambiances locales (*Cyberpunk Neon 3x*, *Aurore Boréale*, *Coucher de Soleil*, *Feu de Cheminée Géant*, *Pluie Matricielle*, *Féerie de Noël 3x*, *Mode Cinéma 2200K 15%*).
- **Synchronisation 1-Clic des Scènes Govee (`lightScene`), Scènes DIY (`diyScene`) & Modes Musicaux (`musicMode`)** via trames locales `ptReal` et OpenAPI v2 optionnelle.
- **Studio GIF 90×32, Pixel-Art & Texte Défilant (`90×32` / `60×32` / `30×32`)** : importez vos fichiers `.gif` animés, `.png` ou `.jpg`, dessinez pixel par pixel sur les 2 880 gouttes LED, générez des bandeaux de texte défilant ou chargez l'un des 6 modèles animés intégrés (*Pac-Man & Fantômes*, *Sapins & Flocons*, *Feux d'Artifice 3x*, *Cœurs Pulsants*, *Synthwave*, *Pluie Matrix*), puis **exportez-les en `.gif` calibré `90×32 px` (pour les charger dans Govee Home DIY)** ou **sauvegardez-les dans Jeedom pour une diffusion locale sur les 15 zones RGBIC**.
- **Plafond Dynamique de Luminosité par Mode (`brightness_max` / `brightness_max_set`)** & **Association d'un Interrupteur Physique Amont (`upstreamStateCmd` avec badge `AMONT OFF`)**.
- **Dashboard Global de Supervision dans le menu Accueil** (*Dark Glass* & *Light Glass v1.5 WCAG AAA*) et compatibilité native **Kiosk TV 10-Foot (`altTvDashboard`)**.

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** Développements et validations réalisés sur box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire flash eMMC avec persistance en RAM `/tmp/jeedom/altGovee` préservant l'usure eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12).
- **Prérequis réseau :**
  - Éclairages Govee connectés au même réseau local Wi-Fi (2,4 GHz) que Jeedom, avec l'option **« Contrôle LAN »** activée dans l'application mobile **Govee Home** (*Paramètres de l'appareil -> Contrôle LAN*).
  - Ports UDP locaux utilisés par le protocole Govee LAN : Multicast `239.255.255.250` port `4001` (découverte), port `4002` (écoute des réponses `scan` et `devStatus`) et port `4003` (envoi des commandes locales).
- **Matériel physiquement testé et validé par l'auteur :**
  - **Ensemble de 3 rideaux matriciels Govee Curtain Lights Pro (`H70B3` / `H70B5`, `30×32 = 960 LEDs` par panneau) associés entre eux pour former un grand rideau panoramique unifié (`90×32 = 2880 LEDs`)**.
- **Autres équipements compatibles (API locale Govee LAN UDP & OpenAPI v2) :**
  - Ensemble des gammes Govee supportant le contrôle LAN et/ou l'OpenAPI v2 : `Curtain Lights` (`H70B1`, `H70B2`, `H70B3`, `H70B4`, `H70B5`), `RGBIC Pro Strip` (`H619A`, `H619C`, `H618A`, `H61E1`), `Neon Rope` (`H61A0`, `H61D5`), `Glide / Hexa / Y Lights` (`H6061`, `H6062`, `H6065`), `Envisual TV Backlight & Sync Box` (`H605B`, `H6099`, `H6199`, `H6602`), `Lyra / Floor Lamp Pro` (`H6072`, `H6076`, `H6079`) et `Permanent Outdoor Lights` (`H705A`, `H706A`).

---

## Configuration de la Clé API Govee (OpenAPI v2) & Répartition LAN Local vs Cloud

### 1. Comment récupérer votre clé API Govee (gratuit, en 1 minute)

La clé API officielle Govee s'obtient directement depuis l'application mobile **Govee Home** :

1. Ouvrez l'application **Govee Home** sur votre smartphone.
2. Appuyez sur l'onglet **Mon Profil** (l'icône de personnage tout en bas à droite).
3. Appuyez sur l'**icône d'engrenage** (Paramètres) en haut à droite.
4. Appuyez sur **`Demander une clé API`** (*Apply for API Key*).
5. Remplissez les deux champs demandés :
   - **Nom** (*Name*) : votre prénom ou pseudo.
   - **Raison** (*Reason*) : saisissez simplement `Home automation` ou `Jeedom`.
6. Cochez la case d'acceptation et appuyez sur **Soumettre** (*Submit*).
7. Vous recevez **instantanément par e-mail** (sur l'adresse associée à votre compte Govee) votre clé API sous la forme d'un identifiant de 36 caractères (`xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx`).
8. Dans Jeedom, ouvrez **`Plugins` -> `Gestion des plugins` -> `Alt Éclairages, Rubans RGBIC & Ambiances (Govee)` -> `Configuration`**, collez cette clé dans **`Clé API Govee OpenAPI v2`** et cliquez sur **Sauvegarder**.
9. Rendez-vous ensuite sur la fiche de votre équipement et cliquez sur le bouton bleu **`Synchroniser Profil & Scènes Govee`** pour importer automatiquement vos scènes DIY, le catalogue de scènes matérielles et les modes musicaux de votre modèle.

### 2. Avec cette clé API, restons-nous en local ?

**Oui pour l'intégralité du pilotage quotidien et du retour d'état.** Dans le mode par défaut **`Auto (LAN UDP prioritaire + Fallback OpenAPI v2)`**, le plugin exécute **100 % en local sur votre réseau LAN (UDP ports `4001` / `4002` / `4003`)** tout ce que le firmware Govee autorise en local, et n'appelle l'OpenAPI v2 HTTPS (`openapi.api.govee.com`) que pour les fonctions avancées que Govee n'a pas ouvertes sur le protocole UDP local :

| Fonctionnalité | Canal utilisé avec la clé API | Fonctionne sans Internet ? |
| :--- | :--- | :---: |
| **Allumer / Éteindre / Basculer (`On` / `Off` / `Toggle`)** | **100 % Local** (UDP port `4003` -> `turn`) | Oui |
| **Luminosité (`0-100 %`) & Plafond dynamique `Max %`** | **100 % Local** (UDP port `4003` -> `brightness`) | Oui |
| **Couleur unie RVB & Blancs calibrés (`2200K` à `6500K`)** | **100 % Local** (UDP port `4003` -> `colorwc`) | Oui |
| **Retour d'état temps réel & Découverte réseau (`scan`)** | **100 % Local** (UDP ports `4001` / `4002` -> `devStatus`) | Oui |
| **Animations locales du démon Jeedom (`altGoveed`)** | **100 % Local** (UDP port `4003`) | Oui |
| **Import & lancement de vos Scènes DIY Govee Home** | **OpenAPI v2 HTTPS** (`diyScene`) | Nécessite la clé API |
| **Catalogue des Scènes matérielles Govee & Mode Musical** | **OpenAPI v2 HTTPS** (`lightScene` / `musicMode`) | Nécessite la clé API |
| **Coloriage par segments adressables (`segmentedColorRgb`)** | **OpenAPI v2 HTTPS** (avec fallback local `colorwc` si hors-ligne) | Hybride (OpenAPI + Fallback local) |

> [!NOTE]
> **Pourquoi cette répartition sur le Govee Curtain Lights Pro (`H70B3` / `H70B4` / `H70B5`) ?**
> Le protocole officiel **Govee LAN API** embarqué dans le firmware des rideaux Govee n'implémente que 4 commandes sur le port UDP local `4003` : `turn`, `brightness`, `colorwc` et `devStatus`.
> Govee n'a exposé aucune commande UDP locale permettant de lister ou d'appeler par le réseau local l'identifiant d'une **Scène DIY** ou d'une **Scène matérielle officielle** : vos animations DIY sont rattachées à votre compte Govee Home et le contrôleur du rideau attend un ordre signé de l'OpenAPI v2 (`openapi.api.govee.com`) pour charger l'animation DIY ou la scène dans sa mémoire.
> En conservant le mode **`Auto (LAN UDP prioritaire + Fallback OpenAPI v2)`**, vos commandes courantes (`On/Off`, `Luminosité`, `Couleurs`, `Blancs`, `État`) restent **100 % en local sans latence**, tout en débloquant le lancement de vos **Scènes DIY**, **Scènes matérielles Govee** et **Segments RGBIC** depuis le widget et vos scénarios Jeedom.

---

## Fonctionnalités Détaillées

### 1. Découverte Automatique 1-Clic & Assemblage de 3 Rideaux Curtain Lights Pro (`90×32 - 2880 LEDs`)
- **Bouton `Scanner le réseau Govee`** :
  - Émet la requête Multicast UDP `scan` sur `239.255.255.250:4001` et écoute les réponses sur le port UDP `4002`.
  - Si une clé OpenAPI v2 optionnelle est renseignée dans la configuration du plugin, récupère également les noms personnalisés de vos équipements et leurs capacités.
- **Bouton `Assembler Rideaux Pro (3x)` (Spécial Govee Curtain Lights Pro associés)** :
  - Relie automatiquement vos **2 ou 3 rideaux Govee Curtain Lights Pro** sur le **Rideau Maître** (`spliced_count = 3`, topologie `90×32 = 2880 LEDs`).
  - Configure la diffusion en mode **Fresque Panoramique Étendue 3x (`panorama_span`)** : chaque dégradé RGBIC ou animation procédurale UDP est découpé horizontalement sur les 3 rideaux (`Rideau #1 Gauche`, `Rideau #2 Centre`, `Rideau #3 Droite`) pour un rendu continu sur toute la baie vitrée ou le mur !
  - Propose de masquer automatiquement (`Visible = 0`) les rideaux esclaves #2 et #3 sur le Dashboard Jeedom et redirige tout ordre envoyé à un rideau secondaire vers le Maître (`autoRouteGroupMaster`).

### 2. Studio RGBIC Multi-Segments, 24 Ambiances Locales, Scènes Govee, DIY & Mode Musical
- **Studio RGBIC Panoramique intégré au Widget et à la page Équipement** :
  - Choisissez de **3 à 5 couleurs** et cliquez sur **`Fresque`** : le plugin calcule l'interpolation colorimétrique sur les 15 segments RGBIC (ou sur les 9 bandes panoramiques des 3 rideaux associés) et l'applique **100 % en local** via les trames binaires `ptReal` (port UDP `4003`).
- **24 Ambiances & Animations Procédurales Locales (`preset_select`)** :
  - **Blancs Calibrés (`2000 K` à `9000 K`)** : *Bougie Dorée (2200K)*, *Blanc Chaud Cosy (2700K)*, *Blanc Neutre Naturel (4000K)*, *Blanc Froid Lumière du Jour (6500K)*, *Mode Cinéma Tamisé (2200K - 15%)*.
  - **Fresques Panoramiques 3x** : *Cyberpunk Neon*, *Aurore Boréale*, *Coucher de Soleil*, *Feu & Glace*, *Noël Or / Rouge / Vert*, *Océan Bioluminescent*.
  - **Animations Continues Temps Réel UDP (`altGoveed.py`)** : *Aurore Boréale 3x*, *Feu de Cheminée Géant*, *Onde Cyberpunk 3x*, *Vague Arc-en-Ciel 60 Colonnes*, *Féerie de Noël 3x*, *Pluie Matricielle (Curtain Pro)*, *Scintillement Étoilé Or & Blanc*.
- **Synchronisation 1-Clic des Scènes Matérielles (`lightScene`), Scènes DIY (`diyScene`) & Modes Musicaux (`musicMode`)** :
  - Bouton **`Synchroniser Profil & Scènes Govee`** peuplant automatiquement la liste déroulante des scènes propres au modèle `SKU`, avec navigation `Scène précédente` / `Scène suivante` et réglage de la sensibilité du microphone musical (`0–100 %`).

### 3. Studio GIF 90×32 & Animations Jeedom : Limite Matérielle du Firmware Govee & 2 Modes de Diffusion

> [!IMPORTANT]
> **Pourquoi aucun système domotique ne peut écrire un fichier `.gif` 2D directement dans la mémoire flash du contrôleur Govee sans l'application Govee Home :**
> Contrairement à un contrôleur Twinkly (qui embarque un serveur HTTP local `/xled/v1/led/movie/full` et un port de streaming vidéo UDP `7777` acceptant les pixels bruts en Wi-Fi), le firmware des **Govee Curtain Lights Pro (`H70B3` / `H70B4` / `H70B5`)** ne possède **aucun serveur d'upload d'image sur le réseau local**.
> Lorsqu'un fichier `.gif` est chargé dans l'application mobile **Govee Home**, l'application l'envoie au compilateur Cloud privé de Govee (`app2.govee.com`), qui le transforme en un binaire propriétaire hébergé sur les serveurs AWS S3 de Govee, puis envoie au rideau une instruction interne `ptUrl` pour qu'il télécharge ce binaire dans sa mémoire DIY interne (`diyScene`).
> Sur le réseau local Wi-Fi (port UDP `4003`), le contrôleur Govee accepte uniquement :
> 1. L'animation de **15 zones de segments RGBIC** (`ptReal` `0x33 0x05 0x15 0x01`) ;
> 2. L'activation par son identifiant d'une **Scène Govee** ou d'une **Scène DIY** préalablement enregistrée dans le contrôleur.

L'onglet **`Studio GIF 90x32 & Animations Jeedom`** de la fiche équipement vous propose donc **deux modes complémentaires** :

| Mode de diffusion | Rendu visuel sur le rideau | Nécessite l'app Govee Home ? | Procédure d'utilisation |
| :--- | :--- | :---: | :--- |
| **Mode 1 : Dessin 2D Pixel par Pixel (`90×32 = 2880 LEDs`) via Govee Home DIY** | **Dessin 2D complet au pixel près** (personnage qui marche, texte défilant lisible lettre par lettre, logo pixel-art sur les 2880 gouttes LED) | **Oui, 1 seule fois** (lors de l'import initial du `.gif` dans Govee Home DIY) | 1. Créez, dessinez, générez un texte défilant ou importez un GIF dans le Studio 90×32.<br>2. Cliquez sur **`Exporter le .GIF 90x32 (pour Govee Home DIY)`** pour télécharger le fichier `.gif` calibré au pixel près.<br>3. Importez ce `.gif` dans l'application **Govee Home** (*DIY -> Créer -> Mode GIF*).<br>4. Dans Jeedom, cliquez sur **`Synchroniser Profil & Scènes Govee`** (avec votre clé OpenAPI v2 Govee) : votre création 2D apparaît dans la commande **`Lancer une Scène DIY`** et dans le menu **`🎨 Scènes DIY & Studio...`** du widget. |
| **Mode 2 : Streaming 100 % Local LAN UDP (`15 Zones RGBIC`) via le démon `altGoveed`** | **Ondes et bandes chromatiques dynamiques (15 zones RGBIC)** animées aux couleurs vives dominantes extraites de chaque frame du GIF (*sans dessin 2D pixel par pixel*) | **Non (100 % Local sans Cloud)** | 1. Importez un GIF ou choisissez l'un des 6 modèles dans le Studio 90×32 (en laissant `ID Slot DIY Matériel = 0`).<br>2. Cliquez sur **`Sauvegarder dans Jeedom & Diffuser (15 zones LAN)`**.<br>3. L'animation est enregistrée sur votre box Jeedom et ajoutée aux commandes **`Ambiance / Fresque Panoramique`** et **`Lancer une Scène DIY`** (`custom_<id>`). |

#### Où importer votre fichier `.gif` dans l'application mobile Govee Home ?
1. Ouvrez l'application **Govee Home** et appuyez sur votre équipement **Rideau lumineux** (le groupe assemblé de vos rideaux).
2. Assurez-vous que le rideau est **allumé** (les menus d'édition sont masqués lorsqu'il est éteint).
3. Dans la grille des modes au centre de l'écran (*Couleur*, *Scène*, *DIY*, *Musique*), appuyez sur **`DIY`**.
4. Appuyez sur le bouton **`+`** (ou **`Créer`**) en bas à droite pour créer un nouvel effet DIY (choisissez le mode **`Par défaut / Multicouche`** si l'application vous propose *Doigt / Multicouche*).
5. Dans l'éditeur de calques qui s'ouvre, appuyez sur l'onglet **`GIF`** (à côté de *Graffiti / Texte / Galerie*), puis sur **`Importer un GIF` / `Album photo`** et sélectionnez votre fichier `.gif` (enregistré dans la photothèque de votre téléphone).
6. Choisissez le mode d'affichage (plein écran sur les 3 panneaux ou défilement), donnez un nom à votre création et appuyez sur **`Enregistrer`**.
7. De retour dans Jeedom, cliquez sur **`Synchroniser Profil & Scènes Govee`** sur la fiche de l'équipement : votre animation DIY est immédiatement sélectionnable dans la liste **`🎨 Scènes DIY & Studio...`** du widget et dans vos scénarios !

### 4. Plafond Dynamique de Luminosité par Mode (`brightness_max` / `brightness_max_set`)
- Commandes **`Luminosité maximum`** (`brightness_max`, `0–100 %`) et **`Luminosité maximum niveau`** (`brightness_max_set`) avec protection à 3 niveaux :
  1. **Abaissement immédiat** de la luminosité des rideaux/rubans si elle dépasse le nouveau plafond lors d'un passage en mode *Nuit* ou *Cinéma*.
  2. **Bridage automatique** de toutes les commandes Jeedom (`brightness_set`, `brightness_up`, ambiances).
  3. **Écrêtage automatique en temps réel** (avec anti-rebond de 2 secondes en RAM) si la luminosité est relevée depuis l'application mobile Govee Home, et sélecteur rapide `Max 10%` à `Max 70%` / `Max 100%` directement en bout de barre sur le widget.

### 5. Gestion de l'Interrupteur Physique Amont (`upstreamStateCmd`) & Flash de Notification (`alert_flash`)
- **Association d'un interrupteur ou prise connectée amont** :
  - Dès que l'alimentation amont est coupée (`0`), l'équipement bascule immédiatement à `État = 0` et `Luminosité = 0 %` avec un badge **`AMONT OFF`** sur le widget et sur le Dashboard global.
  - À l'allumage (`auto_on`), allume automatiquement l'interrupteur amont, attend l'amorçage Wi-Fi du contrôleur Govee (délai configurable, `1500 ms` par défaut) puis applique la commande lumineuse.
- **Flash de Notification Visuelle (`alert_flash`)** :
  - Fait clignoter les rideaux ou rubans Govee dans la teinte sémantique choisie (*Rouge Alarme*, *Bleu Sonnette*, *Vert Succès*, *Ambre Attention*, *Blanc Pur*, *Violet*) avant de restaurer automatiquement l'état et la couleur précédents.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Toutes les commandes créées par le plugin sont utilisables directement dans le moteur de scénarios Jeedom sous la forme `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** (`binary`, `numeric`, `string`) : utilisables comme **déclencheurs** d'un scénario ou dans les expressions conditionnelles **`SI` / `TANT QUE`** (ex. `#[Salon][Rideau Govee][État]# == 1`).
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** avec passage de paramètre selon leur sous-type :
  - `action / other` : exécution directe sans paramètre.
  - `action / slider` : valeur numérique transmise via le curseur `#slider#` (ou une expression/variable Jeedom).
  - `action / select` : clé de l'option sélectionnée dans la liste déroulante (`#select#`).
  - `action / color` : code couleur hexadécimal `#RRGGBB` (`#color#`).
  - `action / message` : deux champs `#title#` et `#message#`.

Tous les éclairages Govee exposent un socle unifié de **45 commandes standardisées** (`22 info` + `23 action`), dont le comportement s'adapte automatiquement au **profil matériel (`device_family` / `SKU`)** de l'équipement.

### 1. Commandes Communes à Tous les Éclairages Govee (LAN UDP Local & OpenAPI v2)

#### Alimentation, Luminosité, Plafond Dynamique par Mode, Couleur & Température de Blanc

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **État** | `state` | `info / binary` | `1` = éclairage allumé, `0` = éteint (passe automatiquement à `0` si l'alimentation amont est coupée). |
| **Allumer** | `on` | `action / other` | Allume l'éclairage en local UDP `turn` (et pilote au préalable l'interrupteur amont `auto_on` si configuré). |
| **Éteindre** | `off` | `action / other` | Éteint l'éclairage et interrompt toute animation temps réel UDP du démon `altGoveed`. |
| **Inverser** | `toggle` | `action / other` | Bascule entre `Allumer` (`1`) et `Éteindre` (`0`). |
| **Luminosité** | `brightness` | `info / numeric` | Niveau de luminosité courant en `%` (`0` à `100`). |
| **Luminosité niveau** | `brightness_set` | `action / slider` | Règle la luminosité en local UDP (`#slider#` de `0` à `100 %`, automatiquement plafonné par `brightness_max`). |
| **Luminosité +** | `brightness_up` | `action / other` | Augmente la luminosité par palier de `+10 %` sans dépasser `brightness_max`. |
| **Luminosité -** | `brightness_down` | `action / other` | Diminue la luminosité par palier de `-10 %` (jusqu'à `0 %`). |
| **Luminosité maximum** | `brightness_max` | `info / numeric` | Plafond dynamique de luminosité actif en `%` (`0` à `100`, initialisé à `100`). |
| **Luminosité maximum niveau** | `brightness_max_set` | `action / slider` | Règle le plafond dynamique par mode (`#slider#` de `1` à `100 %`, ex. `20` en mode *Nuit* ou *Cinéma*, `100` en mode *Jour*). Abaisse immédiatement l'éclairage s'il dépasse ce seuil et écrête toute hausse manuelle externe. |
| **Couleur** | `color` | `info / string` | Couleur RVB active au format hexadécimal `#RRGGBB`. |
| **Couleur choix** | `color_set` | `action / color` | Applique une couleur unie RVB 100 % en local UDP `colorwc` (`#color#` au format `#RRGGBB`). |
| **Température de blanc** | `color_temp` | `info / numeric` | Température de couleur blanche active en Kelvin (`2000` à `9000 K`). |
| **Température de blanc niveau** | `color_temp_set` | `action / slider` | Règle la nuance de blanc en local UDP `colorwc` (`#slider#` de `2000` à `9000 K`, ex. `2200` bougie, `2700` chaud, `4000` neutre, `6500` lumière du jour). |

#### Ambiances Locales, Scènes Govee, Scènes DIY, Mode Musical, Flash & Diagnostic

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Mode actif** | `mode` | `info / string` | Code technique du mode en cours (`color`, `kelvin`, `preset`, `gradient`, `rt`, `custom_anim`, `scene`, `diy`, `music`, `dreamview`, `off`). |
| **Libellé du mode** | `mode_label` | `info / string` | Nom lisible du mode, de la scène ou de l'ambiance en cours d'affichage. |
| **Ambiance active** | `preset_state` | `info / string` | Clé technique de la dernière ambiance locale lancée (ex. `warm_2700k`, `cinema_bias`, `pano_cyberpunk`, `rt_aurora`, `custom_<id>`). |
| **Ambiance / Fresque Panoramique** | `preset_select` | `action / select` | Lance en local l'une des **24 ambiances calibrées** (`warm_2200k`, `warm_2700k`, `neutral_4000k`, `cold_6500k`, `cinema_bias`, `gold_imperial`, `xmas_red`, `emerald_forest`, `arctic_blue`, `cyan_lagoon`, `purple_amethyst`, fresques `pano_cyberpunk`, `pano_aurora`, `pano_sunset`, `pano_fire_ice`, `pano_xmas_trio`, `pano_ocean`, animations continues UDP `rt_aurora`, `rt_fireplace`, `rt_cyberpunk`, `rt_rainbow`, `rt_xmas`, `rt_matrix_rain`, `rt_starlight`) ou une animation 15 zones Studio Jeedom (`custom_<id>`) via `#select#`. |
| **Scène Govee active** | `scene_state` | `info / string` | Identifiant de la scène matérielle Govee active (`lightScene`). |
| **Lancer une Scène Govee** | `scene_select` | `action / select` | Active une scène officielle Govee du modèle `SKU` (`#select#` = identifiant de scène synchronisé via `Synchroniser Profil & Scènes Govee`). |
| **Scène précédente** | `scene_prev` | `action / other` | Passe à la scène matérielle Govee précédente dans le catalogue de l'équipement. |
| **Scène suivante** | `scene_next` | `action / other` | Passe à la scène matérielle Govee suivante dans le catalogue de l'équipement. |
| **Scène DIY active** | `diy_state` | `info / string` | Identifiant de la scène DIY Govee Home ou de l'animation Studio Jeedom en cours. |
| **Lancer une Scène DIY** | `diy_select` | `action / select` | Active une création DIY synchronisée depuis votre compte Govee Home (`diyScene` OpenAPI v2) ou une animation locale Studio Jeedom (`custom_<id>`) via `#select#`. |
| **Mode musical actif** | `music_state` | `info / string` | Identifiant du mode musical actif (`1` à `7`). |
| **Mode Musical (Micro)** | `music_select` | `action / select` | Active la synchronisation lumineuse sur le micro intégré (`#select#` : `1` *Énergie*, `2` *Rythme*, `3` *Spectre*, `4` *Roulement*, `5` *Scintillement*, `6` *Vague Dynamique*, `7` *Fête*). |
| **Sensibilité micro musical** | `music_sensitivity` | `info / numeric` | Sensibilité courante du microphone musical en `%` (`0` à `100`, défaut `75`). |
| **Sensibilité micro niveau** | `music_sensitivity_set` | `action / slider` | Règle la sensibilité du micro musical (`#slider#` de `0` à `100 %`) et met à jour immédiatement le mode musical s'il est actif. |
| **Flash de Notification Visuelle** | `alert_flash` | `action / select` | Fait clignoter l'éclairage pour signaler un événement puis restaure l'état précédent (`#select#` : `red` *Rouge Alarme*, `blue` *Bleu Sonnette*, `green` *Vert Succès*, `amber` *Ambre Attention*, `white` *Blanc Pur*, `purple` *Violet Notification*). |
| **En ligne** | `online` | `info / binary` | `1` = contrôleur Govee joignable, `0` = injoignable. |
| **Alimentation amont coupée** | `upstream_off` | `info / binary` | `1` lorsque l'interrupteur mural ou la prise connectée amont associée (`upstreamStateCmd`) est à `0`. |
| **Modèle SKU** | `sku_info` | `info / string` | Référence matérielle Govee (ex. `H70B3`, `H619A`, `H605B`, `H6079`). |
| **Adresse IP** | `ip_info` | `info / string` | Adresse IPv4 locale du contrôleur sur le réseau LAN. |
| **Firmware** | `fw_version` | `info / string` | Version du firmware matériel du contrôleur. |
| **Canal de communication** | `comm_source` | `info / string` | Dernier canal de pilotage utilisé (`lan_udp`, `daemon_rt`, `openapi_v2`). |
| **Rafraîchir** | `refresh` | `action / other` | Interroge immédiatement l'état réel de l'appareil (`devStatus` UDP local port `4003` ou `/device/state` OpenAPI v2). |

---

### 2. Commandes Spécifiques selon le Type / Profil Matériel Govee

#### Profil A - Rideaux Matriciels `Curtain Lights` & `Curtain Lights Pro` (`H70B1` à `H70B5` - `device_family = curtain_pro`)

Sur les rideaux matriciels simples (`30×32 = 960 LEDs` ou `20×26 = 520 LEDs`) et les **groupes assemblés de 2 ou 3 rideaux (`60×32` ou `90×32 = 2880 LEDs`)**, tout ordre de scénario envoyé à un rideau secondaire (#2 ou #3) est automatiquement routé vers le **Rideau Maître** :
- **Animations 2D Pixel-Art, Texte défilant & `.GIF` (`90×32` / `30×32`)** : après création/export depuis le *Studio GIF 90×32*, import dans Govee Home DIY et clic sur *Synchroniser Profil & Scènes Govee*, pilotez vos animations matricielles, textes défilants et motifs `.gif` en scénario via **`Lancer une Scène DIY`** (`diy_select`), ou diffusez une animation 15 zones 100 % locale sans Cloud via **`Ambiance / Fresque Panoramique`** (`preset_select` → `custom_<id>` ou `rt_matrix_rain`).
- **Fresques panoramiques multi-rideaux** : les commandes ci-dessous étendent automatiquement les palettes de gauche à droite sur les 1 à 3 panneaux assemblés (`panorama_span`).

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario sur Rideaux Matriciels (`H70B*`) |
| :--- | :--- | :--- | :--- |
| **Nombre de rideaux associés** | `spliced_count_info` | `info / numeric` | Nombre de panneaux rideaux assemblés dans la fresque (`1`, `2` ou `3`). |
| **Topologie Matrice / Rideaux** | `spliced_matrix_size` | `info / string` | Résolution matricielle totale active (ex. `90x32 (2880 LEDs - 3x Curtain Pro)` ou `30x32 (960 LEDs - 1x Curtain Pro)`). |
| **Palette segments RGBIC** | `segment_colors` | `info / string` | Liste des couleurs HEX appliquées sur les colonnes/zones de la fresque. |
| **Appliquer Palette RGBIC / Panorama 3x** | `segment_gradient_apply` | `action / message` | Étend un dégradé panoramique en local `ptReal` sur les 1 à 3 rideaux : `#title#` = mode (`interpolate`, `mirror` ou `blocks`), `#message#` = couleurs HEX séparées par virgule (ex. `#06b6d4,#a855f7,#ec4899`). |

#### Profil B - Rubans RGBIC (`strip_rgbic`), Néons (`neon_rope`), Barres Murales (`wall_glide`), Lampadaires (`floor_lamp`), Extérieurs (`outdoor`) & Rétroéclairages TV (`tv_dreamview`)

Sur les rubans adressables (`H619A`, `H619C`, `H618A`, `H61E1`), néons (`H61A0`, `H61D5`), panneaux muraux (`H6061`, `H6062`, `H6065`), lampadaires (`H6072`, `H6076`, `H6079`), guirlandes extérieures (`H705A`, `H706A`, `H7020`) et kits TV/HDMI (`H6199`, `H605B`, `H6099`, `H6602`) :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Topologie Matrice / Rideaux** | `spliced_matrix_size` | `info / string` | Topologie linéaire de l'appareil (ex. `15 segments RGBIC (150 LEDs)` ou `10 segments RGBIC (180 LEDs)`). |
| **Palette segments RGBIC** | `segment_colors` | `info / string` | Palette HEX courante appliquée aux 10 à 15 segments adressables. |
| **Appliquer Palette RGBIC / Panorama 3x** | `segment_gradient_apply` | `action / message` | Colorie les 10 à 15 segments RGBIC (`ptReal` local / `segmentedColorRgb`) : `#title#` = `interpolate` (dégradé fondu), `mirror` (symétrique) ou `blocks` (blocs francs) ; `#message#` = couleurs `#RRGGBB` séparées par virgule. |
| **Mode Dégradé RGBIC** | `gradient_mode` | `info / binary` | `1` = mode dégradé fluide matériel actif, `0` = segments distincts (capacité OpenAPI v2 `gradientToggle` selon modèle). |
| **Basculer Mode Dégradé RGBIC** | `gradient_toggle` | `action / other` | Inverse l'état du mode dégradé matériel (`gradientToggle` via OpenAPI v2). |
| **État DreamView / Sync** | `dreamview_state` | `info / binary` | **Spécifique `tv_dreamview` (`H6199`, `H605B`, `H6099`, `H6602`)** : `1` = capture vidéo caméra Envisual / HDMI Sync Box active, `0` = désactivée. |
| **Activer DreamView** | `dreamview_on` | `action / other` | **Spécifique `tv_dreamview`** : active la synchronisation vidéo temps réel avec l'écran TV / moniteur (`dreamViewToggle = 1` via OpenAPI v2). |
| **Arrêter DreamView** | `dreamview_off` | `action / other` | **Spécifique `tv_dreamview`** : arrête la synchronisation vidéo DreamView (`dreamViewToggle = 0`) pour revenir à un éclairage d'ambiance fixe ou scène. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

### 1. Fresque Home-Cinéma & Gaming Panoramique sur les 3 Curtain Lights Pro
- **Déclencheur** : Allumage du téléviseur, du vidéoprojecteur ou d'une console de jeu.
- **Action & Synergie** : Plafonnement automatique de la luminosité à `Max 20%` (`brightness_max_set`) et lancement de l'ambiance *Mode Cinéma Tamisé (2200K - 15%)* lors d'un film, ou de la *Fresque Panoramique 3x : Cyberpunk Neon* lors d'une session de jeu.
- **Plugins complémentaires associés** :
  - [Alt Frame & Smart TV (Samsung)](https://alt-erre.github.io/jeedom-docs/altSamsungTv/) & [Alt Ciné Projector (JVC D-ILA)](https://alt-erre.github.io/jeedom-docs/altJvcProjector/) : détection de l'allumage de l'écran ou du projecteur.
  - [Alt AVR Control (Denon / Marantz)](https://alt-erre.github.io/jeedom-docs/altDenon/) : synchronisation avec l'entrée HDMI Home-Cinéma.
  - [Alt Contrôle Parental (PlayStation)](https://alt-erre.github.io/jeedom-docs/altPlaystation/), [Alt Contrôle Parental (Xbox)](https://alt-erre.github.io/jeedom-docs/altXbox/) & [Alt Contrôle Parental (Nintendo Switch)](https://alt-erre.github.io/jeedom-docs/altSwitch/) : bascule automatique en ambiance Gaming RGBIC.

### 2. Synchronisation Lumineuse Multi-Marques (Govee + Twinkly + Philips Hue)
- **Déclencheur** : Diffusion musicale ou soirée festive au salon.
- **Action & Synergie** : Harmonie chromatique complète entre vos **3 Govee Curtain Lights Pro**, vos guirlandes **Twinkly** et vos bandeaux **Philips Hue Play Gradient**, rythmée par la lecture audio.
- **Plugins complémentaires associés** :
  - [Alt Éclairages & Effets LED (Twinkly)](https://alt-erre.github.io/jeedom-docs/altTwinkly/) & [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : orchestration lumineuse unifiée.
  - [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/), [Alt Audio (Cambridge)](https://alt-erre.github.io/jeedom-docs/altCambridgeAudio/) & [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) : déclenchement du mode musical Govee sur lecture audio.

### 3. Signalisation Visuelle Domotique & Sécurité Périmétrique
- **Déclencheur** : Détection de mouvement extérieure, fin d'impression 3D ou alerte réseau.
- **Action & Synergie** : Exécution de la commande `Flash de Notification Visuelle` (`alert_flash`) sur le grand rideau Govee (*Rouge Alarme* sur intrusion, *Vert Succès* en fin d'impression 3D, *Bleu Sonnette* lors d'une visite) avec retour automatique à l'ambiance précédente.
- **Plugins complémentaires associés** :
  - [Alt Caméras & Sécurité (Arlo)](https://alt-erre.github.io/jeedom-docs/altArlo/), [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) & [Alt Radar & Sécurité Réseau](https://alt-erre.github.io/jeedom-docs/altNetGuard/) : alertes de sécurité.
  - [Alt Print 3D (Bambu Lab)](https://alt-erre.github.io/jeedom-docs/altBambuLab/) & [Alt Robot Vacuum (Roborock)](https://alt-erre.github.io/jeedom-docs/altRoborock/) : notifications visuelles de fin de cycle.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux bonnes pratiques de sécurité domotique et aux CGU du Jeedom Market :
1. **Fonctionnement 100 % Local privilégié (Zéro Cloud obligatoire)** : toutes les commandes courantes (alimentation, luminosité, couleurs RGB, température Kelvin, fresques RGBIC `ptReal`, scènes et modes musicaux locaux) transitent directement en UDP sur votre réseau local (`ports 4001/4002/4003`) entre votre box Jeedom et vos éclairages Govee.
2. **Protection absolue des secrets (Zéro secret dans `ps aux`)** : ni la clé API interne Jeedom (`apikey`), ni la clé OpenAPI v2 Govee optionnelle (`goveeApiKey`) ne sont jamais passées en argument de ligne de commande ou exposées dans les journaux. La configuration du démon est transmise via le fichier éphémère en RAM `/tmp/jeedom/altGovee/devices.json` verrouillé avec les permissions strictes `0600` et supprimé dès l'arrêt du démon.
3. **Sobriété matérielle & Préservation de la mémoire Flash eMMC (Jeedom Luna)** : l'ensemble des fichiers d'exécution du démon (`devices.json`, `deamon.pid`, verrous d'anti-rebond `clamp_ts`) réside exclusivement en mémoire RAM (`tmpfs`) et le démon applique un filtrage strict par delta afin de n'émettre un callback vers Jeedom que lorsqu'un état lumineux change réellement.
4. **Recommandations réseau** : il est recommandé d'attribuer un bail DHCP fixe (IP statique) à vos contrôleurs Govee (notamment aux 3 rideaux Curtain Lights Pro associés) dans l'interface de votre routeur ou box Internet.
