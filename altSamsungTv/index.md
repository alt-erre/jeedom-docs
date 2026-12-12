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
