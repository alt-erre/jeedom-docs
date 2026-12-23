# Plugin Alt Diffusion, Sons & Multiroom (AirPlay) (`altAirCast`) pour Jeedom

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés (`Copyright (c) 2026 Aurélien Léovant`)

## Présentation

**Alt Diffusion, Sons & Multiroom (AirPlay)** (`altAirCast`) transforme votre box Jeedom en véritable **studio de diffusion audio multi-enceintes** compatible avec l'ensemble des enceintes et amplificateurs **AirPlay 1 (RAOP)** et **AirPlay 2 (Multiroom)** du marché (HomePod, HomePod mini, Apple TV, Denon/Marantz HEOS, Sonos, Cambridge Audio, Bose, Freebox, bornes AirPort Express et récepteurs tiers).

Contrairement aux plugins de télécommande unitaire, `altAirCast` modélise chaque équipement Jeedom comme une **Zone / Groupe de diffusion** (ex. *« Rez-de-chaussée »*, *« Toute la maison »*, *« Chambres enfants »*, *« Salon & Terrasse »*) dans laquelle vous cochez librement les enceintes cibles.

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Diffusion AirPlay 1 & AirPlay 2 multiroom nativement synchronisée** : prise en charge matérielle directe du groupement multi-enceintes (`AirPlay 2`) et diffusion parallèle fluide (`AirPlay 1 RAOP`) avec abstraction par Zones et ajustement individuel du volume sonore par enceinte (`-30 %` à `+30 %`).
- **Annonces vocales TTS haute clarté avec pré-silence d'amorçage (350 ms)** : assemblage audio en mémoire vive combinant silence d'éveil d'amplificateur, jingle d'introduction au choix et voix TTS pour éliminer toute coupure de la première syllabe.
- **Soundboard locale de 26 sons auto-synthétisés (zéro poids sauvegarde)** : pack domotique et fun généré localement en Python pur sans clé API ni dépendance cloud, complété par un explorateur de bruitages courts CC0 en ligne.
- **Annuaire mondial de webradios avec pré-tamponnage anti-gigue** : flux Icecast/HLS pré-bufferisés (64 Ko) et transcodage universel évitant les micro-coupures de lecture.
- **Protection acoustique active (`volume_max` / `volume_max_set`)** : plafonnement dynamique du volume sonore par mode (Jour / Nuit) avec abaissement automatique en cas de dépassement manuel.

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis réseau & système :**
  - Box Jeedom et récepteurs audio sur le même réseau local (LAN / VLAN avec diffusion mDNS `UDP 5353` autorisée pour la découverte automatique, ou saisie directe par adresse IP fixe).
  - Dépendances installées automatiquement dans un environnement isolé `resources/venv` (`pyatv`, `aiohttp`, `gTTS`) ainsi que les paquets système `avahi-utils` et `ffmpeg`.
- **Matériels physiquement testés et validés par l'auteur :**
  - **Apple :** **2 × Apple TV 4K**, **HomePod (1re génération)**, **HomePod mini (1re génération)**.
  - **Amplificateurs & TV AirPlay :** **Denon AVC-X8500HA**, **Cambridge Audio Evo 150**, **Sonos Amp**, téléviseurs **Samsung The Frame 75" (`QE75LS03A`) & 55" (`TQ55LS03B`)**.
- **Autres équipements compatibles (protocole standard AirPlay 1 RAOP / AirPlay 2) :**
  - Ensemble des HomePod (Gen 1/2/mini), Apple TV (HD/4K), enceintes Sonos compatibles AirPlay 2 (One, Era, Arc, Beam, Five, Move, Roam, SYMFONISK), amplificateurs Denon/Marantz HEOS, Cambridge Audio StreamMagic, Bose, Freebox et bornes AirPort Express.

---

## Installation & Premier démarrage

1. **Activation & Dépendances** :
   - Activez le plugin dans **Plugins -> Gestion des plugins -> Alt Diffusion, Sons & Multiroom (AirPlay)**.
   - Lancez l'installation des dépendances (environnement isolé `resources/venv` avec `pyatv`, `aiohttp`, `gTTS`, plus `avahi-utils` et `ffmpeg` pour le décodage universel des Webradios). L'installation tourne en priorité basse (`nice`/`ionice`) afin de ne jamais ralentir votre box Jeedom.
   - Une fois les dépendances au vert, vérifiez que le **Démon** est démarré (`OK`).
2. **Génération automatique des 26 sons embarqués (1re installation, mise à jour ou restauration)** :
   - Pour garder des mises à jour quasi instantanées (`~150 Ko`) et alléger vos sauvegardes quotidiennes Jeedom de `~4,4 Mo`, les 26 fichiers `.wav` du pack embarqué ne sont pas stockés dans l'archive du plugin ni dans les backups (`data/sounds/builtin` est exclu, tandis que vos propres sons importés dans `data/sounds/custom` sont **intégralement sauvegardés**).
   - Lors de l'installation des dépendances, en tâche de fond non bloquante à chaque démarrage du démon (après l'ouverture immédiate du socket) ou à la demande lors d'une lecture / pré-écoute après restauration de sauvegarde, le synthétiseur intégré (`resources/sound_synth.py`, 100 % bibliothèque standard Python hors-ligne, protégé par verrou atomique `flock`) vérifie individuellement les 26 fichiers et **recrée automatiquement en moins d'une seconde uniquement les sons absents ou altérés**, sans jamais ralentir l'affichage des widgets ni les mises à jour du plugin.
3. **Découverte et appairage des enceintes** :
   - Ouvrez **Plugins -> Multimédia -> Alt Diffusion, Sons & Multiroom (AirPlay)** puis cliquez sur **Scanner les enceintes AirPlay** (ou importez en 1 clic celles déjà connues d'`altAirMedia`).
   - Pour les équipements exigeant un code PIN (Apple TV ou HomePod configuré avec contrôle d'accès restreint), lancez l'assistant d'appairage directement sur la carte de l'enceinte. Sur un HomePod / HomePod mini standard, vérifiez dans l'application **Maison (Home)** d'Apple (*Réglages du domicile -> Haut-parleurs et téléviseurs*) que l'accès est réglé sur *« Toutes les personnes sur le même réseau »* (ou saisissez le mot de passe/PIN configuré).
4. **Création de votre première Zone** :
   - Cliquez sur **Ajouter une Zone**, cochez une ou plusieurs enceintes dans l'onglet **Zone & Enceintes Cibles**, choisissez les sons épinglés en boutons rapides sur le widget et sauvegardez.

---

## Fonctionnalités principales

### 1. Découverte automatique et différenciation AirPlay 1 vs AirPlay 2
- **Scan mDNS en 1 clic** de tous les récepteurs audio du réseau local (et ajout manuel par IP possible).
- **Détection automatique des capacités protocolaires** :
  - **Badge `AirPlay 1 (RAOP)`** : diffusion directe de sons, annonces TTS, fichiers locaux et webradios (flux parallèles multi-enceintes pilotés par Jeedom).
  - **Badge `AirPlay 2 (Multiroom)`** : supporte en plus le **groupement matériel synchronisé AirPlay 2** (`add_output_devices` / `remove_output_devices`) et l'identification des **Sources Maîtres Apple Music** (HomePod / Apple TV).
- **Import en 1 clic (lecture seule)** des enceintes et clés d'appairage déjà configurées dans `altAirMedia`.
- **Offset de volume par enceinte (`-30 %` à `+30 %`)** pour équilibrer la puissance sonore entre différentes pièces d'une même Zone.

### 2. Soundboard « Fun » & Explorateur de Bruitages Courts Libres (Sans clé API)
- **Pack « Studio, Domotique & Fun » de 26 sons pré-embarqués hors-ligne** (auto-synthétisés localement en WAV 44.1 kHz 16-bit, création originale `CC0`, auto-réparés s'il en manque un) :
  - **Jingles d'annonce & Domotique** : *Carillon Gare (4 notes)*, *Jingle Interphone Doux*, *Sonnette Domotique Cristalline*, *Carillon Aéroport (3 notes)*, *Ding-Dong Porte*, *Gong Zen Tibétain*, *Double Clochette Douce*, *Réveil Aube Douce (Harpe)*.
  - **Soundboard Fun** : *Ba-Dum-Tss (Blague)*, *Trombone Triste (Wah-Wah)*, *Fanfare Triomphale*, *Level Up Arcade 8-bit*, *Pièce Bonus Rétro*, *Game Over Rétro*, *Roulement de Tambour*, *Klaxon de Stade (Airhorn)*, *Tir Laser Sci-Fi*, *Décompte 3-2-1 Go !*.
  - **Alertes & Sécurité** : *Sirène Bitonale*, *Alerte Urgence / Intrusion*, *Fin de Minuterie / Cuisine*.
  - **Ambiances & Relaxation** : *Carillon Éolien Doux*, *Souffle Apaisant (Bruit Doux)*, *Pluie Douce sur Feuillage*, *Ressac d'Océan Apaisant*, *Bruit Brun Profond (Cocooning)*.
- **Explorateur intégré de bruitages courts CC0 en ligne (100 % sans clé API)** :
  - Catalogue dédié 100 % effets sonores CC0 (`SFXMint`) complété par des sons courts filtrés (`<= 25 s`, MP3 natif, exclusion totale des prononciations vocales de dictionnaire Wiktionary / Lingua Libre), avec **traduction automatique Français -> Anglais** des mots-clés (*sonnette*, *chien*, *applaudissements*, *rires*, *klaxon*, *sirène*, *gong*, *orage*, *arcade*...), pré-écoute dans le navigateur (compatible Safari macOS/iOS, Chrome, Firefox, Edge) et **import + classement automatique par catégorie en 1 clic** dans votre Soundboard locale.
- **Import local** de vos propres fichiers `.mp3`, `.wav`, `.ogg`, `.flac` (conservés dans `data/sounds/custom/` et inclus dans les sauvegardes Jeedom).
- **Épinglage personnalisé des boutons rapides sur le Widget par Zone** :
  - Chaque Zone permet de choisir quels sons (embarqués ou importés) sont affichés sous forme de boutons d'accès direct sur son Widget Dashboard et Mobile (depuis l'onglet *Zone & Enceintes Cibles* ou via le bouton d'épinglage dans l'onglet *Soundboard*). Tous les autres sons restent accessibles dans le sélecteur déroulant classé par catégories.

### 3. Moteur d'Annonces Vocales (TTS) avec Jingle d'Intro & Anti-Coupure AirPlay
- **Assemblage automatique en RAM (`/tmp/jeedom/altAirCast`)** :
  - Concatène à la volée : **`[Silence d'amorçage 350 ms] + [Jingle d'introduction] + [Message vocal TTS]`** en un seul flux WAV continu afin qu'aucune première syllabe ne soit jamais coupée par le réveil d'un amplificateur AirPlay.
- **Surcharge dynamique dans les scénarios Jeedom** :
  - Dans la commande `Dire (Annonce TTS)`, le champ *Titre* permet de surcharger le volume et/ou le jingle à la volée (ex. `60|chime_airport` ou `40|none`).

### 4. Annuaire mondial de Webradios (`Radio-Browser` sans clé API) & Pont Apple Music
- **Bouquet de 10 Webradios préconfigurées** (*Fun Radio*, *FIP*, *France Inter*, *franceinfo:*, *RTL2*, *Nostalgie*, *NRJ*, *Radio Nova*, *TSF Jazz*, *SomaFM Groove Salad*) avec pré-tamponnage anti-coupure de `64 Ko`, alignement de trames Icecast et transcodage universel `ffmpeg` (MP3, AAC/AAC+, HLS `.m3u8`, OGG, FLAC, playlists `.m3u`/`.pls`).
- **Recherche mondiale en direct** via l'API ouverte `Radio-Browser` (sans clé API) pour pré-écouter et ajouter n'importe quelle station aux favoris.
- **Pont Multiroom AirPlay 2 & Apple Music** : permet de grouper matériellement toutes les enceintes AirPlay 2 d'une Zone autour d'un HomePod ou d'une Apple TV maître pour y propager Apple Music en synchronisation matérielle.

### 5. Réveils Multi-Zones, Briefing Matinal TTS & Fade-In Progressif
- **Réveils programmables multiples par Zone** (ex. *Semaine 07:00*, *Mercredi 08:00*, *Week-end 09:00*) avec sélection des jours de la semaine (`Lun` à `Dim`).
- **5 séquences de réveil au choix** :
  - **Briefing Matinal TTS + Webradio** : joue un jingle doux suivi d'un message vocal dynamique (`#heure#`, `#jour#`, `#zone#`), puis enchaîne automatiquement sur votre Webradio favorite.
  - **Webradio seule**, **Son / Carillon Soundboard**, **Briefing TTS seul**, ou **Apple Music (Multiroom AirPlay 2)**.
- **Montée progressive du volume (Fade-in)** réglable de `0` à `600 secondes` (toujours plafonnée par `volume_max`).
- **Fonctions `Snooze (+9 min)` et `Extinction automatique`** au bout de X minutes (ex. arrêt automatique de la radio après `45 min`), pilotables directement sur le Widget Dashboard/Mobile et par scénarios Jeedom (`alarm_enable`, `alarm_disable`, `alarm_toggle`, `alarm_set_time`, `alarm_set_temp`, `alarm_clear_temp`, `alarm_trigger_now`, `alarm_snooze`, `alarm_stop`).
- **Modification permanente ou temporaire / datée par scénario Jeedom** :
  - `Régler heure du réveil` (`alarm_set_time`) modifie l'heure permanente du réveil (ou accepte le préfixe `temp` / une date pour un décalage ponctuel).
  - `Programmer réveil temporaire ou daté` (`alarm_set_temp`) permet de décaler uniquement le prochain réveil (`06:15`, `demain 08:30`, `2026-12-25 09:00`) ou de sauter le prochain réveil (`skip` un jour férié) puis revient automatiquement à l'horaire habituel une fois déclenché.

### 6. Plafond de Volume Dynamique par Mode (`volume_max` / `volume_max_set`)
- Chaque Zone intègre les commandes standardisées `Volume maximum` (`volume_max`) et `Volume maximum niveau` (`volume_max_set`) ainsi qu'un sélecteur rapide sur le widget (`Max 10%` à `Max 70%` par pas de 5 % + `Max 100%`) pour brider automatiquement les annonces et diffusions la nuit.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans vos scénarios Jeedom, chaque commande s'appelle via la syntaxe `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** : utilisables comme **déclencheurs** d'un scénario ou dans les expressions conditionnelles **`SI`** (ex. `#[Maison][Zone Rez-de-chaussée][En diffusion]# == 1`).
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** avec leurs paramètres éventuels : curseur numérique (`#slider#`), liste déroulante (`#select#`) ou couple `#title#` / `#message#`.
- **Bridage acoustique par mode (Jour / Nuit)** : appelez `#[Objet][Zone][Volume maximum niveau]#` (`volume_max_set`, masquée par défaut sur la tuile mais disponible dans le sélecteur de scénario) pour abaisser le plafond à `25` la nuit et le remonter à `100` le matin. Toute diffusion en cours dépassant le nouveau plafond est immédiatement abaissée.

Dans `altAirCast`, chaque équipement représente une **Zone de diffusion Multiroom** regroupant une ou plusieurs enceintes **AirPlay 1 (`RAOP`)** et/ou **AirPlay 2**.

### 1. Zone de Diffusion Multiroom & Enceintes AirPlay - État, Volume & Plafond Dynamique

Ces commandes sont créées sur **toutes les Zones** (qu'elles ciblent une enceinte AirPlay 1 unique ou un groupe multi-pièces AirPlay 1 / AirPlay 2) :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Statut** | `status` | `info / string` | État textuel de la Zone (au repos, diffusion en cours, annonce TTS, réveil actif). |
| **En diffusion** | `is_playing` | `info / binary` | `1` lorsqu'un flux audio, une annonce TTS ou un son est en cours de diffusion sur la Zone, `0` à l'arrêt. |
| **Titre en cours** | `current_title` | `info / string` | Libellé du média diffusé (nom de la station Webradio, titre du son Soundboard, texte TTS ou URL). |
| **Source en cours** | `current_source` | `info / string` | Type de source active sur la Zone (`radio`, `sound`, `tts`, `url`, `alarm`, `apple_music`, ou vide à l'arrêt). |
| **Enceintes actives** | `active_speakers` | `info / string` | Liste des noms des enceintes AirPlay rattachées à cette Zone (séparés par des virgules). |
| **Capacités AirPlay Zone** | `airplay_capabilities` | `info / string` | Résumé protocolaire détecté sur la Zone (`AirPlay 1 (RAOP)`, `AirPlay 2 (Multiroom)`, présence d'une source maître). |
| **Volume** | `volume` | `info / numeric` | Volume maître actuel de la Zone en `%` (`0` à `100 %`, avant application des offsets individuels `-30 %` à `+30 %` par enceinte). |
| **Volume maximum** | `volume_max` | `info / numeric` | Plafond dynamique de volume actif sur la Zone en `%` (`0` à `100 %`, initialisé à `100`, masqué par défaut). |
| **Volume niveau** | `volume_set` | `action / slider` | Règle le volume de la Zone (`#slider#` de `0` à `100`, automatiquement plafonné à `volume_max`). |
| **Volume maximum niveau** | `volume_max_set` | `action / slider` | Modifie le plafond dynamique (`#slider#` de `0` à `100`, masquée par défaut). Abaisse immédiatement le volume actif s'il dépasse ce seuil. |
| **Volume +** | `volume_up` | `action / other` | Augmente le volume de la Zone par pas de `+5 %` (sans jamais dépasser `volume_max`). |
| **Volume -** | `volume_down` | `action / other` | Diminue le volume de la Zone par pas de `-5 %` (jusqu'à `0 %`). |
| **Stop** | `stop` | `action / other` | Coupe immédiatement toute diffusion audio en cours sur l'ensemble des enceintes de la Zone. |
| **Rafraîchir** | `refresh` | `action / other` | Recalcule les capacités AirPlay de la Zone et recharge la configuration auprès du démon. |

### 2. Annonces Vocales TTS, Soundboard (Snapshot & Restore) & Webradios

Disponibles sur **toutes les Zones** (compatibles AirPlay 1 `RAOP` et AirPlay 2), avec reprise automatique après jingle/TTS lorsque l'option de reprise est activée sur la Zone :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Dire (Annonce TTS)** | `tts_say` | `action / message` | `#message#` : texte vocal à prononcer (assemblé avec pré-silence `350 ms` + jingle). `#title#` (optionnel) : surcharge à la volée du volume et/ou de l'ID du jingle d'intro (ex. `60`, `chime_airport`, `60\|chime_intercom` ou `40\|none`, plafonné à `volume_max`). |
| **Jouer un son (Soundboard)** | `play_sound` | `action / select` | `#select#` : identifiant du son embarqué (ex. `chime_sncf`, `chime_airport`, `chime_crystal_door`, `fun_rimshot`, `alert_siren`, `ambient_gentle_rain`...) ou d'un son personnalisé importé dans la Soundboard. |
| **Écouter une Webradio** | `play_radio` | `action / select` | `#select#` : identifiant d'une station du catalogue favori (ex. `radio_fip`, `radio_franceinter`, `radio_franceinfo`, `radio_funradio`, `radio_rtl2`, `radio_nostalgie`... ; relance la dernière station écoutée si omis). |
| **Diffuser URL ou Fichier** | `play_url` | `action / message` | `#message#` : URL HTTP/HTTPS d'un flux audio (`MP3`, `AAC`, `HLS .m3u8`, `OGG`, `FLAC`) ou chemin local d'un fichier audio. `#title#` (optionnel) : titre affiché sur le widget pendant la lecture. |

### 3. Groupement Matériel Multiroom AirPlay 2 & Pont Apple Music

Ces actions exploitent le groupement natif des récepteurs **AirPlay 2** présents dans la Zone (et un HomePod ou une Apple TV désigné comme source maître pour Apple Music) :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Activer Multiroom AirPlay 2** | `airplay2_group_sync` | `action / other` | Regroupe matériellement toutes les enceintes AirPlay 2 de la Zone autour de l'équipement maître AirPlay 2. |
| **Dissocier Multiroom AirPlay 2** | `airplay2_ungroup` | `action / other` | Détache les enceintes secondaires AirPlay 2 de la Zone pour leur rendre leur indépendance. |
| **Lancer Apple Music sur la Zone** | `play_apple_music` | `action / message` | Groupe les enceintes AirPlay 2 de la Zone et lance Apple Music sur le HomePod / Apple TV maître (`#message#` optionnel : URL/identifiant média ou `com.apple.TVMusic` par défaut). |

### 4. Réveils Musicaux Multi-Zones, Briefing Matinal & Extinction Automatique

Chaque Zone dispose de son propre moteur de réveils programmables (avec fondu progressif `fade-in`, briefing TTS, webradio/carillon et arrêt automatique après X minutes) pilotable par scénario :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Réveil actif** | `alarm_enabled` | `info / binary` | `1` si au moins un réveil programmé est activé sur la Zone, `0` sinon. |
| **Surcharge réveil temporaire active** | `alarm_is_temp` | `info / binary` | `1` lorsqu'un décalage ponctuel ou un saut (`skip`) est actif pour la prochaine échéance, `0` en horaire normal. |
| **Heure du réveil** | `alarm_time` | `info / string` | Horaire de référence configuré sur le réveil principal (format `HH:MM`). |
| **Prochain réveil** | `alarm_next` | `info / string` | Libellé lisible de la prochaine occurrence calculée (jour et heure effectifs en tenant compte d'une éventuelle surcharge temporaire). |
| **État du réveil** | `alarm_state` | `info / string` | Statut courant du moteur de réveil (`idle`, `ringing`, `snoozed`, `stopped`). |
| **Activer le réveil** | `alarm_enable` | `action / other` | Active le réveil principal de la Zone. |
| **Désactiver le réveil** | `alarm_disable` | `action / other` | Désactive le réveil principal de la Zone. |
| **Basculer le réveil** | `alarm_toggle` | `action / other` | Inverse l'état actif/inactif du réveil principal. |
| **Régler heure du réveil** | `alarm_set_time` | `action / message` | Modifie l'horaire permanent du réveil (`#message#` : `07:00` ou `#2 08:30` pour cibler le réveil N°2 ; accepte aussi le mot-clé `temp` pour une surcharge unique). |
| **Programmer réveil temporaire ou daté** | `alarm_set_temp` | `action / message` | Décale ou saute uniquement la prochaine échéance puis restaure automatiquement l'horaire habituel (`#message#` : `06:15`, `demain 08:30`, `2026-12-25 09:00`, ou `skip` / `sauter` un jour férié). |
| **Annuler réveil temporaire** | `alarm_clear_temp` | `action / other` | Efface toute surcharge temporaire ou date ponctuelle et rétablit immédiatement la programmation hebdomadaire normale. |
| **Tester le réveil maintenant** | `alarm_trigger_now` | `action / other` | Déclenche immédiatement la séquence complète du réveil principal (fade-in, jingle/TTS/radio et minuterie d'extinction automatique). |
| **Snooze Réveil (+9 min)** | `alarm_snooze` | `action / other` | Interrompt la sonnerie du réveil en cours et la reprogramme automatiquement `9 minutes` plus tard. |
| **Arrêter le réveil** | `alarm_stop` | `action / other` | Coupe définitivement le réveil en cours de diffusion (ou annule un Snooze en attente). |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Réveil Matinal Enchanteur & Briefing Info-Trafic
- **Déclencheur** : Alarme programmée du réveil matinal en semaine ou week-end.
- **Action & Synergie** : Déclenchement de l'alarme multi-zone en fondu progressif (`fade-in` 120s) avec le carillon doux *Réveil Aube Douce*, diffusion TTS des horaires d'école et du prochain bus, puis bascule sur votre webradio favorite.
- **Plugins complémentaires associés** :
  - [Alt Vie Scolaire (Pronote)](https://alt-erre.github.io/jeedom-docs/altPronote/) & [Alt Transports & Mobilités Urbaines](https://alt-erre.github.io/jeedom-docs/altTransit/) : fourniture des données de briefing matinal.
  - [Alt Café & Home Connect (Siemens)](https://alt-erre.github.io/jeedom-docs/altSiemens/) : lancement automatique du préchauffage café au lever.
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : ouverture progressive des volets roulants à 30 %.

### 2. Carillon d'Entrée & Dissuasion Sécurité Périmétrique
- **Déclencheur** : Pression sur la sonnette d'entrée ou détection suspecte la nuit.
- **Action & Synergie** : Diffusion du jingle *Sonnette Domotique Cristalline* sur détection sonnette, ou de la *Sirène Bitonale* à 100 % sur la terrasse en cas d'intrusion nocturne confirmée par alarme.
- **Plugins complémentaires associés** :
  - [Alt Caméras & Sécurité (Arlo)](https://alt-erre.github.io/jeedom-docs/altArlo/) : détection de mouvement et flux de sonnette vidéo.
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : état d'armement de l'alarme Tyxal+.
  - [Alt Téléphonie, MMS & Portail GSM](https://alt-erre.github.io/jeedom-docs/altCellular/) : envoi d'un MMS d'alerte avec photo de l'intrus.

### 3. Couvre-Feu & Plafonnement Acoustique Nocturne
- **Déclencheur** : Horaire de coucher ou passage en mode nuit (21h30).
- **Action & Synergie** : Abaissement automatique du volume à 20 % (`volume_max_set`) pour sanctuariser le sommeil des enfants, couplé à l'extinction des consoles de jeux.
- **Plugins complémentaires associés** :
  - [Alt Contrôle Parental (Nintendo Switch)](https://alt-erre.github.io/jeedom-docs/altSwitch/), [Alt Contrôle Parental (PlayStation)](https://alt-erre.github.io/jeedom-docs/altPlaystation/), [Alt Contrôle Parental (Xbox)](https://alt-erre.github.io/jeedom-docs/altXbox/) : mise en veille coordonnée des consoles.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : passage en veilleuse ambrée apaisante.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 4.3 et 4.8) :

- **Diffusion locale sur votre réseau (LAN)** : Toutes les diffusions audio (`RAOP` / `AirPlay` / `Companion`), la synthèse des 26 sons embarqués (`resources/sound_synth.py`) et la synthèse vocale locale s'effectuent directement sur votre réseau local entre votre box Jeedom et vos enceintes.
- **Services externes optionnels (sans clé API ni transmission de données personnelles)** :
  - Aucune requête Internet n'est émise automatiquement en tâche de fond lorsque le plugin est au repos.
  - Uniquement sur action explicite de l'utilisateur (ou scénario configuré), le plugin peut interroger en HTTPS : les catalogues publics `CC0` / Domaine Public `api.lotsofsounds.com` (Lots of Sounds), `archive.org` (Internet Archive) et `commons.wikimedia.org` (Wikimedia Commons) pour la recherche et l'import de bruitages courts, l'annuaire ouvert `api.radio-browser.info` (recherche de Webradios), les flux audio des stations Webradios choisies, ainsi que `translate.google.com` (`gTTS`) uniquement si la synthèse vocale de secours en ligne est utilisée.
  - Aucun secret Jeedom (`apikey`), jeton d'appairage AirPlay/Companion, identifiant personnel ni inventaire d'équipements locaux n'est jamais transmis à ces services tiers.
  - Le point d'entrée de pré-écoute navigateur (`core/php/jeeAltAirCastPreview.php`) exige une session Jeedom authentifiée (`isConnect()`), bloque toute cible réseau privée/locale/loopback IPv4 et IPv6 (anti-SSRF à chaque redirection), applique une liste blanche stricte `Content-Type: audio/*` (`CSP sandbox` + `nosniff`) et utilise un micro-cache RAM éphémère (`/tmp/jeedom/altAirCast/preview_cache`, droits `0600`, plafonné à `1,8 Mo` et purgé à l'arrêt).
- **Protection stricte des secrets et clés d'appairage (Zéro secret dans `ps aux`)** :
  - La clé API interne Jeedom ainsi que les éventuels jetons d'appairage AirPlay/Companion ne sont jamais passés en argument de ligne de commande (`ps aux`).
  - Ils sont encapsulés dans `/tmp/jeedom/altAirCast/daemon_config.json` avec des permissions strictes `0600` et supprimés à l'arrêt du démon.
  - L'inventaire des enceintes (`data/speakers/inventory.json`) est protégé par un fichier `.htaccess` (`Require all denied`), des droits `0600` et une écriture atomique POSIX anti-corruption.
- **Prérequis réseau** :
  - Le démon écoute exclusivement sur l'interface locale `127.0.0.1` (port dédié `55105`).
  - Vos enceintes AirPlay 1 / AirPlay 2 doivent être joignables sur votre réseau local (avec Multicast/mDNS `UDP 5353` autorisé pour la découverte automatique).
- **Sobriété matérielle (Jeedom Luna / ARM)** :
  - Démon mono-processus `asyncio` sans polling périodique (`0,00 % CPU` au repos), chargement paresseux de `pyatv` à la première diffusion, mutualisation d'un flux HTTP/transcodage unique en entrée avec rétro-pression mémoire (`512 Ko` max par enceinte active), cache TTS en RAM `tmpfs` strictement borné (`max 6 fichiers` et `< 2 Mo`, purgé à l'arrêt), exclusion de `resources/venv` et `data/sounds/builtin` des sauvegardes Jeedom, et historisation désactivée par défaut sur toutes les commandes volatiles pour préserver la mémoire flash eMMC.

---

## Auteur & Licence

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Copyright** : © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Apple Inc.).
- **Licence** : Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)).
