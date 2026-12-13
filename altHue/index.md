# Alt Éclairage & Ambiance (Philips Hue) (`altHue`) - Plugin Jeedom 100 % Local

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Catégorie :** Objets connectés (`devicecommunication`)  
**Protocole :** API Locale HTTPS **CLIP v2** + Flux d'événements temps réel **Server-Sent Events (`SSE /eventstream/clip/v2`)** + API Locale **Hue Play HDMI Sync Box (`/api/v1`)**  
**Version :** `0.1.0-beta.19`  
**Compatibilité :** Jeedom v4.0+ (Smart, Atlas, Luna, RPi, Docker, VM Debian 11/12)

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **API locale moderne CLIP v2 avec EventStream SSE (< 50 ms)** : communication 100 % locale instantanée en flux d'événements persistant sans aucune scrutation (polling), préservant la mémoire et le réseau.
- **Studio Hue Play & Gradient multi-zones** : contrôle de 2 à 5 couleurs simultanées en coordonnées CIE 1931 xy, avec 8 ambiances préconfigurées et effets dynamiques natifs (bougie, feu, prisme, étincelles).
- **Gestion des scènes dynamiques v2** : déclenchement des scènes Hue et scènes 24h en mode dynamique animé avec contrôle de la vitesse d'animation.
- **Pilotage natif de la Hue Play HDMI Sync Box** : sélection des entrées HDMI, bascule des modes vidéo/jeu/musique et réglage de l'intensité de synchronisation en local direct.
- **Éradication des ampoules fantômes par interrupteur amont (`upstreamStateCmd`)** : bascule immédiate à `0 %` avec badge `AMONT OFF` dès que l'interrupteur physique/télérupteur coupe le courant, supprimant les faux positifs du pont.
- **Dashboard global dédié dans le menu Accueil** : supervision complète de l'ensemble du parc Hue avec 6 cartes KPI interactives, filtres rapides et navigation multi-vues.

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis matériels & réseau :**
  - **Pont Philips Hue v2 (boîtier carré `BSB002`)** connecté au même réseau local que Jeedom (HTTPS port TCP `443`). *Note : le pont rond de 1re génération (`BSB001`, arrêté en 2020) ne prend pas en charge l'API locale HTTPS CLIP v2.*
- **Matériels physiquement testés et validés par l'auteur :**
  - **Passerelle & Boîtier HDMI :** **Pont Philips Hue v2 (`BSB002`)**, boîtier **Hue Play HDMI Sync Box (`HSB1`)**.
  - **Éclairages Hue Play, Gradient & Rubans :** **Hue Play Lightbar (`LCT024`)**, **Hue Play Gradient Lightstrip (`LCX004`)**, **Hue Lightstrip Plus (`LCL008`)**, lampadaire **Hue Signe Gradient Floor**.
  - **Spots, Ampoules & Extérieur :** spots encastrés **Hue Centura**, ampoules **Hue White & Color Ambiance (`LCT010`, `LCA001`)**, appliques murales extérieures **Hue Resonate Outdoor Wall** et **Hue Econic Outdoor Wall**.
- **Autres équipements compatibles (API locale CLIP v2) :**
  - Ensemble des ampoules, spots, rubans, tubes Gradient, prises Smart Plug, détecteurs de mouvement/ouverture (*Hue Motion / Outdoor / Contact Sensor*) et télécommandes/interrupteurs (*Dimmer Switch, Tap Dial, Smart Button, Wall Switch Module*) rattachés au Pont Hue v2.

---

## 1. Présentation & Fonctionnalités Clés

Le plugin **Alt Éclairage & Ambiance (Philips Hue)** (`altHue`) permet de piloter et superviser **100 % en local (Zéro Cloud)** l'intégralité de votre écosystème **Philips Hue**, avec une prise en charge native approfondie de la gamme **Hue Play** et **Gradient** :

1. **Barres Lumineuses Hue Play & Rubans / Tubes / Lampes Gradient Multi-Zones (`hue_play`)** :
   - Prise en charge native des **Hue Play Lightbar** (simple, double, rallonge), **Hue Play Gradient Lightstrip (TV 55"/65"/75" & PC 24–34")**, **Hue Play Gradient Light Tube**, **Hue Gradient Signe**, **Hue Centris**, **Hue Go** et **Hue Iris**.
   - **Studio Hue Play Gradient intégré au Widget** : définissez de **2 à 5 couleurs simultanées** (`gradient.points` en coordonnées CIE 1931 `xy`) ou lancez en 1 clic l'une des **8 ambiances Gradient préconfigurées** (*Cyberpunk*, *Coucher de soleil*, *Aurore Boréale*, *Cinéma Bias Warm*, *Arcade Néon*, *Feu & Glace*, *Océan Profond*, *Forêt Enchantée*) avec choix du mode de diffusion (*Palette interpolée fluide*, *Palette en miroir*, *Pixels aléatoires*).
2. **Ampoules, Spots, Rubans & Prises Connectées Philips Hue (`light`)** :
   - Pilotage complet : **On / Off / Bascule**, **Luminosité (`0..100 %`)**, **Couleur HEX (`#RRGGBB` ↔ CIE 1931 Wide RGB D65)**, **Température de Blanc (`2000 K..6500 K` / `153..500 mirek`)** et **5 Ambiances Blanches rapides** (*Détente 2200 K*, *Blanc Chaud 2700 K*, *Lecture 2900 K*, *Concentration 4300 K*, *Énergie 6500 K*).
   - **Effets dynamiques natifs Hue** : *Bougie (`candle`)*, *Feu de cheminée (`fire`)*, *Prisme (`prism`)*, *Étincelles (`sparkle`)*, *Opale (`opal`)*, *Scintillement (`glisten`)*, *Sous l'eau (`underwater`)*, *Cosmos (`cosmos`)*, *Rayon de soleil (`sunbeam`)*, *Enchantement (`enchant`)* et **Flash d'alerte lumineuse (`breathe`)**.
3. **Pièces (`room`), Zones (`zone`) & Scènes Dynamiques (`grouped_light`)** :
   - Pilotage groupé synchrone sans décalage Zigbee.
   - Import automatique de toutes vos **Scènes Hue** et **Scènes 24h (`smart_scene`)** avec lancement en mode **Statique** ou en mode **Palette Dynamique animée (`dynamic_palette`)** !
4. **Espaces de Divertissement Hue Play (`entertainment`) & Boîtier Hue Play HDMI Sync Box (`sync_box`)** :
   - Suivi temps réel de l'état de streaming **Hue Entertainment / Hue Sync** (PC, TV, Musique) et arrêt à distance.
   - Prise en charge locale directe du boîtier **Hue Play HDMI Sync Box** : sélection de l'entrée HDMI (`HDMI 1..4`), du mode de synchronisation (*Vidéo*, *Jeu*, *Musique*, *Passthrough*, *Veille*), de l'intensité (*Subtile*, *Modérée*, *Élevée*, *Intense*), de la luminosité et démarrage/arrêt du Sync lumineux.
5. **Capteurs (`sensor`) & Interrupteurs / Variateurs (`switch`) en Temps Réel (< 50 ms)** :
   - **Hue Motion Sensor / Outdoor Sensor / Secure Contact Sensor** : présence (`0/1`), température (`°C`), luminosité ambiante convertie en **Lux (`lx`)**, ouverture (`0/1`), niveau de batterie (`%`) et activation/désactivation du capteur par scénario.
   - **Hue Dimmer Switch, Hue Tap Dial Switch (avec molette rotative), Hue Smart Button, Hue Wall Switch Module** : remontée instantanée via le flux SSE du bouton pressé (`1..4`), du type d'appui (`initial_press`, `repeat`, `short_release`, `long_press`, `long_release`), du **code scénario (`1000..4005`)** et du sens/nombre de pas de la molette **Tap Dial**.
6. **Plafond Dynamique de Luminosité par Mode (`brightness_max` / `brightness_max_set`)** :
   - Permet à vos scénarios Jeedom (ex. mode *« Nuit enfant »*) de plafonner automatiquement la luminosité maximale autorisée sur une lampe ou une pièce entière, avec abaissement immédiat et écrêtage temps réel si quelqu'un rallume à 100 % via un interrupteur physique.
7. **Association d'un Interrupteur / Prise Commandée Amont Externe (Ampoules, Hue Play, Pièces & Zones)** :
   - Permet d'associer n'importe quelle commande d'état binaire Jeedom (`upstreamStateCmd` : télérupteur, micromodule Z-Wave/Zigbee, prise connectée...) en amont d'une lampe, d'une barre Hue Play ou d'une pièce/zone entière :
     - **Correction immédiate de l'état réel** : dès que l'interrupteur amont passe à `0`, la lampe (ainsi que la pièce/zone parente si plus aucune lampe n'y est alimentée) bascule immédiatement à `État = 0` et `Luminosité = 0 %` avec un badge **`AMONT OFF`** sur le widget, corrigeant le faux positif du pont Hue qui croit l'ampoule encore allumée.
     - **Sélecteur de mode à l'allumage (`upstreamOnMode`)** : choix par équipement entre **Allumer automatiquement l'interrupteur amont puis la lampe Hue** (`auto_on`, avec délai d'amorçage configurable par défaut à `1500 ms`), **Bloquer / Refuser l'allumage tant que l'interrupteur amont est éteint** (`block`), ou **Ignorer à l'allumage** (`ignore`).
     - **Option d'extinction de l'interrupteur amont (`upstreamOffBehavior`)** : choix entre éteindre uniquement la lampe dans Hue (`hue_only`), éteindre la lampe Hue **et** couper l'interrupteur amont (`upstream_also`), ou couper uniquement l'interrupteur amont (`upstream_only`), avec cascade intelligente entre pièces/zones et lampes membres.
     - **Option anti-doublon de masquage de l'interrupteur amont (`upstreamHideEqLogic`)** : lors de la sélection d'une commande d'interrupteur amont (ou via la case à cocher dédiée), le plugin propose de masquer automatiquement (`Visible = 0`) l'équipement interrupteur/prise en référence sur le Dashboard afin d'éviter d'avoir l'interrupteur et l'éclairage Hue en double (avec restauration automatique de sa visibilité si vous décochez l'option ou dissociez l'interrupteur).
8. **Dashboard Global de Supervision & Pilotage dans le Menu Accueil (`Accueil -> Alt Éclairage & Ambiance (Philips Hue)`)** :
   - Vue d'ensemble esthétique (**Dark Glass** & **Light Glass v1.5 WCAG AAA**) accessible directement depuis le menu **Accueil** de Jeedom ou via le bouton **« Dashboard Hue »** de la page du plugin :
     - **En-tête Hero temps réel** : état en ligne des Ponts Hue (`SSE LIVE`, adresse IP, firmware) et des boîtiers Hue Play HDMI Sync Box, bascule Mode Clair / Mode Sombre et rafraîchissement global.
     - **6 Cartes KPI interactives avec actions groupées en 1 clic** : *Pièces & Zones Hue* (*Tout ON / Tout OFF*), *Hue Play & Gradient* (*ON / OFF*), *Ampoules & Spots* (avec compteur d'alimentations amont coupées), *Entertainment & Sync Box* (*Stop Sync*), *Capteurs & Climat* (mouvements actifs, température moyenne `°C`, luminosité moyenne `lx`) et *Interrupteurs & Piles* (santé des batteries).
     - **Navigation latérale par Famille Hue & par Pièce Jeedom** (avec pastille d'éclairage allumé et température moyenne par pièce), filtres rapides (*Allumés / Actifs*, *Amont coupé*), regroupement dynamique (*Par Famille* / *Par Pièce*) et **3 modes d'affichage** (*Synthèse* en cartes pilotables avec aperçu couleur/Gradient et sélecteurs de scènes/palettes, *Widgets* complets Jeedom, et *Tableau* de supervision).
9. **Fonctions Avancées CLIP v2 & HDMI Sync Box (Retour secteur, Signalisation bicolore, Simulateur d'Aube, Fondus & Sécurité)** :
   - **Comportement au retour du secteur (`powerup` / *Power-On Behavior*)** : lecture et modification directe par scénario du comportement après coupure électrique (*Dernier état allumé*, *Récupération intelligente*, *Blanc chaud 100 %*, *Veilleuse nocturne 1 % (2200 K)* ou *Mémoriser la couleur actuelle*).
   - **Signalisation visuelle avancée bicolore (`signaling`) & Repérage physique (`identify`)** : préréglages de flashs lumineux (*Sonnette / Interphone*, *Alarme Intrusion / Incendie*, *Notification douce*, *Succès / Livraison*), commande message personnalisée (`#RRGGBB,#RRGGBB,durée_sec`) et bouton de repérage physique (`identify`) sur chaque lampe, pièce, capteur et interrupteur.
   - **Simulateur d'Aube / Crépuscule natif (`timed_effects` : `sunrise` / `sunset` 15 ou 30 min)**, réglage de la **vitesse des effets dynamiques (`effects_v2` / `effect_speed` `0..100 %`)**, **durée de transition / fondu personnalisable (`dynamics.duration` / `transition_duration` & `defaultTransitionMs`)**, **vitesse et Auto-Dynamic des Scènes (`scene_speed_set`, `scene_auto_dynamic_toggle`)** et **capture instantanée de l'éclairage actuel en nouvelle Scène Hue (`scene_capture_current`)**.
   - **Capteurs, Pont Hue & Sync Box avancés** : réglage de la **sensibilité PIR (`sensitivity_set`)**, détection d'**arrachement / sabotage (`tamper`)**, **qualité Zigbee (`zigbee_status`)**, canal et santé Zigbee du Pont Hue (`zigbee_channel`, `zigbee_issue_count`), **lancement d'appairage Zigbee (`zigbee_discover_start`)**, pilotage des **automatisations internes du Pont (`behavior_enable_select` / `behavior_disable_select`)**, et contrôle avancé **Sync Box** (*Zone Entertainment cible*, *LED de façade*, *Bascule CEC*, *Format vidéo HDMI*).

---

## 2. Installation & Appairage Local en 1 Clic

1. Installez le plugin **Alt Éclairage & Ambiance (Philips Hue)** et lancez l'installation des **Dépendances**.
2. Ouvrez la page **Configuration** du plugin :
   - Cliquez sur **« Découvrir les Ponts Hue & Sync Box sur le LAN »** (découverte locale SSDP + mDNS + HTTPS).
   - **Appuyez une fois sur le bouton rond central (Link)** au sommet de votre Pont Philips Hue.
   - Cliquez dans les 30 secondes sur **« Appairer le Pont Hue (Bouton Link pressé) »**.
   - *(Optionnel)* Si vous possédez un boîtier **Hue Play HDMI Sync Box**, maintenez son bouton en façade enfoncé pendant 3 secondes jusqu'au clignotement vert, puis cliquez sur **« Appairer la Sync Box »**.
3. Tous vos équipements (**Hue Play**, **Rubans Gradient**, **Ampoules**, **Pièces**, **Zones**, **Scènes**, **Zones Entertainment**, **Capteurs** et **Interrupteurs**) sont automatiquement créés et rattachés aux pièces Jeedom correspondantes !

---

## 3. Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans le moteur de scénarios Jeedom, appelez chaque commande via `#[Objet][Équipement][Nom de la commande]#` :
- Les commandes **`info`** servent de **déclencheurs temps réel** (remontée SSE `< 50 ms`) ou de tests dans les blocs **`SI`** (ex. `#[Entrée][Tap Dial][Code événement bouton (Scénario)]# == 1002` ou `#[Couloir][Hue Motion][Luminosité ambiante]# <= 30`).
- Les commandes **`action`** s'appellent dans les blocs **`ACTION`** avec leur paramètre associé : curseur numérique (`#slider#`), sélecteur de liste (`#select#`), sélecteur chromatique (`#color#` au format `#RRGGBB`) ou champs texte (`#title#` / `#message#`). *Note : toutes les commandes portent également les communes `Connecté` (`online`, `info / binary`) et `Rafraîchir` (`refresh`, `action / other`).*

### 3.1. Pont Philips Hue v2 (`bridge`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Connecté** | `online` | `info / binary` | `1` si le Pont Hue répond en HTTPS local CLIP v2, `0` sinon. |
| **Flux Temps Réel SSE** | `sse_status` | `info / binary` | `1` lorsque le flux d'événements continu `/eventstream/clip/v2` est actif, `0` sinon. |
| **Adresse IP** | `bridge_ip` | `info / string` | Adresse IPv4 locale actuelle du Pont Hue. |
| **ID Pont Hue** | `bridge_id` | `info / string` | Identifiant matériel unique (`bridgeid`) du Pont Philips Hue. |
| **Version Firmware** | `swversion` | `info / string` | Version logicielle installée sur le Pont Hue. |
| **Lampes allumées** | `lights_on_count` | `info / numeric` | Nombre total de points lumineux actuellement allumés sur ce pont. |
| **Total lampes** | `lights_total_count` | `info / numeric` | Nombre total de points lumineux appairés au pont. |
| **Appareils Zigbee connectés** | `zigbee_connected_count` | `info / numeric` | Nombre de noeuds Zigbee joignables sur le réseau maillé Hue. |
| **Appareils Zigbee en alerte** | `zigbee_issue_count` | `info / numeric` | Nombre d'appareils Zigbee signalant un problème de connectivité (`connectivity_issue`). |
| **Canal Zigbee** | `zigbee_channel` | `info / string` | Canal radio Zigbee utilisé par le pont (ex. `channel_25`). |
| **Automatisations Hue actives** | `behaviors_active_count` | `info / numeric` | Nombre d'automatisations internes du pont (`behavior_instance`) actuellement activées. |
| **Total automatisations Hue** | `behaviors_total_count` | `info / numeric` | Nombre total d'automatisations internes configurées dans le pont. |
| **Tout allumer** | `all_on` | `action / other` | Allume toutes les pièces du Pont Hue (en respectant la logique d'interrupteur amont `upstreamStateCmd`). |
| **Tout éteindre** | `all_off` | `action / other` | Éteint toutes les pièces rattachées au Pont Hue (extinction générale départ / coucher). |
| **Lancer recherche Zigbee (Appairage)** | `zigbee_discover_start` | `action / other` | Démarre une session de découverte Zigbee sur le pont pour appairer une nouvelle lampe/accessoire. |
| **Activer une automatisation du Pont** | `behavior_enable_select` | `action / select` | Active l'automatisation native Hue choisie dans `#select#` (ex. réveil interne du pont). |
| **Désactiver une automatisation du Pont** | `behavior_disable_select` | `action / select` | Suspend l'automatisation native Hue choisie dans `#select#` (idéal en mode Vacances ou Jour férié). |
| **Rafraîchir** | `refresh` | `action / other` | Force une resynchronisation immédiate de l'état de toutes les ressources du pont. |

### 3.2. Ampoules, Spots, Rubans, Barres Hue Play & Lampes Gradient (`light`, `hue_play`)

Inclut le **plafond dynamique de luminosité par mode** (`brightness_max` / `brightness_max_set`), les effets dynamiques v2, la signalisation bicolore et, sur les équipements `hue_play` / Gradient multi-zones, les commandes de palette CIE 1931 :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **État** | `state` | `info / binary` | `1` si la lampe est effectivement allumée (forcé à `0` si l'interrupteur amont `upstreamStateCmd` est coupé), `0` sinon. |
| **Allumer** | `on` | `action / other` | Allume la lampe (alimente au besoin l'interrupteur amont en mode `auto_on` et plafonne à `brightness_max`). |
| **Éteindre** | `off` | `action / other` | Éteint la lampe (et coupe l'interrupteur amont si configuré en `upstream_also` / `upstream_only`). |
| **Basculer** | `toggle` | `action / other` | Inverse l'état allumé/éteint de la lampe. |
| **Luminosité** | `brightness` | `info / numeric` | Luminosité courante de `0` à `100` `%`. |
| **Luminosité niveau** | `brightness_set` | `action / slider` | Règle la luminosité (`#slider#` de `0` à `100` `%`, automatiquement bridée par `brightness_max`). |
| **Luminosité +** / **Luminosité -** | `brightness_up` / `brightness_down` | `action / other` | Incrémente ou décrémente la luminosité par palier de `10 %` (dans la limite de `brightness_max`). |
| **Luminosité maximum** | `brightness_max` | `info / numeric` | Plafond dynamique de luminosité actif en `%` (`100` `%` par défaut). |
| **Luminosité maximum niveau** | `brightness_max_set` | `action / slider` | Fixe le plafond maximal autorisé (`#slider#` de `0` à `100` `%`) et abaisse immédiatement la lampe si elle dépasse ce seuil. |
| **Couleur HEX** | `color` | `info / string` | Couleur active convertie depuis l'espace CIE 1931 `xy` au format `#RRGGBB`. |
| **Couleur** | `color_set` | `action / color` | Applique une couleur précise (`#color#` au format `#RRGGBB`). |
| **Température Blanc (Mirek)** | `color_temp_mirek` | `info / numeric` | Température de couleur blanche en `mirek` (`153` blanc froid à `500` blanc très chaud). |
| **Température Mirek niveau** | `color_temp_set` | `action / slider` | Règle la température de blanc en mirek (`#slider#` de `153` à `500`). |
| **Température Blanc (Kelvin)** | `color_temp_kelvin` | `info / numeric` | Température de couleur blanche en Kelvin (`2000` à `6500` `K`). |
| **Température Kelvin niveau** | `color_temp_kelvin_set` | `action / slider` | Règle la température de blanc en Kelvin (`#slider#` de `2000` à `6500` `K`). |
| **Ambiance Blanche** | `preset_white_select` | `action / select` | Applique une recette blanche officielle (`#select#` : `relax` 2200 K, `warm` 2700 K, `read` 2900 K, `concentrate` 4300 K, `energize` 6500 K). |
| **Mode chromatique** | `color_mode` | `info / string` | Mode actif (`xy`, `ct`, `effect`, `gradient`). |
| **Effet dynamique actif** | `effect` | `info / string` | Identifiant de l'effet natif Hue en cours (`no_effect`, `candle`, `fire`, `prism`, `sparkle`, etc.). |
| **Effet lumineux Hue** | `effect_select` | `action / select` | Lance ou arrête un effet dynamique natif (`#select#` : `no_effect`, `candle`, `fire`, `prism`, `sparkle`, `opal`, `glisten`, `underwater`, `cosmos`, `sunbeam`, `enchant`). |
| **Vitesse effet dynamique** | `effect_speed` | `info / numeric` | Vitesse d'animation de l'effet dynamique (`0` à `100` `%`). |
| **Vitesse effet dynamique niveau** | `effect_speed_set` | `action / slider` | Modifie la vitesse de l'effet en cours (`#slider#` de `0` à `100` `%`). |
| **Simulateur Aube/Crépuscule actif** | `timed_effect` | `info / string` | État du simulateur progressif (`no_effect`, `sunrise`, `sunset`). |
| **Simulateur d'Aube / Crépuscule** | `timed_effect_select` | `action / select` | Démarre un fondu circadien matériel (`#select#` : `no_effect`, `sunrise_15`, `sunrise_30`, `sunset_15`, `sunset_30`). |
| **Comportement retour secteur** | `powerup_preset` | `info / string` | Mode Power-On configuré après coupure électrique (`last_on_state`, `powerfail`, `safety`, `custom`). |
| **Power-up configuré** | `powerup_configured` | `info / binary` | `1` si le profil de retour secteur est bien programmé dans l'ampoule. |
| **Définir comportement retour secteur** | `powerup_preset_select` | `action / select` | Modifie le comportement après coupure secteur (`#select#` : `last_on_state`, `powerfail`, `safety`, `custom_night`, `custom_current`). |
| **Signalisation active** | `signaling_status` | `info / string` | État de signalisation visuelle (`no_signal`, `signaling`). |
| **Signalisation visuelle (Alerte)** | `signaling_select` | `action / select` | Déclenche un clignotement sémantique (`#select#` : `stop`, `alarm_red_blue`, `fire_red_amber`, `doorbell_amber`, `success_green`, `info_cyan`, `security_white`). |
| **Signalisation personnalisée (durée_s / #HEX1,#HEX2)** | `signaling_custom` | `action / message` | Flash sur mesure (ex. `#message#` = `#FF0000,#0088FF,20` pour alterner rouge et bleu pendant 20 s). |
| **Durée de transition** | `transition_duration` | `info / numeric` | Durée de fondu appliquée aux changements d'état en secondes (`0` à `300` `s`). |
| **Durée de transition niveau** | `transition_duration_set` | `action / slider` | Définit la durée de transition des prochains ordres (`#slider#` de `0` à `60` `s`). |
| **Flash / Alerte lumineuse** | `alert_breathe` | `action / other` | Déclenche une pulsation lumineuse immédiate (`breathe`). |
| **Identifier l'appareil (Clignoter)** | `identify` | `action / other` | Fait clignoter physiquement la lampe pour la repérer. |
| **Qualité Zigbee** | `zigbee_status` | `info / string` | État de la liaison Zigbee (`connected`, `connectivity_issue`, etc.). |
| **Alimentation amont** | `upstream_power` | `info / binary` | `1` si l'interrupteur amont associé est alimenté (ou non configuré), `0` s'il est coupé. |
| **Palette Gradient HEX** | `gradient_colors` | `info / string` | *(Hue Play / Gradient uniquement)* Liste des couleurs HEX actives sur les segments du ruban/tube. |
| **Mode Gradient** | `gradient_mode` | `info / string` | *(Hue Play / Gradient)* Mode d'interpolation actif (`interpolated_palette`, `interpolated_palette_mirrored`, `random_pixelated`). |
| **Points Gradient max** | `gradient_points_max` | `info / numeric` | *(Hue Play / Gradient)* Nombre maximal de points de contrôle supportés par le luminaire (typ. `5`). |
| **Ambiance Gradient Hue Play** | `gradient_preset_select` | `action / select` | *(Hue Play / Gradient)* Applique l'une des 8 palettes multi-couleurs (`#select#` : `cyberpunk`, `sunset`, `aurora`, `cinema`, `neon_arcade`, `fire_ice`, `ocean`, `forest`). |
| **Mode de diffusion Gradient** | `gradient_mode_select` | `action / select` | *(Hue Play / Gradient)* Change le mode de répartition (`#select#` : `interpolated_palette`, `interpolated_palette_mirrored`, `random_pixelated`). |
| **Définir Palette Gradient HEX (2 à 5 couleurs)** | `gradient_custom` | `action / message` | *(Hue Play / Gradient)* Applique une palette multi-zones personnalisée en passant 2 à 5 couleurs séparées par des virgules dans `#message#` (ex. `#FF0055,#7000FF,#00D4FF`). |

### 3.3. Pièces, Zones (`room`, `zone`) & Espaces de Divertissement (`entertainment`)

Les équipements **Pièce** (`room`) et **Zone** (`zone`) pilotent en un seul appel Zigbee synchrone (`grouped_light`) toutes les lampes du groupe et donnent accès à toutes vos **Scènes Hue** (statiques et animées) :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **État** | `state` | `info / binary` | `1` si au moins une lampe alimentée de la pièce/zone est allumée, `0` sinon. |
| **Allumer la pièce** / **Éteindre la pièce** / **Basculer la pièce** | `on` / `off` / `toggle` | `action / other` | Allume, éteint ou bascule de façon synchrone toute la pièce ou la zone. |
| **Luminosité** / **Luminosité niveau** | `brightness` / `brightness_set` | `info / numeric` & `action / slider` | Luminosité moyenne du groupe (`%`) et réglage groupé (`#slider#` `0` à `100` `%`, bridé par `brightness_max`). |
| **Luminosité +** / **Luminosité -** | `brightness_up` / `brightness_down` | `action / other` | Hausse ou baisse groupée de `10 %`. |
| **Luminosité maximum** / **Luminosité maximum niveau** | `brightness_max` / `brightness_max_set` | `info / numeric` & `action / slider` | Plafond dynamique de luminosité sur toute la pièce/zone (`#slider#` `0` à `100` `%`). |
| **Couleur de la pièce** | `color_set` | `action / color` | Applique une couleur `#RRGGBB` (`#color#`) à toutes les lampes couleur de la pièce/zone. |
| **Température Blanc (Kelvin)** | `color_temp_kelvin_set` | `action / slider` | Applique une température de blanc uniforme (`#slider#` de `2000` à `6500` `K`). |
| **Ambiance Blanche** | `preset_white_select` | `action / select` | Applique une ambiance blanche (`#select#` : `relax`, `warm`, `read`, `concentrate`, `energize`). |
| **Scène active** / **ID Scène active** | `active_scene_name` / `active_scene_id` | `info / string` | Nom humain et identifiant UUID CLIP v2 de la dernière scène Hue activée dans la pièce. |
| **Animation dynamique en cours** | `dynamic_scene_active` | `info / binary` | `1` si une scène est actuellement jouée en mode palette dynamique animée, `0` sinon. |
| **Lancer une Scène Hue** | `scene_select` | `action / select` | Active en mode statique l'une des scènes Hue ou Scènes 24h (`smart_scene`) de la pièce via `#select#`. |
| **Animer une Scène (Palette Dynamique Hue Play)** | `scene_dynamic_select` | `action / select` | Lance la scène choisie dans `#select#` en mode animé continu (`dynamic_palette`). |
| **Vitesse scène dynamique** / **Vitesse scène dynamique niveau** | `scene_speed` / `scene_speed_set` | `info / numeric` & `action / slider` | Lecture et réglage de la vitesse de transition de la scène dynamique active (`#slider#` `0` à `100` `%`). |
| **Basculer Auto-Dynamic sur la scène active** | `scene_auto_dynamic_toggle` | `action / other` | Active ou désactive l'attribut `auto_dynamic` sur la scène courante. |
| **Capturer l'éclairage actuel en Scène Hue** | `scene_capture_current` | `action / message` | Enregistre dans le Pont Hue l'état exact actuel des lampes de la pièce sous le nom passé dans `#message#`. |
| **Signalisation pièce active** | `signaling_status` | `info / string` | État de signalisation lumineuse du groupe (`no_signal`, `signaling`). |
| **Signalisation visuelle pièce (Alerte)** | `signaling_select` | `action / select` | Flash d'alerte sur toute la pièce (`#select#` : `stop`, `alarm_red_blue`, `fire_red_amber`, `doorbell_amber`, `success_green`, `info_cyan`, `security_white`). |
| **Signalisation personnalisée pièce (durée_s / #HEX1,#HEX2)** | `signaling_custom` | `action / message` | Signalisation bicolore personnalisée sur toute la pièce via `#message#`. |
| **Durée de transition** / **Durée de transition niveau** | `transition_duration` / `transition_duration_set` | `info / numeric` & `action / slider` | Durée de fondu groupé en secondes (`#slider#` de `0` à `60` `s`). |
| **Flash / Alerte pièce** | `alert_breathe` | `action / other` | Pulsation lumineuse (`breathe`) simultanée sur toutes les lampes de la pièce. |
| **Alimentation amont** | `upstream_power` | `info / binary` | `1` si l'alimentation amont de la pièce est active, `0` sinon. |

Sur un équipement **Espace de Divertissement** (`entertainment`), les commandes dédiées sont :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Streaming Sync actif** | `state` | `info / binary` | `1` lorsqu'un flux temps réel Hue Sync (TV, PC, Sync Box, Musique) pilote actuellement cet espace, `0` sinon. |
| **Statut Entertainment** | `status` | `info / string` | Statut CLIP v2 (`active` ou `inactive`). |
| **Type d'espace** | `configuration_type` | `info / string` | Usage configuré (`screen`, `monitor`, `music`, `3dspace`, `other`). |
| **Nombre de canaux Hue Play** | `channels_count` | `info / numeric` | Nombre de canaux lumineux spatiaux composant la zone Entertainment. |
| **Arrêter le streaming Sync** | `stop_sync` | `action / other` | Interrompt proprement la session de streaming Entertainment en cours. |
| **Allumer les lampes de la zone** / **Éteindre les lampes de la zone** | `on_lights` / `off_lights` | `action / other` | Allume ou éteint l'ensemble des luminaires rattachés à cet espace Loisirs. |

### 3.4. Détecteurs de mouvement, d'ouverture, température & luminosité (`sensor`)

Les commandes sont créées selon les services Zigbee réellement exposés par chaque capteur (*Hue Motion Sensor*, *Hue Outdoor Sensor*, *Hue Secure Contact Sensor*) :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Présence** | `motion` | `info / binary` | `1` dès qu'un mouvement est détecté (`< 50 ms` via SSE), `0` au retour au calme. |
| **Capteur actif** | `sensor_enabled` | `info / binary` | `1` si le service de détection IRP est activé dans le Pont Hue, `0` s'il est désactivé. |
| **Activer le capteur** / **Désactiver le capteur** | `enable_sensor` / `disable_sensor` | `action / other` | Active ou inhibe matériellement le détecteur de mouvement dans le Pont Hue (ex. pendant une séance cinéma ou la nuit). |
| **Sensibilité mouvement** / **Sensibilité max** | `sensitivity` / `sensitivity_max` | `info / numeric` | Niveau de sensibilité PIR courant (typ. `0` à `4`) et valeur maximale supportée. |
| **Régler sensibilité mouvement** | `sensitivity_set` | `action / slider` | Ajuste par scénario la sensibilité PIR du détecteur (`#slider#` de `0` à `4`). |
| **Température** | `temperature` | `info / numeric` | Température ambiante mesurée par le capteur en `°C`. |
| **Luminosité ambiante** | `lux` | `info / numeric` | Éclairement lumineux converti en Lux (`lx`), idéal pour conditionner un allumage automatique. |
| **Light Level brut** | `light_level` | `info / numeric` | Valeur logarithmique brute Zigbee remontée par le pont. |
| **Ouverture** | `contact` | `info / binary` | *(Hue Secure Contact Sensor)* `1` lorsque la porte ou fenêtre est ouverte, `0` lorsqu'elle est fermée. |
| **Sabotage / Arrachement** | `tamper` | `info / binary` | `1` si le boîtier du capteur est manipulé ou arraché, `0` sinon. |
| **Batterie** / **État batterie** | `battery` / `battery_state` | `info / numeric` & `info / string` | Niveau de pile (`0` à `100` `%`) et état de santé (`normal`, `low`, `critical`). |
| **Qualité Zigbee** | `zigbee_status` | `info / string` | État de connexion Zigbee du capteur. |
| **Dernier événement** | `last_event_ts` | `info / numeric` | Timestamp Unix du dernier événement reçu du capteur. |
| **Identifier le capteur (Clignoter)** | `identify` | `action / other` | Fait clignoter la LED du capteur pour le localiser. |

### 3.5. Télécommandes, Boutons Variateurs & Molette Tap Dial (`switch`)

Toutes les commandes d'événements bouton ont la répétition forcée (`repeatEventManagement = always`) pour déclencher vos scénarios à chaque appui, même identique au précédent :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Code événement bouton (Scénario)** | `button_event_code` | `info / numeric` | Code unifié à 4 chiffres `B00E` idéal en déclencheur : `1000..4005` où le millier indique le bouton (`1000` = bouton 1, `2000` = bouton 2, `3000` = bouton 3, `4000` = bouton 4) et l'unité le geste (`0` = `initial_press`, `1` = `repeat` / `long_press`, `2` = `short_release`, `3` = `long_release`). Ex. `1002` = appui court relâché sur le bouton 1. |
| **Dernier bouton pressé** | `last_button` | `info / numeric` | Numéro physique du bouton actionné (`1`, `2`, `3`, `4`...). |
| **Type d'appui** | `last_event` | `info / string` | Geste détaillé reçu en SSE (`initial_press`, `repeat`, `short_release`, `long_press`, `long_release`). |
| **Sens molette Tap Dial** | `rotary_direction` | `info / string` | *(Hue Tap Dial Switch)* Sens de rotation de l'anneau rotatif (`clock_wise` horaire ou `counter_clock_wise` anti-horaire). |
| **Pas de rotation Tap Dial** | `rotary_steps` | `info / numeric` | *(Hue Tap Dial Switch)* Amplitude de rotation (positif ou nombre de crans) permettant de faire varier un volume audio ou un volet en scénario. |
| **Batterie** | `battery` | `info / numeric` | Niveau de pile de l'interrupteur (`0` à `100` `%`). |
| **Qualité Zigbee** | `zigbee_status` | `info / string` | Qualité de liaison Zigbee de l'interrupteur. |
| **Horodatage dernier appui** | `last_event_ts` | `info / numeric` | Timestamp Unix du dernier appui ou tour de molette. |
| **Identifier l'interrupteur (Clignoter)** | `identify` | `action / other` | Fait clignoter la LED de l'interrupteur. |

### 3.6. Boîtier Hue Play HDMI Sync Box (`sync_box`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **État** | `state` | `info / binary` | `1` si la Sync Box est active (hors veille `powersave`), `0` en veille. |
| **Allumer Sync Box** / **Veille Sync Box** | `on` / `off` | `action / other` | Réveille la Sync Box en `passthrough` HDMI ou la met en veille (`powersave`). |
| **Synchronisation lumineuse active** | `sync_active` | `info / binary` | `1` lorsque l'extraction vidéo/audio pilote activement les lampes Hue Play, `0` sinon. |
| **Démarrer Sync Lumineux** / **Arrêter Sync Lumineux** / **Basculer Sync Lumineux** | `sync_start` / `sync_stop` / `sync_toggle` | `action / other` | Démarre, coupe ou bascule la synchronisation lumineuse HDMI en temps réel. |
| **Mode Sync Box** | `mode` | `info / string` | Mode courant (`video`, `game`, `music`, `passthrough`, `powersave`). |
| **Sélectionner le Mode** | `mode_select` | `action / select` | Bascule le mode de traitement (`#select#` : `video` Films & Séries, `game` Gaming réactif, `music` Rythme audio, `passthrough` Sans Sync, `powersave` Veille). |
| **Intensité lumineuse** | `intensity` | `info / string` | Niveau d'intensité dynamique actif (`subtle`, `moderate`, `high`, `intense`). |
| **Sélectionner l'Intensité** | `intensity_select` | `action / select` | Règle la réactivité lumineuse du mode courant (`#select#` : `subtle`, `moderate`, `high`, `intense`). |
| **Entrée HDMI active** / **Nom Entrée HDMI** | `hdmi_input` / `hdmi_input_label` | `info / string` | Identifiant technique (`input1`..`input4`) et nom personnalisé de la source HDMI sélectionnée. |
| **Signal HDMI détecté** | `hdmi_active` | `info / binary` | `1` lorsqu'un flux vidéo actif est détecté sur l'entrée HDMI courante, `0` sinon. |
| **Format flux vidéo HDMI** | `video_specs` | `info / string` | Résolution, fréquence et plage dynamique détectées sur le flux HDMI (ex. HDR10 / Dolby Vision). |
| **Sélectionner l'Entrée HDMI** | `input_select` | `action / select` | Commute l'entrée active (`#select#` : `input1`, `input2`, `input3`, `input4`). |
| **Luminosité Sync** / **Luminosité Sync niveau** | `brightness` / `brightness_set` | `info / numeric` & `action / slider` | Luminosité globale du rendu Sync (`#slider#` de `0` à `100` `%`). |
| **Zone Entertainment active** / **Sélectionner Zone Entertainment** | `entertainment_group` / `entertainment_group_select` | `info / string` & `action / select` | Lit ou change l'espace de divertissement Hue Play associé à la Sync Box via `#select#`. |
| **État LED de façade** / **LED de façade Sync Box** | `led_mode` / `led_mode_select` | `info / numeric` & `action / select` | Règle le voyant en façade (`#select#` : `0` Éteinte en salle obscure, `1` Allumée, `2` Atténuée en veille). |
| **Détection CEC TV** / **Basculer détection CEC TV** | `cec_enabled` / `cec_toggle` | `info / binary` & `action / other` | État et bascule de la commutation/mise en veille automatique HDMI-CEC avec le téléviseur. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Hub Visuel d'Alertes Domotiques (Code Couleur Universel)
- **Déclencheur** : Événement notable survenu dans la maison connectée.
- **Action & Synergie** : Pulsations lumineuses sémantiques selon les événements du foyer (bleu = machine à café ou robot bloqué, vert = impression 3D ou devoirs finis, rouge = alerte sécurité).
- **Plugins complémentaires associés** :
  - [Alt Caméras & Sécurité (Arlo)](https://alt-erre.github.io/jeedom-docs/altArlo/) & [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) : alertes de sécurité périmétrique.
  - [Alt Print 3D (Bambu Lab)](https://alt-erre.github.io/jeedom-docs/altBambuLab/) & [Alt Robot Vacuum (Roborock)](https://alt-erre.github.io/jeedom-docs/altRoborock/) : suivi des appareils ménagers et atelier.
  - [Alt Transports & Mobilités Urbaines](https://alt-erre.github.io/jeedom-docs/altTransit/) : alerte de retard de transport en commun.

### 2. Immersion Home-Cinéma & Synchronisation Vidéo / Gaming
- **Déclencheur** : Allumage d'une console de jeu ou démarrage d'un film.
- **Action & Synergie** : Activation du boîtier Hue Play HDMI Sync Box sur allumage de la console ou du projecteur pour un rétroéclairage dynamique réactif.
- **Plugins complémentaires associés** :
  - [Alt AVR Control (Denon / Marantz)](https://alt-erre.github.io/jeedom-docs/altDenon/) : amplification sonore surround.
  - [Alt Contrôle Parental (PlayStation)](https://alt-erre.github.io/jeedom-docs/altPlaystation/) & [Alt Contrôle Parental (Xbox)](https://alt-erre.github.io/jeedom-docs/altXbox/) : synchronisation dynamique jeu vidéo.
  - [Alt Ciné Projector (JVC D-ILA)](https://alt-erre.github.io/jeedom-docs/altJvcProjector/) : ambiance de salle de cinéma.

### 3. Réveil Circadien Naturel & Volets Roulants
- **Déclencheur** : Heure de réveil programmée en matinée.
- **Action & Synergie** : Allumage progressif rougeoyant vers blanc solaire le matin, synchronisé avec les volets.
- **Plugins complémentaires associés** :
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) & [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) : accompagnement sonore musical.
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : motorisation progressive des ouvrants.

---

## 4. Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux Conditions Générales d'Utilisation du **Jeedom Market (Art. 3.5, 4.3, 4.4 & 4.8)** :

- **Fonctionnement 100 % Local (Zéro Cloud obligatoire)** : Toutes les communications s'effectuent directement sur votre réseau local (LAN) en HTTPS chiffré entre Jeedom et votre Pont Philips Hue (`CLIP API v2` et flux `SSE /eventstream/clip/v2`) ainsi que votre éventuel boîtier Hue Play HDMI Sync Box (`/api/v1`). Aucune donnée d'éclairage, de présence ou d'état ne transite par un serveur externe.
- **Protection absolue des secrets et de `--apikey` (Zéro secret dans `ps aux`)** :
  - Les clés locales d'application Hue (`hue-application-key` / `clientkey`) et les jetons locaux Sync Box sont stockés exclusivement dans `data/profiles/bridges.json` protégé par des permissions strictes `0600` et un fichier `.htaccess` (`Require all denied`).
  - La clé API interne Jeedom et la configuration du démon sont transmises via `/tmp/jeedom/altHue/daemon_config.json` verrouillé en `0600` et supprimé à l'arrêt du démon (`@unlink`). Aucun secret n'apparaît jamais dans la liste des processus (`ps aux`) ni dans les journaux (logs).
- **Prérequis de sécurité réseau** : Attribuez un bail DHCP fixe (IP statique) à votre Pont Philips Hue (et à votre Hue Play HDMI Sync Box) sur votre routeur local et autorisez les flux HTTPS (port TCP `443`) entre Jeedom et le Pont Hue si vous utilisez des VLANs séparés.

---

## 5. Support & Documentation

- **Documentation complète :** [https://alt-erre.github.io/jeedom-docs/altHue/](https://alt-erre.github.io/jeedom-docs/altHue/)
- **Changelog :** [https://alt-erre.github.io/jeedom-docs/altHue/changelog](https://alt-erre.github.io/jeedom-docs/altHue/changelog)
- **Signaler un bug / Demander une évolution :** [GitHub Issues `jeedom-docs`](https://github.com/alt-erre/jeedom-docs/issues)
