# Alt Habitat & Domotique (Delta Dore Tydom) - Plugin Jeedom (`altTydom`)

**Alt Habitat & Domotique (Delta Dore Tydom)** (`altTydom`) est un plugin Jeedom de nouvelle génération permettant de piloter et de superviser en **temps réel** l'intégralité de vos équipements domotiques **Delta Dore** et partenaires (**K-Line**, **Bel'M**) connectés à une passerelle **Tydom 1.0**, **Tydom 2.0**, **Tydom Home**, **Tydom Pro** ou **Tywell**.

Conçu **100 % en Python 3 natif asynchrone** (sans aucun binaire `.NET` lourd ni dépendance propriétaire externe), il maintient un tunnel **WebSocket TLS permanent (port 443, authentification HTTP Digest RFC 2617)** directement sur votre réseau local (**100 % Local LAN, Zéro Cloud**) ou à distance via le serveur de médiation Delta Dore (`mediation.tydom.com`).

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Démon Python 3 asynchrone 100 % local (`< 15 Mo` de RAM)** : connexion directe en WebSocket TLS (`port 443`) à la passerelle Tydom sur le réseau local, sans aucun binaire `.NET` lourd ni dépendance au cloud Delta Dore en fonctionnement courant.
- **Widgets Combinés exclusifs avec sécurité anti-collision « Vantail Ouvert »** : fusionne en une seule tuile un volet roulant / BSO avec ses contacts d'ouverture de fenêtre (ex. menuiseries K-Line DVI) et bloque automatiquement la descente du volet tant qu'un vantail est détecté ouvert.
- **Dashboard global de supervision dédié (`Accueil -> Alt Habitat & Domotique`)** : vue d'ensemble à 6 cartes KPI interactives (*Ouvrants*, *Volets & BSO*, *Climat*, *Alarme Tyxal+ & DAAF*, *Éclairages*, *Énergie & Solaire*) classée par famille ou par pièce.
- **Prise en charge intégrale de l'alarme Tyxal+ (8 zones) et de la thermique RE2020** : pilotage sécurisé par code PIN, traduction en français du journal d'événements Tyxal+, sondes intérieures/extérieures et délestage énergétique Tywatt / Linky.

---

### 📸 Aperçu de l'Interface & des Fonctionnalités Clés

![Dashboard global de supervision Tydom (Mode Sombre)](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altTydom/assets/altTydom_market_01_dashboard_global.png)
*Dashboard global dédié (Mode Sombre) : 6 cartes KPI temps réel, navigation par famille ou par pièce et vue Synthèse compacte.*

![Widgets Combinés Volets + Ouvrants K-Line & Sécurité anti-collision](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altTydom/assets/altTydom_market_02_widgets_combines_securite.png)
*Widgets « Dark Glass » : fusion Volet + Ouvrant K-Line avec verrouillage anti-collision sur vantail ouvert, ouvrants passifs épurés et variateurs avec plafond dynamique de luminosité.*

![Chauffage multi-zones, Alarme Tyxal+ 8 zones & Suivi énergétique](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altTydom/assets/altTydom_market_03_climat_alarme_energie.png)
*Thermostats multi-zones & sondes extérieures, centrale d'alarme Tyxal+ (8 zones, code PIN, DAAF) et comptage énergétique Tywatt / Linky.*

![Mode Clair haute lisibilité & Classement par pièces](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altTydom/assets/altTydom_market_04_mode_clair_pieces.png)
*Thème « Light Glass » haute lisibilité (contraste WCAG AAA) et classement automatique par pièces Jeedom avec température ambiante.*

![Assistant de Migration & Synchronisation Automatique](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altTydom/assets/altTydom_market_05_assistant_migration.png)
*Assistant de migration automatique en 1 clic : reprise des scénarios, virtuels, designs, historiques de courbes et configuration vocale sans aucun élément orphelin.*

---

## 1. Prérequis, Passerelles & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis réseau & authentification :**
  - Passerelle Delta Dore connectée au même réseau local que Jeedom (tunnel WebSocket TLS local port `443`, ou mode distant via `mediation.tydom.com`).
  - Mot de passe de connexion de la passerelle Tydom (récupérable automatiquement via l'assistant intégré à partir du compte Delta Dore) + Code PIN de la centrale d'alarme Tyxal+ si vous souhaitez piloter la mise en/hors service de l'alarme.
- **Matériels physiquement testés et validés par l'auteur :**
  - **Passerelle :** **Delta Dore Tydom Pro**.
  - **Volets & Micromodules :** **Volets roulants Bubendorff**, micromodules **Tyxia 5610**, **Tyxia 4940**, **Tyxia 4850**, **Tyxia 4840** et **Tyxia 6410**.
  - **Alarme, Sécurité & Ouvrants :** **Pack Alarme Tyxal+**, **Détecteur de fumée DFR Tyxal+**, **Détecteurs d'ouverture intégrés aux menuiseries K-Line (DVI)**.
  - **Climat & Thermique :** **Thermostat Delta Dore (`6050634`)** et **Module sonde de température extérieure**.

### Autres passerelles supportées (même protocole WebSocket Tydom)
- **Delta Dore Tydom 1.0** & **Tydom 2.0**
- **Delta Dore Tydom Home** & **Tydom Pro**
- **Delta Dore Tywell Home** & **Tywell Pro**

### Familles d'équipements pilotées et supervisées en temps réel
1. **Volets roulants, Brise-Soleil Orientables (BSO), Volets battants & Stores (`shutter`, `klineShutter`, `swingShutter`, `awning`, `bso`)** :
   - Positionnement proportionnel au pourcentage près (`0` à `100 %`, avec option d'inversion globale ou par équipement).
   - Commandes directes : *Monter*, *Stop*, *Descendre*, *Montée lente*, *Descente lente*, *Position Favorite 1*, *Position Favorite 2*.
   - Gestion de l'inclinaison des lames de Brise-Soleil Orientable (`slope` `0–100 %` et bascule `slope_toggle`).
   - Remontée des défauts : obstacle sur la course (`obstacle_defect`), protection thermique (`thermic_defect`), pile faible (`batt_defect`) et détection d'intrusion (`intrusion_detect`).
2. **Portes d'entrée (K-Line / Bel'M), Portails & Portes de garage (`door`, `klineDoor`, `belmDoor`, `gate`, `garage_door`)** :
   - État d'ouverture et de verrouillage en temps réel (`open_state` binaire, `open_state_raw` `LOCKED` / `UNLOCKED` / `OPENED` / `CLOSED`).
   - Commandes : *Ouvrir*, *Stop*, *Fermer*, *Impulsion / Basculer (`TOGGLE`)*, *Ouverture piéton / Favori 1* et positionnement `0–100 %`.
3. **Fenêtres & Baies vitrées K-Line / Détecteurs d'ouverture (`window`, `windowFrench`, `klineWindowFrench`, `klineWindowSliding`, `klineWindowOthers`)** :
   - Suivi d'ouverture battante, coulissante et oscillo-battante (`open_state`, `pod_position`, `intrusion_detect`, `batt_defect`) et pilotage des ouvrants motorisés.
4. **Éclairages, Variateurs & Prises connectées (`light`, `plug`, `toggle`)** :
   - Commande *Allumer*, *Éteindre*, *Basculer (Toggle)*, variation d'intensité lumineuse (`0–100 %`), ambiances *Favori 1 / 2*.
   - Remontée de la puissance instantanée (`W`) et de la consommation cumulée (`Wh` / `kWh`) sur les prises gigognes et micromodules mesureurs.
5. **Chauffage Électrique Fil Pilote, Chaudières, PAC & Thermostats Tybox / Tywell (`hvac-electric`, `hvac-boiler`, `thermostat`)** :
   - Température ambiante (`°C`), température extérieure (`°C`), hygrométrie (`%`) et température d'eau chaude sanitaire (`°C`).
   - Réglage de la température de consigne (`5` à `30 °C` par pas de `0,5 °C` + boutons rapides `-0,5 °C` / `+0,5 °C`).
   - Sélection du mode CVC (`NORMAL`, `COMFORT`, `ECO`, `ANTI_FROST`, `STOP`), du niveau thermique Fil Pilote (`COMFORT`, `ECO`, `ANTI_FROST`, `STOP`, `ABSENCE`), de l'autorisation chaudière (`HEATING`, `STOP`, `COOLING`) et du mode *Boost*.
6. **Centrale d'Alarme Tyxal+ & Détecteurs de sécurité (`alarm`, `motion`, `smoke`)** :
   - État d'armement global, déclenchement d'intrusion, autoprotection (sabotage), coupure secteur, défaut batterie/GSM et ouvrants restés ouverts (`open_issues`).
   - Suivi individuel et pilotage des **8 zones (`Zone 1` à `Zone 8`)** ainsi que de la *Marche Totale (`ON`)* et de l'*Arrêt (`OFF`)* sécurisés par code PIN.
   - Traduction automatique en français clair du **journal d'événements Tyxal+ (`histo`)**.
   - Détecteurs de mouvement (présence, température, luminosité) et détecteurs de fumée DAAF (`smoke_defect`).
7. **Suivi Énergétique Tywatt / Linky TIC & Solaire (`conso`, `solar`)** :
   - Puissance / intensité instantanée et index détaillés par poste (*Total Électricité*, *Chauffage*, *Eau Chaude Sanitaire*, *Prises*, *Autres usages*, *Gaz*, *Ensoleillement W/m²*).
8. **Scénarios programmés dans la box Tydom (`scenario`)** :
   - Création automatique d'un équipement par scénario Tydom + sélecteur rapide de scénarios intégré à l'équipement *Passerelle Tydom*.

---

## 2. Configuration & Découverte Automatique

1. Installez le plugin **Alt Habitat & Domotique (Delta Dore Tydom)** dans Jeedom et lancez l'installation des **Dépendances**.
2. Sur la page de configuration du plugin :
   - Choisissez le **Mode de connexion** : **Local LAN (Recommandé, Zéro Cloud)** ou **Distant (`mediation.tydom.com`)**.
   - Cliquez sur le bouton **Découvrir sur le LAN** pour détecter automatiquement l'adresse IP et l'adresse MAC (`00:1A:25:...`) de votre box Tydom, ou saisissez-les manuellement.
   - Renseignez le **Mot de passe de connexion Tydom** de votre box, ou cliquez sur le bouton **🔑 Récupérer via compte Delta Dore** pour extraire automatiquement en 1 clic le mot de passe technique local de votre box à partir de votre compte de l'application mobile Tydom (sans qu'aucun identifiant ni jeton Cloud ne soit conservé par le plugin). Renseignez optionnellement le **Code PIN de l'alarme Tyxal+**.
   - Sauvegardez : le démon Python démarre et ouvre immédiatement la session WebSocket TLS avec votre box Tydom.
3. Rendez-vous dans **Plugins → Protocole domotique → Alt Habitat & Domotique (Delta Dore Tydom)** puis cliquez sur **Synchroniser Tydom** : tous vos équipements, commandes et états remontent automatiquement !

---

## 3. Widget Personnalisé « Dark Glass » Adaptatif & Fusion de Composants (« Widgets Combinés »)

Chaque équipement bénéficie du widget signature **Dark Glass `alt-erre`** (avec 9 thèmes de couleur : *Noir / Sombre*, *Blanc / Clair*, *Bleu Profond*, *Cyan / Turquoise*, *Vert Émeraude*, *Ambre / Or*, *Orange / Cuivré*, *Rouge / Carmin*, *Violet / Améthyste*, ou bascule vers les widgets standards Jeedom Core v4) qui adapte automatiquement son interface et sa vignette vectorielle SVG temps réel à la nature de l'équipement (*Volet*, *Portail/Ouvrant*, *Éclairage/Prise*, *Chauffage/Thermostat*, *Alarme Tyxal+*, *Compteur d'énergie*, *Passerelle Box* ou *Scénario*).

### Association & Fusion de composants Tydom (Widgets Combinés)
Sur de nombreuses installations **Tydom Pro** ou **Tydom Home** (menuiseries K-Line, contacts magnétiques Tyxal+, sondes déportées, micromodules), les organes d'une même ouverture ou d'une même pièce remontent sous forme d'équipements Tydom distincts (par exemple : un contact **Vantail Gauche**, un contact **Vantail Droit** et un **Volet roulant** séparés).

La section **« Association & Fusion de composants Tydom (Widget Combiné) »** de chaque équipement vous permet de les regrouper en **un seul widget complet et intelligent** :
- **Volet roulant / BSO + 1 à 3 contacts d'ouvrants (`Vantail G`, `Vantail D`, `Fenêtre`...) - ou inversement Fenêtre + Volet associé** :
  - Affichage en temps réel des pastilles d'état de chaque battant (`Vantail G : Fermé`, `Vantail D : Ouvert`) et de l'alerte pile faible directement sur le widget du volet.
  - **Vignette vectorielle SVG combinée** : représentation simultanée de la hauteur du tablier du volet et de l'état ouvert/fermé de chaque vantail de fenêtre en arrière-plan.
  - **Protection « Vantail Ouvert » (Sécurité anti-enfermement / anti-choc)** : option permettant d'interdire automatiquement la fermeture du volet (`< 25 %` / `Fermer` ou toute descente) depuis Jeedom tant qu'un vantail associé est détecté ouvert.
- **Portail / Porte de garage + Contact(s) de fin de course / Portillon + Éclairage extérieur associé** :
  - Supervision de l'état réel d'ouverture sur un portail à impulsion et bouton d'allumage/extinction directe de l'éclairage extérieur intégré au widget.
- **Zone de Chauffage / Radiateur Fil Pilote + Sonde de température/hygrométrie déportée + Contact(s) de fenêtre** :
  - Affichage de la température/hygrométrie de la sonde sur un radiateur fil pilote qui en est dépourvu et option de **coupure automatique en Hors-Gel** dès l'ouverture d'une fenêtre associée (avec retour automatique au mode précédent à la fermeture).
- **Éclairage / Prise connectée + Détecteur de mouvement / luminosité ou sous-compteur d'énergie**.
- **Synchronisation automatique des commandes sur l'équipement hôte** : toutes les informations des composants rattachés (`linked_open_1..3`, synthèse `linked_open_any`, `temperature`, `hygro`, `linked_motion`, `linked_brightness`, `energy_instant`, `energy_index`, `linked_light_state`, `linked_light_toggle`) sont automatiquement créées et tenues à jour en temps réel sur l'équipement principal pour vos scénarios Jeedom, historiques et passerelles vocales/Homebridge, avec **choix individuel des équipements associés à masquer** sur le Dashboard.

### Dashboard Global de Supervision (« Accueil → Alt Habitat & Domotique »)
Le plugin intègre un **Dashboard dédié dans le menu Accueil de Jeedom** (`Accueil → Alt Habitat & Domotique (Delta Dore Tydom)`) offrant une vue d'ensemble esthétique et structurée de toute votre installation Delta Dore :
- **6 Cartes KPI temps réel interactives** en en-tête (*Ouvrants & Accès*, *Volets, BSO & Stores* avec actions groupées *Tout ouvrir / Stop / Tout fermer* respectant la sécurité vantail ouvert, *Climat & Chauffage*, *Alarme Tyxal+ & DAAF*, *Éclairages & Prises* avec extinction groupée, *Énergie & Solaire*).
- **Navigation latérale par Famille Tydom et par Pièce Jeedom** (avec température moyenne et indicateur d'ouvrant ouvert par pièce), recherche instantanée, filtre *« Ouverts / Actifs »* et masquage intelligent des composants déjà fusionnés dans un Widget Combiné.
- **3 Modes de vue au choix** (*Synthèse & Cartes Pilotables Dark Glass / Light Glass*, *Widgets Complets*, *Tableau de Supervision & Diagnostic*) et classement dynamique **Par Famille** ou **Par Pièce**.

---

## 4. Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans le moteur de scénarios Jeedom, chaque commande s'appelle via la syntaxe standard `#[Objet][Équipement][Nom de la commande]#` :
- Les commandes **`info`** s'utilisent comme **déclencheurs d'événements** ou dans les conditions **`SI / ALORS / SINON`** (ex. `#[Salon][Baie Vitrée][État ouverture]# == 1` ou `#[Maison][Alarme Tyxal+][Alarme déclenchée (Intrusion)]# == 1`).
- Les commandes **`action`** s'exécutent dans les blocs **`ACTION`** en renseignant, selon leur sous-type, un curseur numérique (`#slider#`), un choix de liste déroulante (`#select#`), ou sans paramètre supplémentaire (`action / other`). *Note : certaines commandes avancées créées par défaut avec `Visible = 0` (comme `Luminosité maximum niveau` ou `Mémoriser Favori 1 (Matériel)`) restent immédiatement sélectionnables dans tous vos scénarios Jeedom.*

### 4.1. Volet roulant, Brise-Soleil Orientable (BSO), Volet battant & Store (`shutter`, `klineShutter`, `bso`, `swingShutter`, `awning`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Position** | `position` | `info / numeric` | Hauteur d'ouverture courante du tablier de `0` (fermé) à `100` `%` (ouvert, ou inversé selon l'option `invertPosition`). |
| **Positionner** | `set_position` | `action / slider` | Positionne le volet à la hauteur souhaitée (`#slider#` de `0` à `100` `%`). Bloque automatiquement la descente si un vantail associé est ouvert et que la sécurité anti-collision est active. |
| **Monter / Ouvrir** | `up` | `action / other` | Monte ou ouvre complètement le volet / store (`UP`). |
| **Stop** | `stop` | `action / other` | Arrête immédiatement la course en cours (`STOP`). |
| **Descendre / Fermer** | `down` | `action / other` | Descend ou ferme complètement le volet (`DOWN`), sous réserve de la sécurité vantail ouvert. |
| **Position Favorite 1** | `favorit1` | `action / other` | Envoie le volet vers sa position favorite 1 matérielle (`FAVORIT1`) ou vers le pourcentage personnalisé configuré sur l'équipement. |
| **Position Favorite 2** | `favorit2` | `action / other` | Envoie le volet vers sa position favorite 2 matérielle (`FAVORIT2`) ou vers le pourcentage personnalisé configuré. |
| **Mémoriser Favori 1 (Matériel)** | `rec_favorit1` | `action / other` | Enregistre la position actuelle du tablier comme nouveau Favori 1 dans le moteur radio X3D. |
| **Mémoriser Favori 2 (Matériel)** | `rec_favorit2` | `action / other` | Enregistre la position actuelle du tablier comme nouveau Favori 2 dans le moteur radio X3D. |
| **Montée lente** | `up_slow` | `action / other` | Montée à vitesse réduite / silencieuse (`UP_SLOW`, sur moteurs compatibles). |
| **Descente lente** | `down_slow` | `action / other` | Descente à vitesse réduite / silencieuse (`DOWN_SLOW`, sur moteurs compatibles, protégée par la sécurité vantail ouvert). |
| **Inclinaison lames (BSO)** | `slope` | `info / numeric` | Angle d'orientation courant des lames du Brise-Soleil Orientable (`0` à `100` `%`). |
| **Régler inclinaison BSO** | `set_slope` | `action / slider` | Oriente les lames du BSO à l'angle souhaité (`#slider#` de `0` à `100` `%`). |
| **Basculer lames BSO** | `slope_toggle` | `action / other` | Bascule l'orientation des lames sur un BSO. |
| **Défaut obstacle** | `obstacle_defect` | `info / binary` | `1` si un obstacle physique a bloqué la course du tablier, `0` sinon. |
| **Détection intrusion** | `intrusion_detect` | `info / binary` | `1` en cas de tentative de soulèvement forcé du volet, `0` sinon. |
| **Protection thermique** | `thermic_defect` | `info / binary` | `1` si le moteur s'est mis en sécurité thermique suite à des manoeuvres répétées, `0` sinon. |
| **Défaut batterie** | `batt_defect` | `info / binary` | `1` si la batterie (volet solaire / autonome) est faible, `0` sinon. |
| **Défaut liaison radio X3D** | `radio_defect` | `info / binary` | `1` en cas de perte de communication radio avec la box Tydom, `0` sinon. |
| **Identifier (Clignoter)** | `identify` | `action / other` | Fait réagir physiquement le récepteur pour le repérer lors de l'installation. |
| **Rafraîchir** | `refresh` | `action / other` | Force une interrogation immédiate des états auprès de la passerelle Tydom. |

### 4.2. Fenêtres, Portes d'entrée, Portails & Portes de garage (`window`, `door`, `garage_door`, `gate`, `klineDoor`, `belmDoor`, `klineWindowFrench`, `klineWindowSliding`, `ToggleGate`, `ToggleGarageDoor`)

Les mêmes identifiants couvrent à la fois les **ouvrants passifs** (contacts magnétiques, menuiseries K-Line DVI, serrures Bel'M) et les **accès motorisés** (portails battants/coulissants, portes de garage à positionnement ou à impulsion) ; la visibilité des actions s'adapte automatiquement aux capacités matérielles de l'équipement :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **État ouverture** | `open_state` | `info / binary` | `1` si la fenêtre, porte, porte de garage ou le portail est ouvert (ou déverrouillé sur serrure K-Line/Bel'M), `0` s'il est fermé / verrouillé. |
| **Statut détaillé** | `open_state_raw` | `info / string` | État textuel détaillé remonté par Tydom (`LOCKED`, `UNLOCKED`, `OPENED`, `CLOSED`, `MOVING`, etc.). |
| **Position** | `position` | `info / numeric` | Pourcentage d'ouverture (`0` à `100` `%`) sur un portail, une porte de garage ou une fenêtre motorisée proportionnelle. |
| **Position oscillo-battant** | `pod_position` | `info / string` | Position spécifique du vantail sur menuiserie K-Line oscillo-battante / coulissante. |
| **Alerte ouverture / intrusion** | `intrusion_detect` | `info / binary` | `1` en cas d'effraction ou ouverture anormale détectée sur l'ouvrant, `0` sinon. |
| **Défaut pile** | `batt_defect` | `info / binary` | `1` lorsque la pile du capteur d'ouverture DVI / magnétique est faible, `0` sinon. |
| **Défaut liaison radio X3D** | `radio_defect` | `info / binary` | `1` en cas de défaut radio X3D, `0` sinon. |
| **Ouvrir** | `up` | `action / other` | Ouvre le portail, la porte de garage ou l'ouvrant motorisé (`UP`). |
| **Stop** | `stop` | `action / other` | Stoppe le mouvement du portail ou de la porte de garage (`STOP`). |
| **Fermer** | `down` | `action / other` | Ferme le portail, la porte de garage ou l'ouvrant motorisé (`DOWN`). |
| **Impulsion / Basculer** | `toggle` | `action / other` | Envoie une impulsion sèche (`TOGGLE`) sur un portail ou une porte de garage à contact sec. |
| **Ouverture piéton / Favori 1** | `favorit1` | `action / other` | Déclenche l'ouverture partielle piéton (portail) ou la position favorite 1 (`FAVORIT1`). |
| **Favori 2** | `favorit2` | `action / other` | Déclenche la position favorite 2 (`FAVORIT2`). |
| **Positionner** | `set_position` | `action / slider` | Règle l'ouverture proportionnelle (`#slider#` de `0` à `100` `%`) sur motorisation compatible. |
| **Identifier** | `identify` | `action / other` | Demande l'identification physique du récepteur Delta Dore. |
| **Rafraîchir** | `refresh` | `action / other` | Interroge l'état temps réel auprès de la passerelle Tydom. |

### 4.3. Éclairages, Variateurs & Prises connectées (`light`, `plug`, `toggle`)

Les éclairages à variation intègrent nativement le **plafond dynamique de luminosité par mode** (`brightness_max` / `brightness_max_set`) permettant par exemple de brider un couloir à `20 %` en mode *Nuit* :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **État** | `state` | `info / binary` | `1` si l'éclairage ou la prise connectée est allumé(e), `0` s'il/elle est éteint(e). |
| **Niveau / Intensité** | `level` | `info / numeric` | Niveau d'intensité lumineuse courant de `0` à `100` `%` (sur micromodule variateur). |
| **Allumer** | `on` | `action / other` | Allume la lampe (dans la limite du plafond `brightness_max` actif sur un variateur) ou active la prise (`ON`). |
| **Éteindre** | `off` | `action / other` | Éteint la lampe ou coupe la prise connectée (`OFF`). |
| **Basculer (On/Off)** | `toggle` | `action / other` | Inverse l'état allumé/éteint (`TOGGLE`), en respectant le plafond `brightness_max` à l'allumage. |
| **Variateur** | `set_level` | `action / slider` | Règle l'intensité lumineuse (`#slider#` de `0` à `100` `%`, automatiquement écrêtée à `brightness_max`). |
| **Luminosité maximum** | `brightness_max` | `info / numeric` | Plafond de luminosité maximal actif en `%` (`100` `%` par défaut, sans limitation). |
| **Luminosité maximum niveau** | `brightness_max_set` | `action / slider` | Définit le plafond maximal autorisé (`#slider#` de `10` à `100` `%`). Si la lampe est déjà allumée au-dessus de ce seuil, son niveau baisse immédiatement. |
| **Favori 1** | `favorit1` | `action / other` | Applique l'intensité lumineuse favorite 1 (`FAVORIT1` ou pourcentage personnalisé). |
| **Favori 2** | `favorit2` | `action / other` | Applique l'intensité lumineuse favorite 2 (`FAVORIT2` ou pourcentage personnalisé). |
| **Minuterie active** | `time_delay` | `info / numeric` | Durée restante ou configurée de la minuterie matérielle en secondes (`s`). |
| **Minuterie matérielle** | `set_time_delay` | `action / select` | Configure la temporisation d'extinction automatique (`#select#` : `0` Arrêt, `60` 1 min, `180` 3 min, `300` 5 min, `600` 10 min, `900` 15 min, `1800` 30 min, `3600` 1 h). |
| **Puissance instantanée** | `energy_instant` | `info / numeric` | Puissance électrique active consommée en Watts (`W`, sur prises et micromodules mesureurs). |
| **Consommation cumulée** | `energy_index` | `info / numeric` | Énergie totale consommée en Wattheures (`Wh`, sur prises et micromodules mesureurs). |
| **Défaut liaison radio X3D** | `radio_defect` | `info / binary` | `1` en cas de perte de liaison radio X3D, `0` sinon. |
| **Identifier (Clignoter)** | `identify` | `action / other` | Fait clignoter la charge pour identifier physiquement le micromodule. |
| **Rafraîchir** | `refresh` | `action / other` | Rafraîchit les états auprès de la box Tydom. |

### 4.4. Chauffage, Thermostats Tybox / Tywell, Fil Pilote & Climatisation (`hvac`, `hvac-boiler`, `hvac-electric`, `boiler`, `thermostat`, `air_conditioner`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Température ambiante** | `temperature` | `info / numeric` | Température intérieure mesurée dans la zone en `°C`. |
| **Température extérieure** | `out_temperature` | `info / numeric` | Température extérieure remontée au régulateur en `°C` (si sonde présente). |
| **Consigne** | `setpoint` | `info / numeric` | Température de consigne active en `°C` (`5` à `30` `°C`). |
| **Régler la consigne** | `set_setpoint` | `action / slider` | Modifie la température de consigne (`#slider#` de `5` à `30` `°C`, pas de `0.5` `°C`). Réactive automatiquement la zone si elle était en Hors-Gel ou Arrêt. |
| **Consigne +0.5 °C** | `setpoint_plus` | `action / other` | Augmente la consigne courante de `+0.5` `°C` (jusqu'à `30` `°C`). |
| **Consigne -0.5 °C** | `setpoint_minus` | `action / other` | Diminue la consigne courante de `-0.5` `°C` (jusqu'à `5` `°C`). |
| **Mode CVC** | `hvac_mode` | `info / string` | Mode de régulation courant (`NORMAL`, `COMFORT`, `ECO`, `ANTI_FROST`, `STOP`). |
| **Choisir Mode CVC** | `set_hvac_mode` | `action / select` | Change le mode de régulation (`#select#` : `NORMAL` Normal / Auto, `COMFORT` Confort, `ECO` Éco, `ANTI_FROST` Hors-Gel, `STOP` Arrêt). |
| **Niveau thermique (Fil Pilote)** | `thermic_level` | `info / string` | Ordre Fil Pilote actif sur radiateur électrique (`COMFORT`, `ECO`, `ANTI_FROST`, `STOP`, `ABSENCE`). |
| **Choisir Niveau thermique** | `set_thermic_level` | `action / select` | Applique un ordre Fil Pilote (`#select#` : `COMFORT`, `ECO`, `ANTI_FROST`, `STOP`, `ABSENCE`). |
| **Autorisation Chaudière / PAC** | `authorization` | `info / string` | État d'autorisation du générateur (`HEATING`, `STOP`, `COOLING`). |
| **Choisir Autorisation** | `set_authorization` | `action / select` | Bascule le générateur entre Chauffage, Arrêt et Rafraîchissement (`#select#` : `HEATING`, `STOP`, `COOLING`). |
| **Mode Confort** | `mode_comfort` | `action / other` | Raccourci scénario appliquant immédiatement la présélection Confort (et la consigne Confort configurée). |
| **Mode Éco** | `mode_eco` | `action / other` | Raccourci scénario appliquant la présélection Éco (et la consigne Éco configurée). |
| **Mode Hors-Gel** | `mode_antifrost` | `action / other` | Passe immédiatement la zone en protection Hors-Gel (`ANTI_FROST`). |
| **Mode Arrêt / Délestage** | `mode_stop` | `action / other` | Coupe le chauffage de la zone (`STOP`). |
| **Mode Auto / Normal** | `mode_auto` | `action / other` | Relance la régulation normale / programmation hebdomadaire (`NORMAL`). |
| **Mode Boost actif** | `boost` | `info / binary` | `1` si la marche forcée Boost est active, `0` sinon. |
| **Activer Boost** | `boost_on` | `action / other` | Active le mode Boost temporaire (`ON`). |
| **Désactiver Boost** | `boost_off` | `action / other` | Désactive le mode Boost (`OFF`). |
| **Température ECS** | `water_temp` | `info / numeric` | Température du ballon d'Eau Chaude Sanitaire en `°C` (sur chaudière/PAC compatible). |
| **Hygrométrie** | `hygro` | `info / numeric` | Taux d'humidité relative ambiante en `%` (sur thermostat/sonde compatible). |
| **Défaut pile** | `batt_defect` | `info / binary` | `1` si les piles du thermostat d'ambiance sont faibles, `0` sinon. |
| **Défaut liaison radio X3D** | `radio_defect` | `info / binary` | `1` en cas de perte radio X3D, `0` sinon. |
| **Rafraîchir** | `refresh` | `action / other` | Rafraîchit les mesures et consignes auprès de la box Tydom. |

### 4.5. Centrale d'Alarme Tyxal+ (`alarm`)

Les commandes d'armement et de désarmement utilisent automatiquement le **Code PIN Alarme** renseigné de façon chiffrée dans la configuration du plugin :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **État alarme** | `alarm_state` | `info / string` | État courant de la centrale (`OFF`, `ON`, `PARTIAL`, `DELAYED`, `QUIET`, `ALARM`, `MAINTENANCE`). |
| **Mode d'armement** | `alarm_mode` | `info / string` | Mode d'armement actif (`OFF`, `ON`, `ZONE`, `PARTIAL`, `MAINTENANCE`). |
| **Alarme déclenchée (Intrusion)** | `alarm_triggered` | `info / binary` | `1` dès qu'une intrusion déclenche la sirène de la centrale Tyxal+, `0` au repos. Idéal en déclencheur d'alerte critique. |
| **Alerte SOS** | `alarm_sos` | `info / binary` | `1` en cas d'appui sur un bouton d'urgence SOS Tyxal+, `0` sinon. |
| **Autoprotection (Sabotage)** | `auto_protect` | `info / binary` | `1` en cas d'ouverture ou d'arrachement d'un boîtier de l'alarme, `0` sinon. |
| **Défaut batterie** | `batt_defect` | `info / binary` | `1` si une batterie de la centrale ou d'un périphérique Tyxal+ est faible, `0` sinon. |
| **Coupure secteur** | `secteur_defect` | `info / binary` | `1` en cas de perte d'alimentation 230 V sur la centrale Tyxal+, `0` sinon. |
| **Défaut SIM / GSM** | `sim_defect` | `info / binary` | `1` en cas d'anomalie sur le transmetteur cellulaire GSM de la centrale, `0` sinon. |
| **Défaut supervision radio** | `supervision_defect` | `info / binary` | `1` si un détecteur radio ne répond plus à la supervision périodique, `0` sinon. |
| **Défaut technique centrale** | `technical_defect` | `info / binary` | `1` en cas de défaut technique signalé par la centrale, `0` sinon. |
| **Défaut liaison radio X3D** | `radio_defect` | `info / binary` | `1` en cas de perte de liaison radio avec Tydom, `0` sinon. |
| **État Zone 1** à **État Zone 8** | `zone1_state` .. `zone8_state` | `info / string` | État individuel de chacune des 8 zones Tyxal+ (`ON`, `OFF`, `UNAVAILABLE`). |
| **Dernier événement du journal** | `last_histo_alarm` | `info / string` | Dernière entrée traduite en français du journal d'événements Tyxal+ (avec date et auteur). |
| **Journal d'événements complet** | `histo_alarm_log` | `info / string` | Historique multi-lignes traduit des derniers événements de la centrale. |
| **Ouvrants restés ouverts** | `open_issues` | `info / string` | Liste des issues détectées ouvertes empêchant ou accompagnant la mise en marche. |
| **Marche Totale (ON)** | `alarm_on` | `action / other` | Arme intégralement toutes les zones de la centrale Tyxal+ (`ON`). |
| **Arrêt Alarme (OFF)** | `alarm_off` | `action / other` | Désarme la centrale Tyxal+ (`OFF`) et acquitte l'état d'intrusion. |
| **Mode Maintenance (Changement piles)** | `alarm_maintenance` | `action / other` | Passe la centrale en mode Maintenance (`MAINTENANCE`) pour remplacer des piles sans déclencher l'autoprotection. |
| **Commande globale Alarme** | `set_alarm_cmd` | `action / select` | Sélecteur global de mode (`#select#` : `ON` Marche Totale, `OFF` Arrêt, `MAINTENANCE` Maintenance). |
| **Piloter une Zone (1 à 8)** | `set_zone_cmd` | `action / select` | Active ou désactive individuellement une zone (`#select#` : `1:ON`, `1:OFF`, `2:ON`, `2:OFF` ... jusqu'à `8:ON`, `8:OFF`). |
| **Actualiser le journal d'événements** | `refresh_histo` | `action / select` | Recharge un filtre précis du journal Tyxal+ (`#select#` : `ALL`, `ON_OFF`, `ALARM`, `OPEN_ISSUES`, `CURRENT_DEFECTS`, `ISSUES`, `AUTOPROTECTION`). |
| **Rafraîchir** | `refresh` | `action / other` | Interroge immédiatement l'état complet de la centrale Tyxal+. |

### 4.6. Détecteurs de fumée DAAF, Détecteurs de mouvement & Sondes climatiques (`smoke`, `motion`, `thermo`, `thermoHygro`, `outTemperature`, `weather`, `technical`)

Selon le sous-type exact du capteur Delta Dore, le plugin crée automatiquement le jeu de commandes adapté :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Détection fumée (DAAF)** | `smoke_defect` | `info / binary` | *(DAAF `smoke` / `sensorDFR`)* `1` en cas de détection de fumée / incendie, `0` au repos. *(Sur capteur technique : nommée **Détection fumée / alerte**).* |
| **Détection présence** | `motion_detect` | `info / binary` | *(Détecteur `motion` / `sensorDMB`)* `1` lors d'une détection de mouvement IRP, `0` sinon. |
| **Température** | `temperature` | `info / numeric` | *(Sondes `thermo`, `thermoHygro`, `weather`, `outTemperature` & détecteurs équipés)* Température mesurée en `°C`. |
| **Température extérieure** | `out_temperature` | `info / numeric` | *(Sondes extérieures)* Température extérieure brute en `°C`. |
| **Hygrométrie** | `hygro` | `info / numeric` | *(Sondes `hygro`, `thermoHygro`, `weather`)* Humidité relative en `%`. |
| **Ensoleillement / Luminosité** | `light_power` | `info / numeric` | *(Sondes météo / capteurs équipés)* Irradiance solaire ou luminosité en `W/m²` *(nommée **Luminosité** sur un détecteur de mouvement)*. |
| **Autoprotection (Sabotage)** | `auto_protect` | `info / binary` | *(DAAF & Détecteurs Tyxal+)* `1` si le détecteur est ouvert ou arraché de son socle, `0` sinon. |
| **Défaut pile** | `batt_defect` | `info / binary` | `1` si la pile du détecteur ou de la sonde est faible, `0` sinon. |
| **Défaut liaison radio X3D** | `radio_defect` | `info / binary` | `1` en cas de perte radio X3D, `0` sinon. |
| **Rafraîchir** | `refresh` | `action / other` | Rafraîchit les mesures du capteur auprès de Tydom. |

### 4.7. Compteurs d'Énergie Tywatt / Téléinfo Linky TIC & Capteurs Solaires (`conso`, `energy`, `solar`, `sensorSun`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Puissance / Intensité instantanée** | `energy_instant` | `info / numeric` | Puissance apparente / active instantanée soutirée en `W` (ou intensité selon modèle Tywatt/TIC). |
| **Index Électricité Total** | `energy_index_total` | `info / numeric` | Index général cumulé d'électricité en `Wh`. |
| **Index Chauffage** | `energy_index_heating` | `info / numeric` | Index cumulé du poste Chauffage en `Wh` (compteur multi-usages RE2020/RT2012). |
| **Index Eau Chaude (ECS)** | `energy_index_hotwater` | `info / numeric` | Index cumulé du poste Eau Chaude Sanitaire en `Wh`. |
| **Index Prises de courant** | `energy_index_outlet` | `info / numeric` | Index cumulé du poste Prises de courant en `Wh`. |
| **Index Autres usages** | `energy_index_other` | `info / numeric` | Index cumulé des autres usages électriques en `Wh`. |
| **Index Gaz** | `energy_index_gas` | `info / numeric` | Index cumulé de consommation de gaz en `Wh`. |
| **Ensoleillement / Puissance Solaire** | `light_power` | `info / numeric` | Ensoleillement mesuré par la cellule pyranométrique en `W/m²`. |
| **Température extérieure** | `out_temperature` | `info / numeric` | Température extérieure associée au compteur/sonde en `°C`. |
| **Défaut liaison radio X3D** | `radio_defect` | `info / binary` | `1` en cas de perte radio X3D, `0` sinon. |
| **Actualiser les index énergétiques** | `refresh_energy` | `action / other` | Interroge immédiatement les registres `cdata` de téléinformation et de sous-comptage. |
| **Rafraîchir** | `refresh` | `action / other` | Rafraîchit l'ensemble des états auprès de la box Tydom. |

### 4.8. Passerelle Box Tydom (`box`) & Scénarios / Programmations Moments Tydom (`scenario`)

Chaque scénario enregistré dans la box Tydom crée un équipement dédié (`scenario`), tandis que l'équipement **Passerelle Tydom** (`box`) permet à la fois de superviser la passerelle, de lancer n'importe quel scénario Tydom et d'activer/suspendre les programmations horaires (**Moments**) de la box :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Exécuter le scénario** | `play` | `action / other` | *(Équipement `scenario`)* Déclenche immédiatement ce scénario interne programmé dans la box Tydom. |
| **Dernière exécution** | `last_run` | `info / string` | *(Équipement `scenario`)* Horodatage `JJ/MM/AAAA HH:MM:SS` du dernier lancement depuis Jeedom. |
| **En ligne** | `online` | `info / binary` | *(Équipement `box`)* `1` si le tunnel WebSocket TLS avec la passerelle Tydom est connecté, `0` sinon. |
| **Modèle Passerelle** | `product_name` | `info / string` | *(Équipement `box`)* Modèle matériel identifié (*Tydom Home*, *Tydom Pro*, *Tydom 1.0/2.0*, *Tywell*). |
| **Adresse MAC** | `mac` | `info / string` | *(Équipement `box`)* Identifiant MAC `001A25...` de la passerelle. |
| **Hôte / IP** | `ip` | `info / string` | *(Équipement `box`)* Adresse IP LAN active (ou serveur de médiation). |
| **Mode de liaison** | `connection_mode` | `info / string` | *(Équipement `box`)* Mode actif (`local` LAN ou `remote` Médiation). |
| **Version Firmware** | `main_sw` | `info / string` | *(Équipement `box`)* Version logicielle principale de la passerelle. |
| **Version Clé Radio** | `key_sw` | `info / string` | *(Équipement `box`)* Version firmware du contrôleur radio X3D. |
| **Mode API Actif** | `api_mode` | `info / binary` | *(Équipement `box`)* `1` lorsque le mode API temps réel est actif sur la box. |
| **Mise à jour disponible** | `update_available` | `info / binary` | *(Équipement `box`)* `1` lorsqu'une mise à jour firmware Delta Dore est disponible. |
| **Dernier Ping** | `last_ping` | `info / string` | *(Équipement `box`)* Horodatage du dernier keep-alive WebSocket reçu. |
| **Groupes matériels X3D** | `groups_count` | `info / numeric` | *(Équipement `box`)* Nombre de groupes multicast X3D détectés dans la box. |
| **Programmations Tydom actives** | `moments_count` | `info / numeric` | *(Équipement `box`)* Nombre de programmations horaires (*Moments*) actuellement actives (non suspendues). |
| **Lancer un scénario Tydom** | `play_scenario_select` | `action / select` | *(Équipement `box`)* Exécute le scénario Tydom choisi dans la liste déroulante `#select#` (alimentée automatiquement lors de la synchronisation). |
| **Activer / Suspendre une programmation** | `toggle_moment_select` | `action / select` | *(Équipement `box`)* Met en pause (`<id>:SUSPEND`) ou réactive (`<id>:RESUME`) une programmation horaire *Moment* de la box Tydom via `#select#` (idéal pour suspendre les horaires internes Tydom pendant les vacances). |
| **Rafraîchir tous les états** | `refresh` | `action / other` | *(Équipement `box`)* Force une relecture complète de tous les équipements Tydom. |
| **Synchroniser les équipements** | `sync` | `action / other` | *(Équipement `box`)* Relance la découverte des nouveaux équipements, groupes, moments et scénarios Tydom. |
| **Activer le mode API** | `api_mode_on` | `action / other` | *(Équipement `box`)* Envoie la requête `/configs/gateway/api_mode` à la passerelle Tydom. |

> **Commandes additionnelles des Widgets Combinés :** Lorsqu'un équipement hôte fusionne des composants associés (section 3), il expose également automatiquement dans vos scénarios les commandes synchronisées `linked_open_1`..`linked_open_3` (`info / binary`), `linked_open_any` (**Ouvrant ouvert (Synthèse)**, `info / binary`), `linked_motion` (**Détection présence**, `info / binary`), `linked_brightness` (**Luminosité**, `info / numeric`) ainsi que `linked_light_state` (`info / binary`) et `linked_light_toggle` (`action / other`).

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Bouclier Total d'Absence (Alarme Tyxal+, Volets & Énergie)
- **Déclencheur** : Verrouillage de la porte d'entrée lors d'un départ.
- **Action & Synergie** : Armement total de l'alarme, fermeture des volets et passage des thermostats en mode Éco sur verrouillage de la porte d'entrée.
- **Plugins complémentaires associés** :
  - [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) : déclencheur de départ sécurisé.
  - [Alt Caméras & Sécurité (Arlo)](https://alt-erre.github.io/jeedom-docs/altArlo/) : armement de la vidéosurveillance extérieure.
  - [Alt Robot Vacuum (Roborock)](https://alt-erre.github.io/jeedom-docs/altRoborock/) : aspiration autonome pendant l'absence.

### 2. Soirée Cinéma & Ambiance Tamisée au Salon
- **Déclencheur** : Allumage du téléviseur, du lecteur multimédia ou du vidéoprojecteur en soirée.
- **Action & Synergie** : Fermeture automatique des volets roulants du salon (tout en respectant la sécurité anti-collision si une baie vitrée est restée ouverte) et tamisage automatique des variateurs d'éclairage Tydom à 10 %.
- **Plugins complémentaires associés** :
  - [Alt Frame & Smart TV (Samsung)](https://alt-erre.github.io/jeedom-docs/altSamsungTv/) & [Alt Air Média](https://alt-erre.github.io/jeedom-docs/altAirMedia/) : détection automatique du lancement d'un film ou d'une série.
  - [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) & [Alt AVR Control (Denon / Marantz)](https://alt-erre.github.io/jeedom-docs/altDenon/) : bascule automatique du son Home-Cinéma.

### 3. Régulation Thermique Estivale Automatisée
- **Déclencheur** : Température intérieure élevée ou fort ensoleillement estival.
- **Action & Synergie** : Descente automatique des volets et brise-soleil orientables (BSO) pour conserver la fraîcheur du logement en cas de fort ensoleillement.
- **Plugins complémentaires associés** :
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : compensation lumineuse naturelle/artificielle.

---

## 5. Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux Conditions Générales d'Utilisation du Jeedom Market :
- **Fonctionnement 100 % Local privilégié** : En mode *Local LAN*, toutes les communications s'effectuent directement sur votre réseau local entre Jeedom et votre box Tydom via un tunnel WebSocket chiffré TLS (`wss://<IP_LOCALE>:443`), sans transiter par Internet.
- **Assistant ponctuel d'extraction du mot de passe de box (Zéro conservation Cloud)** : Si vous utilisez l'assistant *« Récupérer via compte Delta Dore »* pour extraire le mot de passe technique local de votre passerelle Tydom, votre adresse e-mail, le mot de passe de votre compte Delta Dore et le jeton OAuth2 éphémère sont utilisés exclusivement en mémoire le temps de la requête d'extraction et sont immédiatement détruits (ils ne sont jamais enregistrés en base de données ni dans les journaux Jeedom).
- **Protection stricte des secrets (Zéro secret dans `ps aux`)** : Le mot de passe Tydom, le code PIN de l'alarme Tyxal+ et la clé API interne Jeedom ne sont **jamais** passés en argument de ligne de commande ni inscrits en clair dans les journaux (`logs`). Ils sont transmis au démon Python via le fichier éphémère `/tmp/jeedom/altTydom/daemon_config.json` verrouillé avec les permissions strictes `0600` et supprimé automatiquement à l'arrêt du démon.
- **Isolation technique** : Le plugin n'écrit aucun fichier en dehors de son répertoire, de `/tmp/jeedom/altTydom` et de ses propres journaux Jeedom, et utilise uniquement un environnement virtuel Python isolé (`resources/venv`) composé de bibliothèques sous licences permissives compatibles.
- **Recommandations réseau** : Attribuez un bail DHCP fixe à votre box Tydom sur votre routeur local et conservez un code PIN dédié pour le pilotage éventuel de votre centrale d'alarme Tyxal+.

---

## 6. Licence & Mentions Légales

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Licence** : Propriétaire - Tous droits réservés (réinstallations illimitées sur les propres équipements de l'acheteur conformément aux CGU du Jeedom Market).
- **Non-affiliation** : Ce plugin est une création originale et indépendante. Il n'est ni affilié, ni approuvé, ni édité par Jeedom SAS, Delta Dore SAS, K-Line ou Bel'M. Les marques citées appartiennent à leurs propriétaires respectifs et sont mentionnées uniquement à titre de référence de compatibilité nécessaire (Art. L.713-6 CPI).
