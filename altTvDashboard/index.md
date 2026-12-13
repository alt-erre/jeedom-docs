# Plugin Jeedom - Alt Dashboard & Kiosk TV (`altTvDashboard`)

Plugin Jeedom permettant de générer des **tableaux de bord plein écran « 10-Foot UI » et Galeries d'Art** ultra-esthétiques spécialement conçus pour les téléviseurs **Samsung "The Frame" (Paysage `16:9` & Portrait `9:16` sur support motorisé)**, les **Smart TV (Tizen, WebOS, Android TV)** et les écrans muraux, pilotables intégralement avec la **télécommande du téléviseur (D-Pad)**.

Conçu selon l'architecture **« Dark Glass »** signature `alt-erre`, il agrège automatiquement l'ensemble de vos pièces (Objets Jeedom), scénarios et équipements de l'écosystème **`alt*`** (`altHue`, `altTwinkly`, `altTydom`, `altArlo`, `altNuki`, `altSonos`, `altDenon`, `altCambridgeAudio`, `altAirMedia`, `altSamsungTv`, `altJvcProjector`, `altPronote`, `altEducartable`, `altSwitch`, `altPlaystation`, `altXbox`, `altRoborock`, `altSiemens`, `altBambuLab`) ainsi que les équipements standards Jeedom.

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Conception native 10-Foot UI 100 % pilotable à la télécommande TV** : navigation spatiale 2D avec anneau lumineux de focus haute visibilité (D-Pad `▲▼◀▶`), mode `Slider Lock` pour régler éclairages et volets sans souris ni pointeur virtuel.
- **Support exclusif Samsung The Frame en Paysage 16:9 et Portrait 9:16** : adaptation dynamique aux supports motorisés rotatifs avec rotation CSS plein écran et remapping directionnel automatique des touches de la télécommande.
- **Mode Galerie d'Art et Diaporama 4K immersif** : transformation du téléviseur de salon en tableau vivant esthétique avec horloge discrète et alertes contextuelles non-intrusives.
- **Hub d'agrégation universel prêt à l'emploi** : 9 vues thématiques intelligentes intégrant nativement l'ensemble de la suite `alt*` et les équipements Jeedom sans aucune ligne de code ni design complexe.

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12). Aucune dépendance externe ni démon requis.
- **Matériels d'affichage physiquement testés et validés par l'auteur :**
  - **Téléviseur Samsung The Frame 75" (`QE75LS03A`)** en format Paysage `16:9`.
  - **Téléviseur Samsung The Frame 55" (`TQ55LS03B`) équipé du support sur pied motorisé rotatif (`VG-ARAB43STD`)** en formats Paysage `16:9` et Portrait `9:16` avec rotation automatique.
  - **iPhone, iPad et navigateurs Desktop/Tablette**.
- **Autres écrans compatibles :**
  - Tout téléviseur **Smart TV** disposant d'un navigateur web HTML5 (Samsung Tizen, LG WebOS, Sony / Philips / TCL sous Android TV / Google TV, Fire TV), tablettes murales (iPad, Android) et smartphones (y compris écrans pliables double-volet).

---

## Fonctionnalités prises en charge

### 1. Navigation Spatiale 100 % Télécommande TV (D-Pad 10-Foot UI)
- **Moteur de navigation spatiale 2D (`SpatialNav`)** : déplacez-vous de tuile en tuile avec les flèches directionnelles **`▲` `▼` `◀` `▶`** de la télécommande de votre TV. La carte sélectionnée s'entoure d'un **anneau de focus lumineux haute visibilité** lisible à plus de 3 mètres.
- **Mode Réglage de Curseur au D-Pad (`Slider Lock`)** :
  - Sélectionnez la jauge d'une lampe (`altHue`/`altTwinkly`), d'un volet (`altTydom`), d'un thermostat ou d'un volume audio et appuyez sur **`OK`** : la jauge s'illumine en **Or Ambré**.
  - Utilisez **`◀` / `▶`** pour diminuer ou augmenter la valeur par pas, **`OK`** pour valider l'ordre auprès de Jeedom, ou **`Retour`** pour annuler.
- **Raccourcis télécommande natifs** :
  - **`OK / Entrer`** : Action directe (Allumer/Éteindre, Ouvrir/Fermer, Lancer scénario) ou ouverture des options détaillées.
  - **`Retour (Return / Back)`** : Fermer la modale / le plein écran caméra, quitter le mode Galerie ou revenir au menu principal.
  - **`Play / Pause (⏯)`** : Lecture / Pause directe sur l'enceinte `altSonos` ou l'amplificateur actif.
  - **`CH+ / CH-`** : Passer instantanément à la vue suivante ou précédente.

### 2. Adaptation Automatique TV (`10-Foot UI`), iPhone Duo Déplié / Tablette (`2-Foot Dual-Pane UI`) & iPhone Duo Replié / Mobile (`1-Foot UI`)
- **Architecture Multi-Posture intelligente (`data-posture="tv" | "duo" | "mobile"`)** :
  - **Mode Téléviseur (`10-Foot UI`, Paysage `16:9` & Portrait `9:16`)** :
    - **Paysage (`16:9`)** : En-tête panoramique (Horloge, Météo, Pilules de synthèse maison), barre de navigation latérale à gauche et grille Bento multi-colonnes à droite.
    - **Portrait (`9:16`)** : Disposition verticale type « Affiche / Totem d'Art » avec en-tête supérieur, barre d'onglets horizontale et grille verticale optimisée.
  - **Mode iPhone Duo Replié & Smartphone (`1-Foot UI` - `Right-Edge Thumb Rail`)** :
    - **Rail de Navigation Vertical Droit au Pouce (`62px`)** : la barre des 8 vues se loge verticalement sur le bord droit de l'écran (sous l'arc naturel du pouce), laissant 100 % de la hauteur verticale à gauche pour les cartes d'équipements.
    - **Action directe `1-Tap` & *Bottom Sheet*** : toucher l'**icône** d'une carte bascule immédiatement l'équipement (ON/OFF, Ouvrir/Fermer, Play/Pause), tandis que toucher le **corps de la carte** déploie un tiroir inférieur (*Bottom Sheet*) à portée du pouce.
  - **Mode iPhone Duo Déplié & Tablette (`2-Foot UI` - Double-Volet *Master-Detail* + Rail Droit)** :
    - **Grille symétrique *Hinge-Safe* à 2 Volets (`minmax(0, 1fr) minmax(0, 1fr) 68px`)** séparés par la gouttière de charnière `env(fold-width, 16px)` afin qu'aucune carte ne soit jamais coupée par le pli central.
    - **Volet Gauche (*Master*) + Volet Droit (*Inspecteur / Compagnon Permanent*) + Rail Droit au Pouce** : le rail de navigation reste sur la tranche droite comme sur l'écran replié ; toucher une carte sur le volet gauche affiche instantanément tous ses contrôles détaillés (ou Pronote/Educartable/Caméra) dans le volet droit sans superposer de modale, et déplier l'appareil transfère automatiquement toute *Bottom Sheet* ouverte vers le volet droit.
- **Rotation CSS `90°` forcée pour navigateur Tizen sur support motorisé (`VG-ARAB22WMT` / `VG-ARAB43STD`)** :
  - Lorsque votre téléviseur *The Frame* pivote physiquement en position verticale, si le navigateur intégré *Samsung Internet* conserve un tampon vidéo `1920×1080`, le mode **`Portrait Rotation -90° / +90° (Tizen)`** fait pivoter automatiquement toute l'interface plein écran en `9:16` **et remappe les 4 flèches `▲▼◀▶` de la télécommande** pour que la touche *Haut* monte toujours vers le haut du cadre !
  - Si un téléviseur `altSamsungTv` est associé à l'équipement, la bascule Paysage / Portrait suit automatiquement l'état du support motorisé et permet même de faire pivoter physiquement l'écran depuis l'onglet *Studio The Frame*.

### 3. Les 9 Vues Thématiques, Centre de Notifications & Filtres par Catégorie / Métier
1. **🏠 Accueil (Hub Maison)** : Horloge grand format, météo intérieure/extérieure, pilules de synthèse interactives (*Lumières allumées*, *Volets ouverts*, *Alarme/Serrures*, *Notifications*, *Devoirs*, *Consoles*), commandes générales rapides, lecteur multimédia actif et caméra principale.
2. **🚪 Par Pièce (Objets Jeedom)** : Filtrage par pièce avec température/humidité de la pièce et commandes groupées (*Éteindre la pièce*, *Ouvrir/Fermer les volets de la pièce*).
3. **🎛️ Par Catégorie / Métier (Classé par Pièce)** :
   - Filtres dédiés : **💡 Éclairages & Ambiances**, **🪟 Volets, BSO & Ouvrants**, **🌡️ Climat, Chauffage & Énergie**, **🛡️ Sécurité & Accès**, **🎵 Audio & TV**, **👨‍👩‍👧‍👦 Famille & Gaming**, **🤖 Robots, Café & Atelier 3D**.
   -Chaque catégorie dispose en tête d'une **barre d'actions maîtresses** (*Tout éteindre*, *Ambiance Soirée 35 %*, *Tout ouvrir*, *Mi-hauteur 50 %*, *Tout fermer*, *Tous en Confort / Éco*, *Pause générale*) et affiche les équipements classés par pièce/objet Jeedom.
4. **🛡️ Caméras & Sécurité (Mur CCTV)** : Grille `16:9` des caméras `altArlo` avec **zoom plein écran en 1 clic `OK`**, déclenchement de capture snapshot, projecteur/sirène, serrures `altNuki` et alarme `altTydom` Tyxal+ protégés par **clavier PIN D-Pad**.
5. **🎵 Audio, TV & Home-Cinéma** : Pilotage `altSonos`, `altCambridgeAudio`, `altDenon`, `altAirMedia`, `altSamsungTv`, `altJvcProjector` avec respect strict du plafond de volume dynamique (`volume_max`).
6. **👨‍👩‍👧‍👦 Famille, École & Gaming** : Emploi du temps, devoirs et cantine `altPronote` & `altEducartable` + jauges de temps d'écran `altSwitch`, `altPlaystation` et `altXbox` avec boutons rapides `+15 min`, `+30 min`, `Illimité` et `Bloquer`.
7. **✨ Scénarios & Modes** : Lancement direct des scénarios Jeedom classés par groupe.
8. **🔔 Centre de Notifications (Kiosk, Jeedom & Alertes en direct)** :
   - Agrège automatiquement **3 sources** : le **Centre de Messages natif de Jeedom (`message::all()`)** (avec affichage automatique d'un bandeau Toast flottant dès l'arrivée d'un nouveau message), l'**historique des notifications poussées au Kiosk** (`send_notification` depuis vos scénarios, avec aperçu photo caméra `arlo=<id>` si lié) et les **alertes en direct de la maison** (mouvement caméra `altArlo`, alarme `altTydom`, serrure `altNuki` déverrouillée, cours annulés ou devoirs du lendemain `altPronote`/`altEducartable`).
   - Filtres par source (*Toutes*, *Alertes Maison*, *Notifications Kiosk*, *Messages Jeedom*) et boutons d'acquittement unitaire ou global.
9. **🖼️ Studio The Frame & Personnalisation** : Changement d'œuvre *The Frame*, rotation du support motorisé, choix du **Passe-partout (*Matte*)** (*Aucun*, *Polaire*, *Blanc Chaud*, *Abricot*, *Sable*, *Sauge*, *Bleu Marine*, *Noir Galerie*), des **9 thèmes `alt-erre`**, et **activation/masquage direct des vues, pièces et widgets à la télécommande**.

### 4. Organisation automatique de la vue « 🏠 Accueil » (Hub Maison)
La vue **`🏠 Accueil`** est construite dynamiquement selon **6 blocs successifs**, de haut en bas, en ne prenant que parmi les équipements marqués comme **Visibles (`👁️`)** sur ce téléviseur :
1. **En-tête & Barre « Actions rapides de la maison »** :
   - **Tout en haut** : Horloge grand format, météo intérieure/extérieure (première sonde de température intérieure et extérieure détectée) et pilules de synthèse interactives (*Lumières allumées*, *Volets ouverts*, *État de l'alarme/serrures*, *Mode Télécommande D-Pad / Pointeur*, *Bascule Paysage/Portrait*).
   - **Barre d'actions rapides** : 5 boutons globaux (*Tout éteindre*, *Ambiance Soirée 35 %*, *Ouvrir tous les volets*, *Volets Mi-Hauteur 50 %*, *Fermer tous les volets*).
2. **Bandeau « Hero » (Média en cours + Caméra principale)** :
   - **À gauche (`active_media`)** : le premier équipement audio/vidéo (`altSonos`, `altDenon`, `altCambridgeAudio`, `altAirMedia`, `altSamsungTv`, `altJvcProjector`) actuellement **en cours de lecture (`is_playing = true`)**, ou à défaut le premier équipement multimédia **allumé (`is_on = true`)**.
   - **À droite (`cameras[0]`)** : la **première caméra `altArlo`** visible détectée.
3. **Section « ⭐ Mes Widgets Épinglés sur l'Accueil » *(Vos favoris)*** :
   - Affiche tous les widgets sur lesquels l'étoile **`⭐`** a été activée (depuis le Back-Office Jeedom ou via le bouton *« ⭐ Épingler sur l'Accueil »* dans la modale d'un équipement sur la TV). Si aucun widget n'est épinglé, cette section est masquée.
4. **Section « 🔥 Équipements actifs & Sécurité » *(jusqu'à 8 cartes)*** :
   - Sélectionne automatiquement les équipements demandant une attention immédiate : **lumières actuellement allumées** (`is_on = true`), **appareils ménagers / robots / imprimantes 3D en cycle** (`altRoborock`, `altSiemens`, `altBambuLab` avec `is_on = true`), ainsi que les **serrures `altNuki`**, l'**alarme `altTydom`** et le **SmartHub `altArlo`**.
5. **Section « 🎛️ Équipements de la maison » *(jusqu'à 12 cartes)*** :
   - Affiche les autres équipements visibles de la maison (volets, thermostats, lumières éteintes, etc.) qui ne figurent pas déjà dans la section *« Équipements actifs »*, afin que l'Accueil reste directement utilisable même lorsque tout est éteint.
6. **Section « 👨‍👩‍👧‍👦 Vie Scolaire & Temps d'écran » *(jusqu'à 6 cartes)*** :
   - Affiche les cartes **Pronote (`altPronote`)**, **Educartable (`altEducartable`)** et les consoles **Switch / PlayStation / Xbox (`altSwitch`, `altPlaystation`, `altXbox`)**.

### 5. Configuration des Widgets, Pièces, Vues, Favoris, Profil Utilisateur Jeedom & Code PIN par Téléviseur
Chaque équipement Kiosk TV dispose de sa propre sélection d'affichage (vous pouvez ainsi afficher tous les équipements sur le téléviseur du Salon et uniquement ceux d'une chambre ou de la cuisine sur un second écran) :
- **Association optionnelle à un Profil Utilisateur Jeedom (`Droits r / w`)** (*Onglet `Équipement & Affichage TV` → `Profil utilisateur Jeedom associé`*) :
  - L'**URL Kiosk dédiée à jeton (`token`) continue de fonctionner sans aucune saisie de mot de passe sur la TV**, mais le Kiosk répercute automatiquement côté serveur les droits Jeedom (*Réglages → Système → Utilisateurs → Droits*) de l'utilisateur sélectionné :
    - **`Aucun (n)`** : l'équipement ou le scénario est totalement invisible sur ce Kiosk.
    - **`Visualisation (r)` (ou profil *Visiteur*)** : la carte et la modale s'affichent en **Mode Lecture seule (`👁️ Lecture seule`)** avec toutes leurs informations en temps réel, mais sans aucun bouton d'action et avec blocage strict côté serveur dans `executeKioskCommand()`.
    - **`Action (w)`** : l'équipement ou le scénario est visible et pilotable normalement.
- **Depuis le Back-Office Jeedom** (*Onglet `🎛️ Widgets, Pièces & Scénarios visibles`*) :
  - Cochez/décochez les **onglets de navigation**, les **pièces (objets Jeedom)**, les **widgets** (`alt*` et génériques Jeedom, avec recherche et filtre par catégorie) et les **scénarios** à afficher.
  - Possibilité de forcer l'affichage sur la TV d'un équipement masqué sur le Dashboard web Jeedom, ou inversement de masquer un équipement spécifique.
  - Cliquez sur **`⭐ Accueil`** en face d'un équipement pour l'épingler dans la section **« Mes Widgets Épinglés sur l'Accueil »** en haut de la vue *Accueil*.
  - Cliquez sur **`🔒 PIN`** pour activer/désactiver la demande de code PIN à 4 chiffres sur un **équipement entier** ou un **scénario**, ou cliquez sur **`🔑 N`** pour déplier toutes les commandes d'action de l'équipement et choisir **commande par commande** lesquelles exigent le code PIN.
- **Directement sur le Téléviseur avec la télécommande** :
  - Ouvrez n'importe quelle carte avec **`OK`** puis utilisez les boutons **`⭐ Épingler sur l'Accueil`** ou **`🚫 Masquer ce widget`** situés en bas de la modale.
  - Rendez-vous dans la vue **`🖼️ Studio & Réglages`** du téléviseur pour afficher ou masquer à la volée n'importe quel onglet, pièce ou widget, ou protéger un scénario par code PIN.

### 6. Architecture de Widgets Kiosk à 2 Niveaux (Lots par Défaut & Widgets Spécialisés par Plugin)
Le Kiosk TV fonctionne selon une architecture **10-Foot UI** à deux niveaux :
1. **Niveau 1 - Widgets Kiosk par Défaut (par Lot / Catégorie)** :
   - Pour tout équipement Jeedom (plugin tiers, Virtuel, Zigbee, Z-Wave, MQTT, Fil Pilote…), `altTvDashboard` inspecte automatiquement **toutes les commandes visibles (`isVisible == 1`)** de l'équipement :
     - **`action / other`** → grands boutons d'action 10-Foot dans la modale (et aperçu sur la carte).
     - **`action / slider`** → jauge sur la carte et barre de paliers rapides (`-`, `+`, `0 % / 25 % / 50 % / 75 % / 100 %` ou `°C`) dans la modale.
     - **`action / select`** → rangées de puces sélectionnables à la télécommande générées depuis `listValue`.
     - **`action / color`** → palette de couleurs rapide.
     - **`info` visibles** → pastilles d'indicateurs sur la carte et grille **« Informations & Mesures »** dans la modale.
2. **Niveau 2 - Widgets Kiosk Spécialisés fournis par les Plugins (`getKioskWidgetData()`)** :
   - Tout plugin respectant la *Charte de Compatibilité Kiosk TV* peut implémenter la méthode publique `$eqLogic->getKioskWidgetData(array $kioskContext)` afin de fournir ses propres contrôles métier, indicateurs ou vues modales 10-Foot sur-mesure tout en bénéficiant nativement de la navigation télécommande D-Pad, du code PIN et des 9 thèmes *Dark Glass*.

### 7. Mode « Veille Galerie / Tableau d'Art » & Notifications Picture-in-Picture (PiP)
- **Mode Veille Galerie (Ambient Screensaver)** : après N minutes d'inactivité de la télécommande (ou sur appui du bouton *Galerie*), le dashboard laisse place à l'œuvre d'art en plein écran dans son passe-partout, accompagnée d'une horloge typographique fine, de la météo et du titre musical en écoute (avec *pixel-shift* anti-marquage). Un simple appui sur la télécommande réveille le dashboard.
- **Notifications Toast / Caméra PiP** : envoyez depuis n'importe quel scénario Jeedom une alerte visuelle sur l'écran de la TV (avec possibilité d'inclure l'aperçu d'une caméra `altArlo`, ex : `Mouvement portail | arlo=14 | level=alert`).

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Chaque équipement **Alt Dashboard & Kiosk TV** représente un profil d'écran indépendant (ex. *Kiosk Salon The Frame*, *Tablette Entrée*, *Écran Cuisine*). Ses commandes s'utilisent dans les scénarios Jeedom sous la forme `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** (`info / binary`, `info / numeric`, `info / string`) : utilisables comme **déclencheurs** ou dans les blocs conditionnels **`SI` / `TANT QUE`**.
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** (`action / other` sans paramètre, `action / slider` via `#slider#`, `action / select` via `#select#`, `action / message` via `#title#` et `#message#`).

### Équipement Écran Kiosk TV 10-Foot, Tablette & Galerie d'Art

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Rafraîchir** | `refresh` | `action / other` | Force le rafraîchissement immédiat du widget Dashboard et invalide le cache de données Kiosk. |
| **Afficher sur la TV** | `open_on_tv` | `action / other` | Réveille le téléviseur `altSamsungTv` lié (quitte le Mode Art si actif) et lance le navigateur Tizen en plein écran sur l'URL sécurisée à jeton de ce Kiosk. |
| **Pivoter l'écran TV (Support motorisé)** | `rotate_tv_mount` | `action / other` | Pilote la rotation physique `16:9 ↔ 9:16` du support mural/pied motorisé sur le téléviseur *The Frame* lié et synchronise l'orientation du Kiosk. |
| **Vue active** | `active_view` | `info / string` | Clé de la vue actuellement affichée sur l'écran Kiosk (`home`, `rooms`, `categories`, `security`, `media`, `family`, `scenarios`, `notifications`, `frame`, `ambient`). |
| **Changer de vue** | `set_view` | `action / select` | Bascule à distance l'écran Kiosk sur un onglet précis (`#select#` : `home` = *Accueil (Hub Maison)*, `rooms` = *Par Pièce (Objets)*, `categories` = *Par Catégorie / Métier*, `security` = *Caméras & Sécurité*, `media` = *Audio, TV & Cinéma*, `family` = *Famille, École & Gaming*, `scenarios` = *Scénarios & Modes*, `notifications` = *Centre de Notifications*, `frame` = *Studio The Frame*, `ambient` = *Mode Veille Galerie*). |
| **Catégorie active** | `active_category` | `info / string` | Filtre métier actif dans la vue *Par Catégorie* (`lights`, `shutters`, `climate`, `security`, `media`, `family`, `appliances`). |
| **Filtrer par catégorie** | `set_category` | `action / select` | Ouvre directement la vue *Par Catégorie / Métier* filtrée sur le domaine choisi (`#select#` : `lights` = *Éclairages & Ambiances*, `shutters` = *Volets, BSO & Ouvrants*, `climate` = *Climat, Chauffage & Énergie*, `security` = *Sécurité, Caméras & Accès*, `media` = *Audio, TV & Home-Cinéma*, `family` = *Famille, École & Gaming*, `appliances` = *Robots, Café & Atelier 3D*). |
| **Mode d'orientation** | `orientation_mode` | `info / string` | Posture d'affichage courante (`auto`, `duo`, `mobile_rail`, `landscape`, `portrait`, `portrait_ccw`, `portrait_cw`). |
| **Choisir l'orientation** | `set_orientation` | `action / select` | Force la posture ou la rotation CSS 90° pour support motorisé Tizen (`#select#` : `auto`, `duo`, `mobile_rail`, `landscape` = *TV Paysage 16:9*, `portrait` = *TV Portrait Natif 9:16*, `portrait_ccw` = *TV Portrait Rotation -90°*, `portrait_cw` = *TV Portrait Rotation +90°*). |
| **Basculer Paysage / Portrait** | `toggle_orientation` | `action / other` | Alterne instantanément l'interface entre le format `landscape` (`16:9`) et le format `portrait` (`9:16`). |
| **Mode Veille Galerie** | `ambient_state` | `info / binary` | `1` = écran Kiosk en **Mode Veille Galerie** (tableau d'art plein écran avec horloge fine et météo), `0` = tableau de bord interactif actif. |
| **Activer Veille Galerie** | `ambient_on` | `action / other` | Bascule le Kiosk en tableau d'art plein écran (*Ambient Screensaver* avec protection anti-marquage). |
| **Quitter Veille Galerie** | `ambient_off` | `action / other` | Réveille le Kiosk pour réafficher les tuiles de pilotage domotique. |
| **Basculer Veille Galerie** | `ambient_toggle` | `action / other` | Alterne entre le tableau de bord interactif et le Mode Veille Galerie. |
| **Passe-partout (Matte)** | `matte_style` | `info / string` | Style d'encadrement actif autour du Kiosk (`none`, `polar`, `warm`, `apricot`, `sand`, `sage`, `navy`, `burgundy`, `black`, `shadow_polar`). |
| **Changer Passe-partout** | `set_matte` | `action / select` | Applique à distance un encadrement galerie (`#select#` : `none` = *Aucun passe-partout (Plein écran)*, `polar` = *Fin Moderne - Polaire*, `warm` = *Fin Moderne - Blanc Chaud*, `apricot` = *Moderne - Abricot*, `sand` = *Moderne - Sable*, `sage` = *Moderne - Sauge*, `navy` = *Moderne - Bleu Marine*, `burgundy` = *Moderne - Bordeaux*, `black` = *Galerie - Noir Profond*, `shadow_polar` = *Caisse Américaine - Polaire*). |
| **Thème actif** | `theme_current` | `info / string` | Thème visuel actif parmi les 9 déclinaisons `alt-erre` (`black`, `white`, `blue`, `cyan`, `green`, `yellow`, `orange`, `red`, `purple`). |
| **Changer le thème** | `set_theme` | `action / select` | Bascule dynamiquement le thème du Kiosk (ex. `white` *Light Glass* en journée et `black` *Dark Glass* ou `yellow` *Ambre / Or* en soirée via `#select#`). |
| **Afficher Notification / Caméra PiP sur TV** | `send_notification` | `action / message` | Affiche un bandeau Toast ou une incrustation caméra Picture-in-Picture (20 s) sur l'écran TV et l'archive dans le Centre de Notifications : `#title#` = titre de l'alerte, `#message#` = texte suivi d'options facultatives séparées par `|` (`arlo=<id_eqLogic_altArlo>` pour incruster le flux snapshot d'une caméra Arlo, `level=info`, `success`, `warning` ou `alert`). Exemple : `Portail ouvert | arlo=14 | level=alert`. |
| **Masquer Notification TV** | `dismiss_notification` | `action / other` | Ferme immédiatement la notification Toast ou la vignette caméra PiP affichée à l'écran. |
| **Volume maximum** | `volume_max` | `info / numeric` | Plafond dynamique de volume actif sur l'écran Kiosk (`0` à `100 %`, par défaut `100 %`). |
| **Volume maximum niveau** | `volume_max_set` | `action / slider` | Ajuste le plafond maximal de volume (`#slider#` de `0` à `100 %`) et le répercute immédiatement sur le téléviseur `altSamsungTv` lié (avec abaissement instantané si le volume courant dépasse ce seuil). |

> **Note sur le verrouillage par code PIN et les œuvres d'arrière-plan :** Le code PIN à 4 chiffres protégeant les équipements sensibles (alarme, serrures, scénarios) se configure dans l'onglet *Équipement & Affichage TV* (stocké chiffré `HMAC-SHA256` en `0600`) pour n'exposer aucun secret en clair dans les scénarios. Lorsque le Kiosk est lié à un équipement `altSamsungTv`, le changement d'œuvre sur *The Frame* (`art_select` / `art_item_<ID>`) met également à jour la toile de fond du Mode Veille Galerie.

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Le Kiosk Centralisateur Ultime de l'Écosystème `alt-erre`
- **Déclencheur** : Affichage sur téléviseur de salon, écran mural ou The Frame.
- **Action & Synergie** : Regroupement unifié des 28 plugins partenaires dans une interface plein écran navigable à la télécommande TV :
  - Sécurité et accès : [Alt Caméras & Sécurité (Arlo)](https://alt-erre.github.io/jeedom-docs/altArlo/), [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/), [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/).
  - Ambiance et son : [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/), [Alt Éclairages & Effets LED (Twinkly)](https://alt-erre.github.io/jeedom-docs/altTwinkly/), [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/), [Alt AVR Control (Denon / Marantz)](https://alt-erre.github.io/jeedom-docs/altDenon/), [Alt Audio (Cambridge)](https://alt-erre.github.io/jeedom-docs/altCambridgeAudio/), [Alt Air Média](https://alt-erre.github.io/jeedom-docs/altAirMedia/).
  - Famille et scolarité : [Alt Vie Scolaire (Pronote)](https://alt-erre.github.io/jeedom-docs/altPronote/), [Alt Vie Scolaire (Educartable)](https://alt-erre.github.io/jeedom-docs/altEducartable/), [Alt Vie Sportive (SportEasy)](https://alt-erre.github.io/jeedom-docs/altSportEasy/).
  - Temps d'écran : [Alt Contrôle Parental (Nintendo Switch)](https://alt-erre.github.io/jeedom-docs/altSwitch/), [Alt Contrôle Parental (PlayStation)](https://alt-erre.github.io/jeedom-docs/altPlaystation/), [Alt Contrôle Parental (Xbox)](https://alt-erre.github.io/jeedom-docs/altXbox/).
  - Confort et robots : [Alt Robot Vacuum (Roborock)](https://alt-erre.github.io/jeedom-docs/altRoborock/), [Alt Café & Home Connect (Siemens)](https://alt-erre.github.io/jeedom-docs/altSiemens/), [Alt Print 3D (Bambu Lab)](https://alt-erre.github.io/jeedom-docs/altBambuLab/).
  - Mobilités et véhicule : [Alt Transports & Mobilités Urbaines](https://alt-erre.github.io/jeedom-docs/altTransit/), [Alt Électromobilité & Charge (Tesla)](https://alt-erre.github.io/jeedom-docs/altTesla/).
  - Supervision technique : [Alt Radar & Sécurité Réseau](https://alt-erre.github.io/jeedom-docs/altNetGuard/), [Alt Audit Ressources, eMMC & Santé Plugins](https://alt-erre.github.io/jeedom-docs/altSystemGuard/).

### 2. Mur CCTV & Clavier PIN de Sécurité au D-Pad
- **Déclencheur** : Alerte de sonnette ou vérification de sécurité périmétrique.
- **Action & Synergie** : Grille plein écran des caméras Arlo avec zoom immédiat et saisie du code alarme/serrure à la télécommande.
- **Plugins complémentaires associés** :
  - [Alt Caméras & Sécurité (Arlo)](https://alt-erre.github.io/jeedom-docs/altArlo/) : vidéosurveillance haute définition.
  - [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) & [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : pilotage sécurisé sous code PIN.

### 3. Mode Galerie d'Art Totem & Support Pivotant 9:16
- **Déclencheur** : Mise en veille d'inactivité ou rotation motorisée.
- **Action & Synergie** : Bascule en totem d'art portrait et fondu sonore musical automatique lors des périodes d'inactivité.
- **Plugins complémentaires associés** :
  - [Alt Frame & Smart TV (Samsung)](https://alt-erre.github.io/jeedom-docs/altSamsungTv/) : commande du mode Art et rotation du support mural.
  - [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) & [Alt AVR Control (Denon / Marantz)](https://alt-erre.github.io/jeedom-docs/altDenon/) : fondu sonore nocturne.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 4.3 et 4.8) :

- **Fonctionnement 100 % local (Zéro Cloud externe)** : Le tableau de bord Kiosk TV est servi directement par votre box Jeedom sur votre réseau local. Aucune donnée domotique, image ou statistique n'est transmise vers un serveur tiers.
- **Protection du Jeton Kiosk 256-bit & du Code PIN (`chmod 0600`)** :
  - Pour éviter la saisie fastidieuse d'un mot de passe Jeedom au clavier virtuel de la télécommande TV, chaque équipement génère un **jeton cryptographique 256-bit** révocable en 1 clic.
  - Ce jeton ainsi que l'empreinte hachée (`HMAC-SHA256`) du code PIN Kiosk sont stockés exclusivement dans `plugins/altTvDashboard/data/profiles/kiosk_<id>.json` avec des permissions restreintes **`0600`** et protégés contre tout accès HTTP direct par `.htaccess` (`Require all denied`).
  - La clé API interne Jeedom (`apikey`) n'est jamais exposée dans l'URL, ni dans le code HTML/JS envoyé au téléviseur, ni dans les logs.
- **Passerelle Média Sécurisée (`mediaProxy.php`)** : Les captures des caméras `altArlo` et les vignettes personnelles du Mode Art `altSamsungTv` sont diffusées via un proxy interne vérifiant systématiquement le jeton Kiosk ou la session Jeedom active.

---

## Auteur & Licence

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Copyright** : © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Samsung Electronics).
- **Licence** : Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.
