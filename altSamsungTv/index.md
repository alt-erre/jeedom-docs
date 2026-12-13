# Plugin Jeedom - Alt Frame & Smart TV (Samsung) (`altSamsungTv`)

Plugin Jeedom permettant de piloter **100 % en local** les téléviseurs **Samsung Smart TV (Tizen 2016+)** et plus particulièrement la gamme **Samsung "The Frame" (2018 à 2025+, API Art Mode v1 & v2)**.

Conçu dans la même philosophie et la même architecture qu'`altCambridgeAudio`, il offre le choix entre deux modes de fonctionnement :
1. **Mode Local Direct (par défaut, sans démon)** : requêtes locales directes HTTP REST (`:8001`/`:8002`), UPnP RenderingControl (`:9197` pour la lecture et le réglage du volume exact `0` à `100 %` et l'état Muet) et transactions WebSocket à la demande en PHP natif - aucune dépendance ni démon requis pour le contrôle courant.
2. **Mode WebSocket Temps Réel (démon Python optionnel)** : maintien d'une connexion WebSocket persistante sur les canaux `samsung.remote.control` et `com.samsung.art-app` (`wss://<ip>:8002` ou `ws://<ip>:8001`) pour une remontée instantanée des changements d'état (Mode TV / Mode Art / Veille, œuvre affichée, vignette en direct, luminosité Art, température de couleur, diaporama, volume UPnP) et l'envoi instantané des commandes sans latence de poignée de main SSL.

---
### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Distinction native des 3 états The Frame (TV, Mode Art, Veille profonde)** : identification rigoureuse de la mise en veille réelle par rapport à l'affichage d'œuvres d'art sur les écrans Samsung The Frame (2018 à 2025+), évitant toute confusion dans vos scénarios domotiques.
- **Gestion complète de la Galerie d'Art The Frame** : téléversement direct de photos 4K personnelles avec sélection de passe-partout et teintes de bordure, réglage fin de la luminosité d'art (1-10), température de couleur (-5 à +5), minuteries de diaporama et capteur Art.
- **Pilotage des supports muraux motorisés auto-rotatifs (16:9 / 9:16)** : prise en charge native des fixations rotatives Samsung (`VG-ARAB22WMT` / `VG-ARAB43STD`) avec aperçu dynamique paysage/portrait sur le widget.
- **Plafonnement dynamique du volume sonore par mode (`volume_max` / `volume_max_set`)** : respect strict du standard audio `alt-erre`, bridant les actions de volume et écrêtant en temps réel les hausses manuelles (télécommande IR ou Spotify Connect).
- **Lancement direct des applications Tizen 100 % en local** : démarrage instantané de Netflix, Prime Video, YouTube, Disney+, Plex ou du navigateur Samsung en mode Kiosk plein écran sans passer par le cloud.

---

### 📸 Aperçu de l'Interface & des Fonctionnalités Clés

![Widget Dashboard Dark Glass Alt Frame & Smart TV (Samsung) : 3 états TV/Art/Veille, télécommande, plafond volume et Studio Galerie](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altSamsungTv/assets/altSamsungTv_market_01_widget_dashboard.png)
*Widget « Dark Glass » (ici thème Ambre) : pilotage des 3 états (TV / Mode Art / Veille), détection d'orientation Paysage/Portrait, télécommande complète, volume UPnP plafonné et Studio Galerie The Frame (téléversement 4K, renommage, suppression, passe-partout, luminosité, teinte et diaporama).*

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis réseau :**
  - Téléviseur Samsung et box Jeedom sur le même réseau local (ports TCP `8001`, `8002` WebSocket TLS, `9197` UPnP Volume et broadcast UDP Wake-on-LAN).
  - Autorisation unique de la connexion Jeedom à valider avec la télécommande sur l'écran du téléviseur lors du premier appairage.
- **Matériels physiquement testés et validés par l'auteur :**
  - **Samsung The Frame 75" (`QE75LS03A` - modèle 2021)**
  - **Samsung The Frame 55" (`TQ55LS03B` - dalle mate) équipé du support sur pied motorisé rotatif (`VG-ARAB43STD`)**
- **Autres téléviseurs & vidéoprojecteurs Samsung compatibles :**
  - Ensemble de la gamme **Samsung The Frame (2018 à 2025+, séries `LS03R`, `LS03T`, `LS03A`, `LS03B`, `LS03D`, `LS03F`)** et supports motorisés auto-rotatifs (`VG-ARAB22WMT` / `VG-ARAB43STD`).
  - Ensemble des téléviseurs **Samsung Smart TV sous Tizen OS (2016+ : QLED, Neo QLED, OLED, Crystal UHD, The Serif `LS01`, The Sero `LS05`, The Terrace `LST7`)** pour le contrôle TV, volume UPnP, sources, applications et télécommande.
  - Ensemble des **vidéoprojecteurs Samsung sous Tizen OS** : **Samsung The Premiere** (`SP-LSP7T`, `SP-LSP9T`, `SP-LPU7D`, `SP-LPU9D`) et **Samsung The Freestyle** (`SP-LSP3B`, `SP-LFF3C`), avec détection et pré-configuration automatiques.

---

## Fonctionnalités prises en charge

### 1. Gestion intelligente des 3 états Samsung "The Frame" & Wake-on-LAN
Contrairement à un téléviseur classique, un **Samsung The Frame** possède **3 états distincts** :
- **Mode TV (`tv`)** : Téléviseur allumé (diffusion TV / HDMI / Application).
- **Mode Art (`art`)** : Dalle en mode galerie d'art affichant une œuvre ou photo encadrée.
- **Veille profonde (`standby`)** : Écran totalement éteint.

Le plugin gère nativement ces 3 états :
- **`On`** : Réveille la TV par **Wake-on-LAN** (paquet magique UDP sur l'adresse MAC auto-détectée) et bascule automatiquement du **Mode Art** vers le **Mode TV**.
- **`Off`** : Comportement configurable par équipement :
  - Soit basculer en **Mode Art** (tableau),
  - Soit forcer l'**extinction complète de l'écran** (`Veille profonde`).
- **`Veille profonde (Écran éteint)`** (`power_off_deep`) : Envoie un appui maintenu (`Hold 3,5 s` sur `KEY_POWER`) pour éteindre complètement un téléviseur The Frame même s'il est en Mode Art.
- **`Activer Mode Art`** (`art_mode_on`), **`Quitter Mode Art (Mode TV)`** (`art_mode_off`), **`Basculer Mode Art`** (`art_mode_toggle`).
- Commandes infos dédiées : `Etat` (binaire `0`/`1`), `Etat Mode Art` (binaire `0`/`1`), `Mode TV / Art / Veille` (`tv`, `art`, `standby`) et `Statut affichage` (`Mode TV`, `Mode Art`, `En veille`).

### 2. Réglages du Mode Art (The Frame)
- **Luminosité Mode Art** : info `Luminosité Mode Art` (`1` à `10`) + curseur `Réglage Luminosité Art` (`1` à `10`).
- **Température de couleur Art** : info `Température couleur Art` (`-5` à `+5`) + curseur `Réglage Température couleur Art` (`-5` à `+5`).
- **Diaporama / Rotation automatique** : info `Diaporama Mode Art (Etat)` + liste déroulante `Diaporama Mode Art` (`Désactivé`, `3 min`, `10 min`, `15 min`, `30 min`, `1 h`, `3 h`, `12 h`, `1 jour`).
- **Passe-partout (Matte)** : info `Passe-partout (Matte)` + liste déroulante `Changer Passe-partout` (`Aucun`, `Moderne Abricot`, `Moderne Polaire`, `Moderne Blanc Chaud`, `Caisse Américaine Polaire`, `Flexible`, `Panoramique`, etc.).
- **Orientation de l'écran & Support motorisé (*Auto-Rotating*)** :
  - Commandes info `Orientation (Code)` (`landscape` / `portrait`) et `Orientation (Libellé)` (`Paysage` / `Portrait`) mises à jour automatiquement, avec adaptation dynamique du cadre d'aperçu du widget entre le format horizontal **`16:9`** et le format vertical **`9:16`**.
  - Commande action `Pivoter l'écran (Support motorisé)` (`rotate_screen`) et bouton dédié (<i class="fas fa-sync"></i>) dans l'en-tête *Galerie The Frame* pour piloter les supports muraux et pieds motorisés Samsung (`VG-ARAB22WMT` / `VG-ARAB43STD`).

### 3. Galerie, Favoris, Nommage personnalisé & Téléversement d'images locales vers The Frame
- **Œuvre en cours & Aperçu en direct** : `ID Œuvre affichée` (`SAM-...`, `MY_F...`) et récupération automatique de la **vignette (`Vignette Œuvre`)** via le canal D2D de la TV pour l'afficher en direct dans le cadre passe-partout du widget Jeedom.
- **Nommage personnalisé (`✏️`) & Suppression d'une œuvre (`🗑️`)** :
  - **Renommer (`✏️`)** : cliquez sur le bouton **`✏️`** dans l'en-tête *Galerie* du widget Dashboard ou Mobile (ou renommez la commande `Œuvre : ...` dans l'onglet *Commandes*) pour attribuer un nom lisible (*La Nuit étoilée*, *Photo Vacances*, etc.) à la place des identifiants bruts `MY_F0018`.
  - **Supprimer de la TV (`🗑️`)** : cliquez sur le bouton corbeille **`🗑️`** dans l'en-tête *Galerie* du widget (Dashboard & Mobile) ou utilisez la commande action `Supprimer Œuvre (The Frame)` (`art_delete`) pour supprimer l'œuvre sélectionnée directement de la mémoire du téléviseur *The Frame* (`delete_image_list` / `delete_image`), retirer automatiquement sa commande Jeedom et basculer sur l'œuvre suivante disponible.
- **Navigation Galerie** : commandes `Œuvre précédente`, `Œuvre suivante`, `Afficher Œuvre (ID)`, `Renommer Œuvre`, `Supprimer Œuvre (The Frame)` et création dynamique d'une commande par œuvre découverte lors de la synchronisation.
- **Téléversement d'image depuis la galerie photo (Smartphone), un fichier local ou une URL** :
  - **Depuis le widget (Dashboard & Mobile)** : cliquez sur le bouton **`Photo`** (<i class="fas fa-upload"></i>) dans la section *Galerie The Frame* pour choisir une photo directement dans la **galerie de votre smartphone (iOS / Android)**, prendre une photo ou sélectionner un fichier sur votre ordinateur. Une barre d'aperçu permet de personnaliser le nom de l'œuvre avant l'envoi, avec conversion automatique 4K UHD, application du passe-partout sélectionné et affichage immédiat sur *The Frame*.
  - **Depuis un scénario ou la page équipement (`Envoyer image vers Mode Art`)** : permet d'envoyer n'importe quelle image **JPEG ou PNG** (chemin local `/var/www/...` ou URL `http(s)://...` telle qu'une capture de caméra IP, une carte météo ou une photo) directement vers le Mode Art de The Frame, avec attribution d'un nom personnalisé, application automatique du passe-partout choisi et affichage immédiat à l'écran !

### 4. Contrôle TV complet (Volume UPnP 0-100 %, Sources HDMI, Applications & Télécommande)
- **Volume exact & Sourdine** : lecture et réglage du volume de `0` à `100 %` (`Volume`, `Volume niveau`, `Volume +`, `Volume -`) et de la sourdine (`Etat Muet`, `Muet`, `Muet On`, `Muet Off`) via l'API locale **UPnP RenderingControl (`:9197`)** sans dépendre du Cloud SmartThings, complétés par les commandes **`Volume maximum`** (`volume_max`) et **`Volume maximum niveau`** (`volume_max_set`) pour définir un plafond de volume par mode de la maison (ex. *Nuit enfant*) avec abaissement automatique immédiat en cas de dépassement.
- **Sources HDMI & TV** : `Source : TV / TNT`, `Source : HDMI (Basculer / Cycle)`, `Source : Menu Sources` (ainsi que `HDMI 1` à `HDMI 4` pour les modèles Tizen compatibles ; sur **Samsung The Frame**, le firmware Tizen bloque les codes discrets `KEY_HDMI1..4` en local et utilise `KEY_HDMI` pour basculer entre les entrées HDMI actives).
- **Applications Smart TV Tizen** : lancement direct de `Netflix`, `YouTube`, `Prime Video`, `Disney+`, `Apple TV`, `Apple Music`, `CANAL+`, `Free TV` (ex-*OQEE by Free*), `Twitch`, `Spotify`, `Plex`, `Molotov`, `france.tv`, `TF1+`, `ARTE`, `Max`, `Internet Browser` (avec détection automatique de la variante d'identifiant Tizen 2016–2025+ installée sur la TV via API REST `/api/v2/applications/` et WebSocket `ed.apps.launch`).
- **Télécommande complète** : Pavé directionnel (`Haut`, `Bas`, `Gauche`, `Droite`, `OK / Entrer`, `Retour`, `Accueil Smart Hub`, `Quitter`, `Menu`, `Guide TV`, `Info`, `Mode Ambiant`), chaînes (`Chaîne +`, `Chaîne -`, `Chaîne précédente`, `Aller à la chaîne N°`), transport multimédia (`Play / Pause`, `Lecture`, `Pause`, `Stop`, `Précédent`, `Suivant`) et commande générique `Envoyer Touche (KEY_...)`.

---

## Configuration, Détection Automatique & Appairage

1. Activez le plugin **Alt Frame & Smart TV (Samsung)** dans Jeedom.
2. **Allumez votre téléviseur Samsung, votre écran The Frame ou votre vidéoprojecteur Samsung (*The Premiere* / *The Freestyle*)**, puis rendez-vous dans **Plugins → Multimédia → Alt Frame & Smart TV (Samsung)** :
   - Cliquez sur le bouton **« Scanner le réseau »** : le plugin détecte automatiquement tous les téléviseurs et vidéoprojecteurs Samsung présents sur votre réseau local (via SSDP, table ARP et balayage `/api/v2/`), identifie leur famille matérielle (**The Frame**, **Vidéoprojecteur Samsung** ou **Smart TV**), récupère leur **Adresse IP**, leur **Adresse MAC (Wake-on-LAN)**, leur **Modèle** et leur **UUID matériel**, et crée automatiquement les équipements correspondants !
   - *(Vous pouvez également créer un équipement manuellement via le bouton **« Ajouter »** en renseignant son adresse IP).*
3. Ouvrez la fiche de l'équipement, puis cliquez sur le bouton orange **« Appairer avec la TV »** en haut à droite :
   - Une notification apparaît sur l'écran de votre téléviseur ou vidéoprojecteur : sélectionnez **« Autoriser »** avec la télécommande Samsung.
   - Le **Jeton d'appairage (Token)** est automatiquement récupéré et enregistré dans Jeedom !

---

## Astuce : Afficher un Design Jeedom ou un Dashboard en plein écran dans le navigateur de la TV

Sur les téléviseurs Samsung Tizen récents (**modèles 2021 à 2025+**), Samsung a verrouillé pour des raisons de sécurité l'injection d'URL externe dynamique (`metaTag`) vers le navigateur intégré **Samsung Internet** (`org.tizen.browser`) : le navigateur ignore les URL passées à la volée sur le réseau local et s'ouvre uniquement sur sa **Page d'accueil**.

Pour afficher automatiquement un **Design Jeedom**, un mur de caméras ou un tableau de bord **100 % en plein écran (sans barre d'adresse ni onglets)** depuis le widget ou un scénario Jeedom :

1. **Sur le téléviseur Samsung**, ouvrez une première fois l'application **Internet** (*Samsung Internet*).
2. Ouvrez le **Menu** du navigateur (icône en haut à droite) → **Paramètres (Settings)** → onglet **Général** :
   - Dans **Page d'accueil (Homepage)**, sélectionnez *Personnalisée* et saisissez l'URL de votre Design Jeedom ou tableau de bord (ex. `https://...` ou `http://192.168.1.x/...`).
   - Activez l'option **« Masquer automatiquement la barre d'outils »** (*Auto-hide toolbar*).
3. **Dans Jeedom** (depuis le sélecteur **App → Internet Browser** du widget ou via la commande `App : Internet Browser` / `Ouvrir URL (Navigateur)` dans un scénario) :
   - Le plugin quitte automatiquement le *Mode Art* (si actif), lance **Samsung Internet** au premier plan sur votre page d'accueil, puis envoie automatiquement une impulsion `KEY_DOWN` après le chargement afin de faire descendre le focus dans la page et **replier immédiatement la barre d'URL et les onglets en plein écran**.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Toutes les commandes ci-dessous sont directement appelables dans les scénarios Jeedom sous la forme `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** (`info / binary`, `info / numeric`, `info / string`) : utilisables comme **déclencheurs** d'un scénario ou dans les conditions **`SI` / `TANT QUE`**.
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** :
  - `action / other` : exécution directe sans paramètre.
  - `action / slider` : accepte une valeur numérique via le paramètre **`#slider#`** (curseur ou expression de scénario).
  - `action / select` : accepte la clé ou l'option souhaitée dans la liste déroulante (**`#select#`**).
  - `action / message` : accepte les champs **`#title#`** (Titre, lorsqu'il est activé) et **`#message#`** (Message).

### 1. Commandes communes - Téléviseur Samsung Smart TV & Vidéoprojecteur Tizen

Disponibles sur l'ensemble des téléviseurs **Samsung Smart TV (Tizen 2016+ : QLED, Neo QLED, OLED, Crystal UHD, The Serif, The Sero, The Terrace)**, sur les modèles **Samsung The Frame** ainsi que sur les vidéoprojecteurs **Samsung The Premiere** et **The Freestyle** :

#### Alimentation, Veille & Diagnostic d'affichage

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Etat** | `power_state` | `info / binary` | `1` = téléviseur allumé en Mode TV (ou en Mode Art si l'option *Considérer le Mode Art comme allumé* est cochée), `0` = en veille / Mode Art. |
| **Mode TV / Art / Veille** | `tv_mode` | `info / string` | Code technique parmi les 3 états : `tv` (Mode TV), `art` (Mode Art sur The Frame) ou `standby` (Veille profonde). |
| **Statut affichage** | `tv_mode_label` | `info / string` | Libellé lisible de l'état courant (`Mode TV`, `Mode Art`, `En veille`). |
| **On** | `on` | `action / other` | Réveille le téléviseur par Wake-on-LAN (UDP MAC) et bascule en **Mode TV** (quitte le Mode Art si actif sur The Frame). |
| **Off** | `off` | `action / other` | Met en veille selon le comportement configuré sur l'équipement : passage en **Mode Art** (par défaut sur The Frame) ou **Veille profonde**. |
| **Basculer Alimentation** | `power_toggle` | `action / other` | Bascule l'alimentation (`Wake-on-LAN` si en veille, sinon envoi de `KEY_POWER`). |
| **Veille profonde (Écran éteint)** | `power_off_deep` | `action / other` | Force l'extinction complète de la dalle (appui maintenu `Hold` 3,5 s sur `KEY_POWER`, indispensable pour éteindre totalement un The Frame en fin de soirée). |
| **Réveil réseau (Wake-on-LAN)** | `wol` | `action / other` | Émet explicitement le paquet magique Wake-on-LAN vers l'adresse MAC du téléviseur. |
| **Rafraîchir** | `refresh` | `action / other` | Force l'interrogation immédiate de l'état REST, WebSocket et UPnP du téléviseur. |

#### Volume UPnP (0-100 %), Plafond Dynamique par Mode & Sourdine

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Volume** | `volume` | `info / numeric` | Niveau de volume exact remonté en local via UPnP RenderingControl (`0` à `100 %`). |
| **Volume niveau** | `volume_set` | `action / slider` | Règle le volume sonore (`#slider#` de `0` à `volume_max` `%`, bridé automatiquement au plafond actif). |
| **Volume +** | `volume_up` | `action / other` | Augmente le volume d'un cran (`KEY_VOLUP`), dans la limite de `volume_max`. |
| **Volume -** | `volume_down` | `action / other` | Diminue le volume d'un cran (`KEY_VOLDOWN`). |
| **Volume maximum** | `volume_max` | `info / numeric` | Plafond dynamique de volume actif (`0` à `100 %`, par défaut `100 %`). |
| **Volume maximum niveau** | `volume_max_set` | `action / slider` | Définit le plafond maximal autorisé (`#slider#` de `0` à `100 %`) pour un mode (*Nuit enfant*, *Soirée*) et abaisse immédiatement le son si le volume courant dépasse ce seuil. |
| **Etat Muet** | `mute_state` | `info / binary` | `1` = sourdine active (muet), `0` = son actif. |
| **Muet** | `mute` | `action / other` | Bascule la sourdine (`KEY_MUTE`). |
| **Muet On** | `mute_on` | `action / other` | Active explicitement la sourdine via UPnP (`DesiredMute = 1`, repli `KEY_MUTE`). |
| **Muet Off** | `mute_off` | `action / other` | Désactive explicitement la sourdine via UPnP (`DesiredMute = 0`, repli `KEY_MUTE`). |

#### Sources HDMI, Applications Smart TV Tizen & Navigateur Web

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Source / App active** | `input` | `info / string` | Nom convivial de la source ou de l'application active (ex. `TV / TNT`, `Netflix`, `Navigateur Web`). |
| **ID Source / App** | `input_id` | `info / string` | Identifiant technique de l'entrée ou de l'application Tizen active (ex. `HDMI`, `3201907018807`, `org.tizen.browser`). |
| **Source : TV / TNT** | `source_TV` | `action / other` | Bascule sur le tuner TV / TNT (`KEY_TV`) et quitte le Mode Art si nécessaire. |
| **Source : HDMI (Basculer / Cycle)** | `source_HDMI` | `action / other` | Bascule sur l'entrée HDMI active ou fait défiler les ports HDMI (`KEY_HDMI`, recommandé sur The Frame). |
| **Source : Menu Sources (À l'écran)** | `source_SOURCE` | `action / other` | Ouvre le bandeau de sélection des sources à l'écran (`KEY_SOURCE`). |
| **Source : HDMI 1** à **Source : HDMI 4** | `source_HDMI1` .. `source_HDMI4` | `action / other` | Sélection directe `KEY_HDMI1` à `KEY_HDMI4` sur les téléviseurs Tizen compatibles (repli automatique sur `KEY_HDMI` sur The Frame). |
| **App : `<Nom de l'application>`** | `app_<AppID>` | `action / other` | Lance directement l'application Tizen en local : `app_3201907018807` (*App : Netflix*), `app_111299001912` (*App : YouTube*), `app_3201910019365` (*App : Prime Video*), `app_3201901017640` (*App : Disney+*), `app_3201807016597` (*App : Apple TV*), `app_3201908019041` (*App : Apple Music*), `app_3201606009910` (*App : CANAL+*), `app_3202103023185` (*App : Free TV*), `app_3201611011210` (*App : Molotov*), `app_3202203026841` (*App : Twitch*), `app_3202103023232` (*App : france.tv*), `app_3202209028524` (*App : TF1+*), `app_3202011022316` (*App : ARTE*), `app_3202301029760` (*App : Max*), `app_3201606009684` (*App : Spotify*), `app_3201512006963` (*App : Plex*), `app_org_tizen_browser` (*App : Internet Browser*), plus toute application découverte lors de la synchronisation. |
| **Ouvrir URL (Navigateur)** | `open_url` | `action / message` | Ouvre le navigateur intégré Samsung Internet (`#message#` = URL `http(s)://...`, `#title#` = `fullscreen` par défaut pour replier la barre d'outils ou `normal`). |

#### Télécommande, Chaînes, Transport Multimédia & Support Motorisé Auto-Rotatif

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Haut** / **Bas** / **Gauche** / **Droite** | `nav_up` / `nav_down` / `nav_left` / `nav_right` | `action / other` | Flèches directionnelles du pavé D-Pad (`KEY_UP`, `KEY_DOWN`, `KEY_LEFT`, `KEY_RIGHT`). |
| **OK / Entrer** / **Retour** / **Quitter** | `nav_enter` / `nav_return` / `nav_exit` | `action / other` | Validation (`KEY_ENTER`), retour (`KEY_RETURN`) et fermeture d'application/menu (`KEY_EXIT`). |
| **Accueil (Smart Hub)** | `nav_home` | `action / other` | Ouvre l'écran d'accueil Tizen Smart Hub (`KEY_HOME`). |
| **Menu / Paramètres** / **Guide TV** / **Info** | `nav_menu` / `nav_guide` / `nav_info` | `action / other` | Accès rapide aux paramètres (`KEY_MENU`), au guide des programmes (`KEY_GUIDE`) et au bandeau d'information (`KEY_INFO`). |
| **Mode Ambiant** / **Menu Sources** | `nav_ambient` / `key_source` | `action / other` | Active le Mode Ambiant QLED (`KEY_AMBIENT`) ou affiche le sélecteur de sources (`KEY_SOURCE`). |
| **Chaîne +** / **Chaîne -** / **Chaîne précédente** | `ch_up` / `ch_down` / `ch_prev` | `action / other` | Changement de chaîne TNT (`KEY_CHUP`, `KEY_CHDOWN`, `KEY_PRECH`). |
| **Aller à la chaîne N°** | `ch_set` | `action / slider` | Compose automatiquement les chiffres d'une chaîne TV de `1` à `999` (`#slider#`) suivis de `KEY_ENTER`. |
| **Play / Pause** / **Lecture** / **Pause** / **Stop** | `play_pause` / `play` / `pause` / `stop` | `action / other` | Contrôle de lecture multimédia (`KEY_PLAY`, `KEY_PAUSE`, `KEY_STOP`). |
| **Précédent / Retour rapide** / **Suivant / Avance rapide** | `previous` / `next` | `action / other` | Retour rapide (`KEY_REWIND`) et avance rapide (`KEY_FF`). |
| **Envoyer Touche (KEY_...)** | `send_key` | `action / message` | Envoie un code touche Samsung ou une séquence séparée par des virgules dans `#message#` (ex. `KEY_MENU,KEY_DOWN,KEY_ENTER`, titre désactivé). |
| **Orientation (Code)** | `orientation` | `info / string` | Code d'orientation de la dalle : `landscape` (16:9) ou `portrait` (9:16). |
| **Orientation (Libellé)** | `orientation_label` | `info / string` | Libellé d'orientation : `Paysage` ou `Portrait`. |
| **Pivoter l'écran (Support motorisé)** | `rotate_screen` | `action / other` | Commande la rotation physique `16:9 ↔ 9:16` sur les supports muraux et pieds motorisés Samsung Auto-Rotating (`VG-ARAB22WMT` / `VG-ARAB43STD`) ou sur *The Sero*. |

### 2. Commandes spécifiques - Samsung The Frame (Mode Art & Galerie)

Ces commandes exploitent le canal local `com.samsung.art-app` propre aux téléviseurs **Samsung The Frame (séries `LS03R`, `LS03T`, `LS03A`, `LS03B`, `LS03D`, `LS03F`, 2018 à 2025+)** :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Etat Mode Art** | `art_mode_state` | `info / binary` | `1` = dalle actuellement en **Mode Art** (tableau affiché), `0` = en Mode TV ou en veille profonde. |
| **Activer Mode Art** | `art_mode_on` | `action / other` | Réveille le téléviseur si nécessaire et bascule l'écran en **Mode Art**. |
| **Quitter Mode Art (Mode TV)** | `art_mode_off` | `action / other` | Sort du Mode Art pour passer en **Mode TV**. |
| **Basculer Mode Art** | `art_mode_toggle` | `action / other` | Alterne entre **Mode Art** et **Mode TV**. |
| **Luminosité Mode Art** | `art_brightness` | `info / numeric` | Niveau courant de rétroéclairage du Mode Art (`1` à `10`). |
| **Réglage Luminosité Art** | `art_brightness_set` | `action / slider` | Ajuste la luminosité du tableau en Mode Art (`#slider#` de `1` à `10`). |
| **Température couleur Art** | `art_color_temp` | `info / numeric` | Teinte colorimétrique actuelle du Mode Art (`-5` plus froid à `+5` plus chaud). |
| **Réglage Température couleur Art** | `art_color_temp_set` | `action / slider` | Ajuste la chaleur du rendu papier en Mode Art (`#slider#` de `-5` à `5`). |
| **Diaporama Mode Art (Etat)** | `art_slideshow_state` | `info / string` | Intervalle de rotation actif (`off`, `3`, `10`, `15`, `30`, `60`, `180`, `720`, `1440`). |
| **Diaporama Mode Art** | `art_slideshow_set` | `action / select` | Règle la rotation automatique des œuvres (`#select#` : `off` = *Désactivé*, `3` = *3 minutes*, `10` = *10 minutes*, `15` = *15 minutes*, `30` = *30 minutes*, `60` = *1 heure*, `180` = *3 heures*, `720` = *12 heures*, `1440` = *1 jour*). |
| **ID Œuvre affichée** | `art_content_id` | `info / string` | Identifiant Samsung de l'œuvre actuellement exposée (ex. `MY_F0018`, `SAM-F0206`). |
| **Vignette Œuvre** | `art_thumbnail_url` | `info / string` | Chemin/URL locale de l'aperçu miniature extrait par canal D2D. |
| **Passe-partout (Matte)** | `art_matte_id` | `info / string` | Code du passe-partout encadrant l'œuvre courante (ex. `none`, `modern_apricot`, `shadowbox_polar`). |
| **Changer Passe-partout** | `art_matte_set` | `action / select` | Modifie l'encadrement de l'œuvre active (`#select#` : `none`, `modernthin_apricot`, `modernthin_polar`, `modernthin_warm`, `modern_apricot`, `modern_polar`, `modern_warm`, `modern_black`, `modern_redorange`, `modern_sand`, `modern_sage`, `modern_navy`, `modern_burgundy`, `modernwide_apricot`, `modernwide_polar`, `modernwide_warm`, `shadowbox_apricot`, `shadowbox_polar`, `shadowbox_warm`, `shadowbox_black`, `shadowbox_redorange`, `flexible_apricot`, `flexible_polar`, `flexible_warm`, `flexible_redorange`, `panoramic_warm`). |
| **Œuvre précédente** / **Œuvre suivante** | `art_prev` / `art_next` | `action / other` | Passe à l'œuvre précédente ou suivante du catalogue local synchronisé. |
| **Afficher Œuvre (ID)** | `art_select` | `action / message` | Expose immédiatement une œuvre précise en passant son identifiant dans `#message#` (ex. `MY-F0001` ou `SAM-F0206`, titre désactivé). |
| **Œuvre : `<Nom de l'œuvre>`** | `art_item_<ID>` | `action / other` | Commandes créées dynamiquement pour chaque photo/œuvre favorite découverte (ex. `art_item_MY_F0018`), permettant de changer de tableau en 1 clic dans un scénario. |
| **Envoyer image vers Mode Art** | `art_upload` | `action / message` | Téléverse une image JPEG/PNG vers *The Frame* et l'affiche immédiatement : `#message#` = chemin local (`/var/www/...`) ou URL `http(s)://...` (ex. snapshot caméra), `#title#` = style de passe-partout optionnel (ex. `modern_apricot` ou `none`). |
| **Renommer Œuvre** | `art_rename` | `action / message` | Attribue un nom personnalisé : `#title#` = ID de l'œuvre (ou vide pour l'œuvre en cours), `#message#` = nouveau nom lisible. |
| **Supprimer Œuvre (The Frame)** | `art_delete` | `action / message` | Supprime une œuvre de la mémoire interne de *The Frame* (`#message#` = ID de l'œuvre ou vide pour l'œuvre active) et retire sa commande dynamique. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Galerie d'Art & Kiosk Domotique Interactif « The Frame »
- **Déclencheur** : Présence détectée dans le salon ou téléviseur en veille.
- **Action & Synergie** : Bascule en mode Art pour afficher une œuvre en harmonie avec les éclairages du salon, et ouverture en 1 clic du dashboard complet.
- **Plugins complémentaires associés** :
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : affichage 10-Foot UI plein écran.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : accord des teintes lumineuses avec l'œuvre.

### 2. Bascule Motorisée Paysage/Portrait pour Affiche & Musique
- **Déclencheur** : Lecture d'une playlist musicale haute fidélité.
- **Action & Synergie** : Rotation physique de l'écran en position verticale lors de la lecture musicale avec paroles et pochette haute résolution.
- **Plugins complémentaires associés** :
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : adaptation de l'interface en 9:16.
  - [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) & [Alt Audio (Cambridge)](https://alt-erre.github.io/jeedom-docs/altCambridgeAudio/) : source musicale active.

### 3. Incrustation Visiophone (PiP) sur Sonnette d'Entrée
- **Déclencheur** : Pression sur la sonnette extérieure.
- **Action & Synergie** : Réveil temporaire de l'écran pour afficher qui sonne à la porte d'entrée avec incrustation d'image.
- **Plugins complémentaires associés** :
  - [Alt Caméras & Sécurité (Arlo)](https://alt-erre.github.io/jeedom-docs/altArlo/) : flux vidéo de sonnette.
  - [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) : réduction temporaire du volume sonore.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 4.3 et 4.8) :

- **Fonctionnement 100 % local (Zéro Cloud SmartThings)** : L'ensemble des échanges (WebSocket TLS port `8002`, API REST locale `:8001`, contrôle du volume UPnP `:9197` et transfert d'images D2D vers le Mode Art) s'effectue directement sur votre réseau local entre votre box Jeedom et votre téléviseur Samsung. Aucune donnée personnelle ni image n'est envoyée vers un serveur externe.
- **Avis de confidentialité et protection du jeton d'appairage (`Token`)** :
  - Le jeton d'appairage (`token`) délivré par le téléviseur lors de votre autorisation sur l'écran TV est utilisé exclusivement pour authentifier les connexions WebSocket locales de Jeedom auprès de votre téléviseur.
  - Il est stocké uniquement en local dans votre base Jeedom et transmis au démon via un fichier temporaire aux permissions restreintes (`chmod 0600`, supprimé à l'arrêt du démon). Il est supprimé dès que l'équipement est retiré de Jeedom.
- **Mesures de sécurité réseau** :
  - Les connexions de contrôle et du Mode Art privilégient le canal chiffré **WebSocket TLS (`wss://<ip>:8002`)**.
  - Le démon interne écoute uniquement sur `127.0.0.1` (port `55090` par défaut) avec validation systématique de la clé API Jeedom. Ne redirigez jamais les ports `8001`, `8002` ou `9197` de votre téléviseur vers Internet.

---

## Auteur & Licence

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Copyright** : © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Samsung Electronics).
- **Licence** : Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.
