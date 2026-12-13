# Plugin altAirMedia (`altAirMedia`) pour Jeedom

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés (`Copyright (c) 2026 Aurélien Léovant`)

## Présentation

**altAirMedia** est un plugin Jeedom conçu de zéro pour le pilotage local des **Apple TV** (HD, 4K toutes générations, Apple TV 3) et des **HomePod** (Original, Mini, 2e génération).

Il a été spécialement pensé pour offrir **une empreinte mémoire minimale (~35 Mo de RAM fixe)** et **zéro surcharge CPU/Swap**, y compris sur les box domotiques aux ressources contraintes comme la **Jeedom Luna**, l'Atlas ou les Raspberry Pi.

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Protocole moderne Companion & Compatibilité tvOS 15 à 18+** : communication push temps réel native prenant en charge l'ensemble des générations d'Apple TV (HD, 4K) et de HomePod (Mini, Original, Gen 2).
- **Démon Python asynchrone ultra-léger (~35 Mo de RAM)** : conception mono-processus sans environnement tiers lourd ni sous-processus superflus, assurant un retour d'état instantané (< 50 ms) avec zéro surcharge CPU/Swap sur Jeedom Luna.
- **Lancement direct des applications tvOS** : ouverture instantanée des applications de streaming et médias par commande directe ou scénario.
- **Traitement des jaquettes haute résolution 100 % en RAM** : téléchargement et mise en cache volatile dans `tmpfs` garantissant zéro écriture inutile sur la mémoire flash eMMC.
- **Plafonnement dynamique du volume (`volume_max_set`)** : protection acoustique active à 3 niveaux (widget, commandes, surveillance continue) avec abaissement automatique en cas de dépassement.

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis réseau :**
  - Box Jeedom et équipements Apple sur le même réseau local (LAN / VLAN avec flux Multicast/mDNS `UDP 5353` autorisé pour la découverte, ou connexion directe par adresse IP fixe).
  - Sur HomePod / HomePod mini, vérifier dans l'application *Maison (Home)* (*Réglages du domicile → Haut-parleurs et téléviseurs*) que l'accès est réglé sur *« Toutes les personnes sur le même réseau »*.
- **Matériels physiquement testés et validés par l'auteur :**
  - **2 × Apple TV 4K**
  - **HomePod (1re génération)**
  - **HomePod mini (1re génération)**
- **Autres équipements compatibles (protocoles locaux Companion / MRP / AirPlay) :**
  - **Apple TV** : Apple TV 4K (1re, 2e et 3e générations), Apple TV HD (4e gén.), Apple TV 3.
  - **HomePod** : HomePod (1re et 2e générations), HomePod mini.

---

## Points forts techniques

- **Démon 100 % Python `asyncio` mono-processus (`altairmediad.py`)** :
  - **Zéro Node.js** : suppression complète de Node.js et des centaines de paquets `npm`.
  - **Zéro sous-processus CLI** : un seul processus Python gère l'ensemble des Apple TV et HomePod via une connexion unique par appareil (au lieu de lancer 2 processus Python par équipement).
  - **Listeners temps réel natifs** (`PushListener`, `PowerListener`, `AudioListener`, `DeviceListener`) avec **dédoublonnage et anti-rebond (throttling)** intégrés pour ne jamais saturer Apache/PHP.
  - **Téléchargement asynchrone des pochettes (Artworks) en mémoire** : plus aucun `sleep()` bloquant côté PHP ni écritures temporaires répétées sur la mémoire eMMC.
  - **Reconnexion intelligente avec *backoff* exponentiel** (`5s` à `60s`) et connexion directe par IP sans tempête de scans mDNS.
- **Appairage interactif intégré à Jeedom** :
  - Appairage **AirPlay** et **Companion** directement depuis l'interface web Jeedom (affichage et saisie du code PIN dans une modale dédiée, sans besoin de terminal SSH).
  - Possibilité de saisir/coller manuellement des clés existantes ou d'**importer en 1 clic** ses équipements et clés depuis une configuration antérieure.
- **Double mode de Widget au choix par équipement** :
  - **Widget Télécommande / Lecteur dédié** (en CSS moderne léger : télécommande Apple TV avec D-Pad, lancement d'applications, pochette d'album, volume avec **plafonnement dynamique par mode `Volume maximum` / `Volume maximum niveau`** et abaissement automatique en cas de dépassement, ou lecteur HomePod avec thèmes de couleur).
  - **Widget standard Jeedom Core v4**.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans vos scénarios Jeedom, chaque commande s'appelle via la syntaxe `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** : utilisables comme **déclencheurs** d'un scénario ou dans les conditions **`SI`** (ex. `#[Salon][Apple TV 4K][Hors Veille]# == 1 && #[Salon][Apple TV 4K][App Active]# == "Netflix"`).
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** avec leurs paramètres éventuels : curseur (`#slider#`), liste déroulante (`#select#`) ou champ `#title#` / `#message#`.
- **Bridage acoustique par mode (Jour / Nuit)** : appelez `#[Objet][Équipement][Volume maximum niveau]#` (`volume_max_set`, masquée par défaut) dans vos scénarios de mode *Nuit* (ex. `#slider# = 25`) et *Jour* (`#slider# = 100`). Si le volume courant du HomePod ou de l'Apple TV dépasse le nouveau plafond, il est immédiatement abaissé et toute hausse manuelle ultérieure est écrêtée en temps réel.

Le jeu de commandes créées par `altAirMedia` s'adapte automatiquement au **type d'appareil** sélectionné sur l'équipement (`Apple TV` sous tvOS vs `HomePod` / enceinte AirPlay).

### 1. Commandes Communes : Apple TV, HomePod & Enceintes AirPlay

Ces commandes sont disponibles sur **tous les équipements** (`Apple TV` comme `HomePod`) :

#### État de lecture & Métadonnées multimédias

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Statut** | `play_human` | `info / string` | État lisible en français : `Inactif`, `Lecture en cours`, `En pause`, `Stoppé`, `Chargement en cours`, `Avance rapide`, `Recul rapide`, `Aucun Media`. |
| **Lecture en cours** | `play_state` | `info / binary` | `1` lorsqu'un flux audio ou vidéo est en cours de lecture (`playing`), `0` en pause ou à l'arrêt. |
| **Titre** | `title` | `info / string` | Titre du morceau, de l'épisode ou du programme en cours. |
| **Artiste** | `artist` | `info / string` | Artiste, chaîne ou créateur du média en cours. |
| **Album** | `album` | `info / string` | Nom de l'album ou de la série en cours. |
| **Genre** | `genre` | `info / string` | Genre musical ou catégorie du contenu lu. |
| **Type Media** | `media_type` | `info / string` | Nature du flux actif (`Music`, `Video`, `TV`, `Unknown`). |
| **Position** | `position` | `info / string` | Progression temporelle courante / durée totale du média. |
| **App Active** | `app` | `info / string` | Nom de l'application ou de la source active (ex. `Netflix`, `myCANAL`, `YouTube`, `Musique`). |
| **ID App Active** | `app_id` | `info / string` | Identifiant bundle tvOS de l'application au premier plan (ex. `com.netflix.Netflix`, masquée par défaut). |
| **URL Artwork** | `artwork_url` | `info / string` | URL locale de la jaquette haute résolution mise en cache RAM (masquée par défaut). |
| **Hash** | `hash` | `info / string` | Empreinte unique du média en cours permettant de détecter un changement de piste (masquée par défaut). |
| **Rafraîchir** | `refresh` | `action / other` | Force une synchronisation immédiate de l'état auprès du démon Python. |

#### Contrôles de transport, Répétition & Aléatoire

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Bouton Lecture** | `play` | `action / other` | Lance ou reprend la lecture. |
| **Bouton Pause** | `pause` | `action / other` | Met la lecture en pause. |
| **Lecture / Pause** | `play_pause` | `action / other` | Bascule entre lecture et pause. |
| **Bouton Stop** | `stop` | `action / other` | Arrête la lecture du média en cours. |
| **Bouton Précédent** | `previous` | `action / other` | Revient à la piste ou au chapitre précédent. |
| **Bouton Suivant** | `next` | `action / other` | Passe à la piste ou à l'épisode suivant. |
| **Reculer 15s** | `skip_backward` | `action / other` | Effectue un saut arrière de `15 secondes` dans le flux en cours. |
| **Avancer 15s** | `skip_forward` | `action / other` | Effectue un saut avant de `15 secondes` dans le flux en cours. |
| **Répétition Humain** | `repeat` | `info / string` | Mode de répétition affiché en français (`Désactivé`, `Piste`, `Tout`). |
| **Répétition** | `repeat_state` | `info / string` | Code brut du mode de répétition (masquée par défaut). |
| **Bouton Répétition OFF** | `set_repeat_off` | `action / other` | Désactive la répétition. |
| **Bouton Répétition Piste** | `set_repeat_track` | `action / other` | Répète en boucle la piste actuelle. |
| **Bouton Répétition Tout** | `set_repeat_all` | `action / other` | Répète l'ensemble de la liste de lecture ou de l'album. |
| **Aléatoire Humain** | `shuffle` | `info / string` | État lisible de la lecture aléatoire. |
| **Aléatoire** | `shuffle_state` | `info / string` | Code brut de l'état aléatoire (masquée par défaut). |
| **Bouton Aléatoire ON** | `set_shuffle_on` | `action / other` | Active la lecture aléatoire. |
| **Bouton Aléatoire OFF** | `set_shuffle_off` | `action / other` | Désactive la lecture aléatoire. |

#### Volume, Plafond Dynamique, Sorties Multiroom AirPlay 2 & Macros

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Info Volume** | `volume` | `info / numeric` | Niveau de volume actuel de l'appareil en `%` (`0` à `100 %`). |
| **Volume maximum** | `volume_max` | `info / numeric` | Plafond dynamique de volume actif en `%` (`0` à `100 %`, initialisé à `100`, masquée par défaut). |
| **Variateur Volume** | `set_volume` | `action / slider` | Règle le volume sonore (`#slider#` de `0` à `100`, automatiquement bridé à `volume_max`). |
| **Volume maximum niveau** | `volume_max_set` | `action / slider` | Règle le plafond dynamique (`#slider#` de `0` à `100`, masquée par défaut) et abaisse immédiatement le volume actif s'il dépasse ce seuil. |
| **Bouton Volume +** | `volume_up` | `action / other` | Monte le volume d'un cran (bloqué dès que `volume_max` est atteint ; sur Apple TV sans contrôle de volume natif, peut relayer une commande externe configurée). |
| **Bouton Volume -** | `volume_down` | `action / other` | Baisse le volume d'un cran. |
| **Enceintes groupées** | `output_devices` | `info / string` | Noms des récepteurs AirPlay 2 actuellement associés en sortie audio. |
| **Nombre sorties audio** | `output_devices_count` | `info / numeric` | Nombre de sorties audio AirPlay 2 actives (masquée par défaut). |
| **Ajouter enceinte AirPlay 2** | `add_output_device` | `action / select` | `#select#` : ajoute un autre équipement `altAirMedia` du foyer en sortie Multiroom AirPlay 2 (masquée par défaut). |
| **Retirer enceinte AirPlay 2** | `remove_output_device` | `action / select` | `#select#` : retire une enceinte secondaire du groupe AirPlay 2 actif (masquée par défaut). |
| **Définir sorties AirPlay 2** | `set_output_devices` | `action / message` | `#title#` (ou `#message#`) : définit explicitement la liste des sorties AirPlay 2 cibles séparées par des virgules, ex. `Salon, Cuisine` (masquée par défaut). |
| **Commande Personnalisée** | `chain` | `action / message` | `#title#` (ou `#message#`) : exécute une séquence macro d'actions séparées par `\|` avec pauses en millisecondes, ex. `top_menu\|delay=1000\|down\|select` (masquée par défaut). |

### 2. Commandes Exclusives aux Récepteurs Apple TV (tvOS)

Ces commandes sont créées uniquement lorsque le type d'appareil est configuré sur **`Apple TV`** (absentes sur un `HomePod`) :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Hors Veille** | `power_state` | `info / binary` | `1` lorsque l'Apple TV est allumée, `0` lorsqu'elle est en veille. |
| **Bouton On** | `turn_on` | `action / other` | Réveille l'Apple TV (et allume le téléviseur / amplificateur associé si HDMI-CEC est actif). |
| **Bouton Off** | `turn_off` | `action / other` | Met l'Apple TV en veille. |
| **Basculer Alimentation** | `power_toggle` | `action / other` | Alterne entre l'état allumé et la mise en veille (masquée par défaut). |
| **Bouton Haut** | `up` | `action / other` | Déplacement vers le haut dans l'interface tvOS (pavé directionnel). |
| **Bouton Bas** | `down` | `action / other` | Déplacement vers le bas dans l'interface tvOS. |
| **Bouton Gauche** | `left` | `action / other` | Déplacement vers la gauche dans l'interface tvOS. |
| **Bouton Droit** | `right` | `action / other` | Déplacement vers la droite dans l'interface tvOS. |
| **Bouton Sélection** | `select` | `action / other` | Valide l'élément sélectionné (clic central Siri Remote). |
| **Bouton Menu** | `menu` | `action / other` | Retour à l'écran précédent (`Menu` / `Back`). |
| **Bouton Home** | `top_menu` | `action / other` | Retour direct à l'écran d'accueil principal tvOS (bouton TV / Home). |
| **Centre de contrôle** | `control_center` | `action / other` | Ouvre le Centre de contrôle tvOS (profils utilisateurs, sorties AirPlay, écouteurs, masquée par défaut). |
| **Économiseur d'écran** | `screensaver` | `action / other` | Lance immédiatement l'économiseur d'écran Aerial tvOS (masquée par défaut). |
| **Bouton Chaîne Haut** | `channel_up` | `action / other` | Zapping chaîne suivante dans les applications TV en direct compatibles (`myCANAL`, `Molotov`, `Oqee`..., masquée par défaut). |
| **Bouton Chaîne Bas** | `channel_down` | `action / other` | Zapping chaîne précédente dans les applications TV en direct compatibles (masquée par défaut). |
| **MàJ Liste App** | `app_list` | `action / other` | Interroge l'Apple TV via le protocole `Companion` pour actualiser la liste déroulante des applications installées. |
| **Lancer App** | `launch_app` | `action / select` | `#select#` : ouvre directement une application installée sur l'Apple TV (peuplée automatiquement par identifiant bundle tvOS \| nom de l'application). |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Soirée Cinéma Grand Spectacle 4K
- **Déclencheur** : Sortie de veille de l'Apple TV ou lancement d'une application de streaming.
- **Action & Synergie** : Bascule automatique de l'amplificateur en Dolby Atmos, abaissement des volets roulants et extinction feutrée des éclairages du salon.
- **Plugins complémentaires associés** :
  - [Alt AVR Control (Denon / Marantz)](https://alt-erre.github.io/jeedom-docs/altDenon/) : sélection de la source Apple TV et décodage multicanal.
  - [Alt Ciné Projector (JVC D-ILA)](https://alt-erre.github.io/jeedom-docs/altJvcProjector/) : allumage du vidéoprojecteur et sélection de la mémoire de zoom.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : ambiance tamisée feutrée.
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : fermeture des volets roulants.

### 2. Mise en Pause Automatique sur Sonnette ou Appel
- **Déclencheur** : Pression sur la sonnette vidéo ou réception d'un appel téléphonique entrant.
- **Action & Synergie** : Mise en pause instantanée de la lecture vidéo et relèvement doux de la lumière pour accueillir le visiteur.
- **Plugins complémentaires associés** :
  - [Alt Caméras & Sécurité (Arlo)](https://alt-erre.github.io/jeedom-docs/altArlo/) : détection de sonnette vidéo.
  - [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) : contrôle du déverrouillage de la porte d'entrée.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : éclairage d'accueil temporaire.

### 3. Affichage du Lecteur Multimédia sur Kiosk TV
- **Déclencheur** : Lecture active d'un morceau musical ou d'un flux vidéo sur l'Apple TV.
- **Action & Synergie** : Remontée des métadonnées temps réel (titre, artiste, jaquette HD) sur l'écran du salon.
- **Plugins complémentaires associés** :
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : vue multimédia 10-Foot UI.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : synchronisation des teintes lumineuses avec la pochette.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 4.3 et 4.8) :

- **Fonctionnement 100 % local (Zéro Cloud tiers)** : Toutes les communications s'effectuent directement sur votre réseau local (LAN) entre votre box Jeedom et vos équipements Apple TV / HomePod via les protocoles locaux `AirPlay` et `Companion`. Aucune donnée personnelle, habitude d'écoute ou clé d'appairage n'est envoyée vers un serveur externe.
- **Stockage et protection des clés d'appairage** :
  - Les jetons cryptographiques d'appairage (`pairingKeyAirplay`, `pairingKeyCompanion`) générés lors de la validation du code PIN sur l'Apple TV sont utilisés uniquement pour authentifier votre box Jeedom auprès de vos appareils Apple.
  - Ils sont stockés exclusivement dans la configuration interne de votre installation Jeedom et transmis au démon local via un fichier temporaire protégé (`chmod 0600`, lisible uniquement par l'utilisateur système Jeedom et supprimé à l'arrêt du démon).
  - Ces clés sont automatiquement supprimées lors de la suppression de l'équipement ou de la désinstallation du plugin.
- **Prérequis réseau & Sécurité recommandée** :
  - Le démon écoute uniquement sur l'interface de bouclage locale (`127.0.0.1`, port par défaut `55089`) et vérifie systématiquement la clé API interne du plugin.
  - Assurez-vous que votre box Jeedom et vos Apple TV / HomePod se trouvent sur un réseau local sécurisé (avec diffusion Multicast/mDNS `UDP 5353` autorisée si vous utilisez la découverte automatique).

---

## Auteur & Licence

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Copyright** : © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Apple Inc.).
- **Licence** : Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.

