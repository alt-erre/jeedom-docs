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

## 4. Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux Conditions Générales d'Utilisation du Jeedom Market :
- **Fonctionnement 100 % Local privilégié** : En mode *Local LAN*, toutes les communications s'effectuent directement sur votre réseau local entre Jeedom et votre box Tydom via un tunnel WebSocket chiffré TLS (`wss://<IP_LOCALE>:443`), sans transiter par Internet.
- **Assistant ponctuel d'extraction du mot de passe de box (Zéro conservation Cloud)** : Si vous utilisez l'assistant *« Récupérer via compte Delta Dore »* pour extraire le mot de passe technique local de votre passerelle Tydom, votre adresse e-mail, le mot de passe de votre compte Delta Dore et le jeton OAuth2 éphémère sont utilisés exclusivement en mémoire le temps de la requête d'extraction et sont immédiatement détruits (ils ne sont jamais enregistrés en base de données ni dans les journaux Jeedom).
- **Protection stricte des secrets (Zéro secret dans `ps aux`)** : Le mot de passe Tydom, le code PIN de l'alarme Tyxal+ et la clé API interne Jeedom ne sont **jamais** passés en argument de ligne de commande ni inscrits en clair dans les journaux (`logs`). Ils sont transmis au démon Python via le fichier éphémère `/tmp/jeedom/altTydom/daemon_config.json` verrouillé avec les permissions strictes `0600` et supprimé automatiquement à l'arrêt du démon.
- **Isolation technique** : Le plugin n'écrit aucun fichier en dehors de son répertoire, de `/tmp/jeedom/altTydom` et de ses propres journaux Jeedom, et utilise uniquement un environnement virtuel Python isolé (`resources/venv`) composé de bibliothèques sous licences permissives compatibles.
- **Recommandations réseau** : Attribuez un bail DHCP fixe à votre box Tydom sur votre routeur local et conservez un code PIN dédié pour le pilotage éventuel de votre centrale d'alarme Tyxal+.

---

## 5. Licence & Mentions Légales

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Licence** : Propriétaire - Tous droits réservés (réinstallations illimitées sur les propres équipements de l'acheteur conformément aux CGU du Jeedom Market).
- **Non-affiliation** : Ce plugin est une création originale et indépendante. Il n'est ni affilié, ni approuvé, ni édité par Jeedom SAS, Delta Dore SAS, K-Line ou Bel'M. Les marques citées appartiennent à leurs propriétaires respectifs et sont mentionnées uniquement à titre de référence de compatibilité nécessaire (Art. L.713-6 CPI).
