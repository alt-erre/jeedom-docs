# Alt Radar & Sécurité Réseau - Plugin Jeedom (`altNetGuard`)

**Alt Radar & Sécurité Réseau** (`altNetGuard`) est un plugin Jeedom de **surveillance, d'identification et de sécurité réseau 100 % Local LAN (Zéro Cloud)** vous permettant de :
- **Détecter en temps réel tous les appareils connectés** à votre réseau local (Wi-Fi & Ethernet) grâce à un moteur hybride combinant **table ARP / Neighbor OS**, **Ping Sweep asynchrone**, **mDNS / Bonjour (`.local`)**, **UPnP / SSDP** et **NetBIOS / Reverse DNS**.
- **Recevoir une alerte immédiate à chaque connexion d'un appareil inconnu** sur votre réseau (commande binaire `security_alert`, exécution d'une commande de notification Jeedom Mobile / Telegram / Mail / Discord / TTS avec variables enrichies `#ip#`, `#mac#`, `#vendor#`, `#hostname#`, `#type#`, `#ports#`, et Centre de Messages Jeedom).
- **Lancer des actions d'investigation active en 1 clic sur tout appareil inconnu** afin de l'identifier immédiatement :
  - Résolution hors-ligne du **constructeur matériel (base IEEE OUI)**.
  - **Scan rapide des 34 ports TCP clés** (`80`, `443`, `22`, `445`, `554` RTSP, `1400` Sonos, `5000/5001` Synology, `8008/8009` Cast, `8080/8443`, `9100` Imprimante, `62078` iOS Lockdown...).
  - **Capture du titre HTTP/HTTPS (`<title>` & `Server:`) et de la bannière SSH** + lien d'ouverture directe de l'interface Web de l'appareil.
  - **Détection des adresses MAC privées / aléatoires** (*Locally Administered Address* d'iOS, iPadOS, Android et Windows) avec corrélation intelligente par `Hostname`.
  - **Fingerprinting automatique** de la catégorie d'appareil (*Smartphone*, *Tablette*, *TV / Vidéoprojecteur*, *Enceinte*, *Console*, *Caméra IP*, *Serrure*, *Éclairage*, *NAS / Serveur*, *Ordinateur*, *Imprimante*, *Robot / Électroménager*, *IoT*, *Routeur*).
- **Qualifier chaque appareil détecté en 1 clic** :
  - **Déclarer Connu (Approuvé)** : crée automatiquement son équipement Jeedom individuel dédié pour suivre sa présence (`online`), son adresse IPv4, sa latence Ping (`ms`), ses ports ouverts et le réveiller par **Wake-on-LAN (Magic Packet)**.
  - **Autoriser en Invité temporaire (24h)** : suspend les alertes d'intrusion pour cet appareil pendant 24 heures avant réévaluation automatique.
  - **Ignorer** : exclut l'adresse MAC des notifications tout en conservant sa trace dans l'inventaire.
- **Synchroniser automatiquement les changements d'IP DHCP (Pont IP)** : lorsqu'un appareil connu change d'adresse IPv4 sur votre routeur, le plugin le reconnaît grâce à son adresse MAC et met à jour automatiquement l'adresse IP dans la configuration des équipements Jeedom associés.

---
### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Radar actif multi-protocoles 100 % local** : moteur hybride combinant lecture bas niveau de la table ARP du kernel (`ip neigh`), balayage asynchrone Ping Sweep, résolutions mDNS / Bonjour (`.local`), sondes UPnP / SSDP et NetBIOS / Reverse DNS pour une détection exhaustive sans faux négatif.
- **Matrice interactive de 254 cellules IPv4 (.1 à .254)** : visualiseur dynamique en temps réel avec badges de statut colorés, latence en millisecondes et déclenchement d'investigation en 1 clic.
- **Audit furtif ciblé de 34 ports et services clés** : diagnostic instantané et sécurisé sans déstabiliser les objets connectés délicats (RTSP, Sonos, Cast, Synology, iOS Lockdown, SSH, Web...).
- **Détection intelligente des adresses MAC aléatoires / privées** : identification automatique des adresses locales administrées (*Locally Administered Address* iOS, Android, Windows) avec corrélation intelligente par Hostname pour éviter les doublons fantômes.
- **Mise en quarantaine et qualification en 1 clic** : gestion des statuts Connu (Approuvé), Invité temporaire (24h) et Ignoré, avec alertes enrichies d'intrusion périmétrique.
- **Ponts IP DHCP dynamiques** : synchronisation et mise à jour automatique et transparente des adresses IPv4 sur les équipements Jeedom dès qu'un équipement approuvé change d'adresse IP via DHCP.
- **Architecture à zéro usure flash eMMC sur Jeedom Luna** : gestion des états volatils et des pings en mémoire vive `tmpfs` (`/tmp/jeedom/altNetGuard`), préservant durablement la mémoire flash de la box.

---

## Prérequis, Compatibilités & Environnement de Test

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker en mode réseau `host` sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis réseau :**
  - L'interface réseau de la box Jeedom doit être directement rattachée au sous-réseau LAN IPv4 (`/24`) à superviser afin de pouvoir lire la table ARP (`ip neigh`) et recevoir les trames de découverte locales (`mDNS`, `SSDP`, `NetBIOS`). *Si Jeedom tourne sous Docker, le conteneur doit impérativement utiliser le mode réseau `--net=host`.*
- **Compatibilité matérielle :**
  - Compatible avec **100 % des équipements IPv4 (Ethernet et Wi-Fi)** connectés au réseau local (smartphones, tablettes, TV, consoles, caméras, serrures, objets connectés, NAS, imprimantes, routeurs).

---

## 1. Architecture Hybride à 2 Niveaux d'Équipements

1. **Équipement global « Radar & Sécurité Réseau » (`netguard_radar_main`)** :
   - Créé automatiquement dès l'installation du plugin.
   - Centralise les compteurs temps réel (`total_online`, `known_online`, `known_offline`, `unknown_online`, `unknown_total`, `guest_online`), l'état d'alerte (`security_alert`), les informations de la dernière intrusion (`last_intrusion_ip`, `last_intrusion_mac`, `last_intrusion_vendor`, `last_intrusion_hostname`, `last_intrusion_time`, `last_intrusion_summary`) et la liste interactive des appareils inconnus.
   - Permet de piloter le mode de surveillance par scénario Jeedom (`alert_mode_set` : *Intelligent*, *Strict*, *Sentinelle Critique Nuit*, *Silencieux*), de lancer un `Scan Rapide` ou un `Scan Ports & Services` et d'acquitter les alertes (`ack_alerts`).

2. **Équipements individuels « Appareil Réseau Connu » (`netguard_dev_<MAC>`)** :
   - Créés en 1 clic depuis le **Centre de Contrôle Radar LAN** ou directement depuis le **Widget Dashboard**.
   - Fournissent les commandes `online` (présence binaire historisable), `status`, `ip`, `mac`, `vendor`, `hostname`, `device_type_label`, `latency_ms`, `open_ports`, `http_banner`, `last_seen`, `ip_changed`, `is_random_mac`, ainsi que les actions **Wake-on-LAN (`wol`)**, **Ping (`refresh`)**, **Scanner Ports (`probe_ports`)** et **Synchroniser Ponts IP (`sync_ip_bridges`)**.

---

## 2. Panel Desktop de Supervision NOC & Centre de Contrôle des Appareils Inconnus

- **Panel Desktop dédié (`Accueil > Alt Radar & Sécurité Réseau`)** :
  - **En-tête NOC temps réel** : statut de sécurité du réseau, état du démon Python, durée du dernier scan, sélecteur rapide du mode de surveillance (*Intelligent*, *Strict*, *Sentinelle Nuit*, *Silencieux*) et déclenchement du *Scan Rapide* ou du *Scan Approfondi Ciblé*.
  - **Cartographie Matricielle IPv4 (`.1` à `.254`)** : grille visuelle interactive des 254 adresses du sous-réseau `/24` permettant de repérer instantanément les IP occupées (*Connu en ligne*, *Inconnu en ligne*, *Invité 24h*, *Connu hors-ligne*, *IP modifiée*) et les adresses IP libres (avec test Ping au clic).
  - **Filtres multicritères instantanés** par état (*En ligne*, *Hors-ligne*, *MAC Privée / Aléatoire*, *IP Modifiée*, *Ports TCP ouverts*) et par catégorie d'appareil.
- **Centre de Contrôle Radar LAN** (également accessible dans `Plugins > Sécurité > Alt Radar & Sécurité Réseau`) regroupant :
  - **Appareils Inconnus à Identifier** : affiche chaque appareil non reconnu avec ses badges (`En ligne / Hors-ligne`, `MAC Privée` si MAC aléatoire), son IP, son constructeur OUI, son nom mDNS/NetBIOS, ses ports TCP cliquables et sa bannière Web/SSH, accompagné des boutons **`🔍 Identifier`**, **`🏓 Ping`**, **`✅ Connu`**, **`🕒 Invité 24h`** et **`🔕 Ignorer`**.
  - **Appareils Connus** : vue tabulaire complète de votre parc approuvé avec pièce Jeedom, suivi des Ponts IP DHCP, liens directs vers les interfaces Web (`http://` / `https://`) et actions rapides Wake-on-LAN, Ping et inspection des ports.
  - **Invités (24h) & Ignorés** : gestion des autorisations temporaires et des exclusions.
  - **Journal des Alertes d'Intrusion** : historique horodaté des dernières détections d'appareils inconnus.

---

## 3. Widgets Personnalisés « Dark Glass » & Compatibilité Kiosk TV (`altTvDashboard`)

- **Widgets Dashboard & Mobile « Dark Glass » (`alt-erre` v1.2)** :
  - Supportent les **9 thèmes de couleur** (*Noir / Dark Glass*, *Blanc / Light Glass*, *Bleu Profond*, *Cyan / Turquoise*, *Vert Émeraude*, *Ambre / Or*, *Orange / Cuivré*, *Rouge / Carmin*, *Violet / Améthyste*).
  - Le widget **Radar** intègre directement la liste déroulante des appareils inconnus avec boutons d'action rapides (`🔍 Identifier`, `✅ Connu`, `🕒 Invité 24h`) sans même quitter votre Dashboard.
- **Compatibilité Kiosk TV 10-Foot (`altTvDashboard`)** :
  - Implémente nativement `getKioskWidgetData()` pour un affichage et un pilotage à la télécommande TV dans la catégorie *Sécurité & Accès*.

---

## 4. Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Toutes les commandes exposées par le plugin sont utilisables directement dans le moteur de scénarios Jeedom sous la forme `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** (`binary`, `numeric`, `string`) : utilisables comme **déclencheurs** d'un scénario (ex. détection immédiate d'intrusion sur `#[Maison][Radar & Sécurité Réseau][Alerte appareil inconnu]# == 1` ou détection de présence sur `#[Entrée][iPhone Aurélien][En ligne]# == 1`) ou dans les conditions **`SI` / `TANT QUE`**.
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** (`action / other` sans paramètre, `action / select` avec sélection de l'option `#select#`).

Le plugin distingue strictement **deux types d'équipements** selon leur rôle (`device_role`) :

### 1. Équipement « Radar & Sécurité Réseau » (`device_role = radar`)

Équipement maître unique (`logicalId` = `netguard_radar_main`) auto-créé à l'installation. Il expose **25 commandes** (`18 info` + `7 action`) dédiées à la supervision globale du sous-réseau LAN et à la détection d'appareils inconnus :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Statut du réseau** | `status` | `info / string` | Synthèse textuelle de l'état de sécurité du réseau LAN (ex. *Prêt à scanner*, *Réseau sain*, *Alerte appareil inconnu*). |
| **Alerte appareil inconnu** | `security_alert` | `info / binary` | **Déclencheur principal d'intrusion Wi-Fi / LAN** (`1` = au moins un appareil inconnu non acquitté détecté selon le mode actif, `0` = aucune alerte ; historisé par défaut). |
| **Appareils en ligne** | `total_online` | `info / numeric` | Nombre total d'hôtes IPv4 actuellement en ligne sur le sous-réseau (historisé par défaut). |
| **Appareils connus en ligne** | `known_online` | `info / numeric` | Nombre d'équipements approuvés (*Connus*) actuellement connectés (historisé par défaut). |
| **Appareils connus hors-ligne** | `known_offline` | `info / numeric` | Nombre d'équipements approuvés actuellement éteints ou absents du réseau. |
| **Appareils inconnus en ligne** | `unknown_online` | `info / numeric` | Nombre d'appareils non reconnus actuellement actifs sur le LAN (historisé par défaut). |
| **Total appareils inconnus** | `unknown_total` | `info / numeric` | Nombre total d'appareils au statut *Inconnu* (en ligne + hors-ligne) présents dans l'inventaire. |
| **Invités temporaires en ligne** | `guest_online` | `info / numeric` | Nombre d'appareils sous autorisation temporaire *Invité 24h* actuellement connectés. |
| **Dernier inconnu IP** | `last_intrusion_ip` | `info / string` | Adresse IPv4 du dernier appareil inconnu ayant déclenché une alerte (ou `-`). |
| **Dernier inconnu MAC** | `last_intrusion_mac` | `info / string` | Adresse MAC matérielle ou privée du dernier appareil inconnu détecté (ou `-`). |
| **Dernier inconnu Constructeur** | `last_intrusion_vendor` | `info / string` | Constructeur résolu hors-ligne via la base IEEE OUI pour le dernier inconnu (ou `-`). |
| **Dernier inconnu Hostname** | `last_intrusion_hostname` | `info / string` | Nom d'hôte mDNS / NetBIOS / Reverse DNS du dernier appareil inconnu (ou `-`). |
| **Dernier inconnu Date** | `last_intrusion_time` | `info / string` | Horodatage de la dernière détection d'un appareil inconnu. |
| **Dernier inconnu Résumé** | `last_intrusion_summary` | `info / string` | Message synthétique prêt à être injecté dans une notification scénario (SMS, Telegram, Jeedom Mobile, TTS). |
| **Mode de surveillance** | `alert_mode` | `info / string` | Mode de filtrage des alertes actif : `smart`, `strict`, `night` ou `mute`. |
| **Dernier scan réseau** | `last_scan_time` | `info / string` | Horodatage du dernier cycle de découverte ARP / Ping / mDNS / SSDP. |
| **Durée du scan** | `scan_duration_ms` | `info / numeric` | Temps d'exécution du dernier balayage réseau en `ms`. |
| **Liste JSON des inconnus** | `unknown_list_json` | `info / string` | Tableau JSON structuré des appareils inconnus (exploitable dans un bloc `CODE` PHP de scénario). |
| **Rafraîchir** | `refresh` | `action / other` | Lance immédiatement un balayage rapide ARP / Ping Sweep du réseau local. |
| **Scanner le réseau (Rapide)** | `scan_now` | `action / other` | Déclenche un scan rapide de présence sur l'ensemble du sous-réseau IPv4. |
| **Scan approfondi (Ports & Services)** | `deep_scan` | `action / other` | Lance un scan complet incluant l'inspection des 34 ports TCP clés et des bannières HTTP/SSH. |
| **Acquitter alerte intrusion** | `ack_alerts` | `action / other` | Remet à `0` l'indicateur `security_alert` (idéal lors du désarmement de l'alarme maison). |
| **Déclarer tous les inconnus Connus** | `approve_all_unknown` | `action / other` | Bascule en masse tous les appareils inconnus actuels au statut *Connu (Approuvé)*. |
| **Purger inconnus hors-ligne** | `clear_offline_unknown` | `action / other` | Nettoie de l'inventaire les adresses MAC inconnues qui ne sont plus connectées au réseau. |
| **Changer mode de surveillance** | `alert_mode_set` | `action / select` | Adapte la politique d'alerte selon le mode de la maison (`#select#` : `smart` *Intelligent (MAC Privées corrélées)*, `strict` *Strict (Toute MAC non connue)*, `night` *Sentinelle Critique (Nuit / Alarme)*, `mute` *Silencieux (Journal seul)*). |

---

### 2. Équipement « Appareil Réseau Connu » (`device_role = device`)

Équipement individuel (`logicalId` = `netguard_dev_<MAC>`) créé lors de l'approbation d'un hôte du foyer (smartphone, PC, NAS, console, TV, caméra, serrure, objet IoT). Il expose **20 commandes** (`15 info` + `5 action`) dédiées à la détection de présence, au suivi DHCP et au réveil distant :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **En ligne** | `online` | `info / binary` | **Indicateur de présence réseau** : `1` = appareil connecté au LAN/Wi-Fi, `0` = hors-ligne (historisé par défaut, type générique `PRESENCE`). |
| **Statut** | `status` | `info / string` | Libellé d'état : `En ligne`, `En ligne (IP modifiée)` ou `Hors-ligne`. |
| **Adresse IP** | `ip` | `info / string` | Adresse IPv4 courante attribuée à l'appareil sur le réseau local. |
| **Adresse MAC** | `mac` | `info / string` | Adresse physique MAC normalisée (`AA:BB:CC:DD:EE:FF`). |
| **Constructeur (OUI)** | `vendor` | `info / string` | Fabricant matériel identifié via le préfixe IEEE OUI de la carte réseau. |
| **Nom d'hôte (Hostname)** | `hostname` | `info / string` | Nom réseau résolu par mDNS (`.local`), NetBIOS, UPnP ou Reverse DNS. |
| **Type d'appareil** | `device_type_label` | `info / string` | Catégorie identifiée (ex. *Smartphone*, *Console*, *NAS / Serveur*, *TV / Vidéoprojecteur*, *Caméra IP*). |
| **Latence Ping** | `latency_ms` | `info / numeric` | Temps de réponse réseau mesuré en `ms` (mis à jour avec hystérésis anti-usure eMMC). |
| **Ports TCP ouverts** | `open_ports` | `info / string` | Liste des ports TCP détectés ouverts parmi les 34 ports audités (ex. `22, 80, 443` ou `Aucun`). |
| **Bannière Web / SSH** | `http_banner` | `info / string` | Titre `<title>` / en-tête `Server:` HTTP(S) ou bannière SSH capturée lors de l'audit. |
| **Première détection** | `first_seen` | `info / string` | Date et heure de la toute première apparition de l'appareil sur le réseau. |
| **Dernière activité** | `last_seen` | `info / string` | Date et heure du dernier signe de vie réseau constaté. |
| **Changement d'IP détecté** | `ip_changed` | `info / binary` | `1` si l'adresse IPv4 courante diffère de l'IP de référence enregistrée (`reference_ip`), `0` sinon. |
| **MAC Privée / Aléatoire** | `is_random_mac` | `info / binary` | `1` si l'appareil utilise une adresse MAC aléatoire (*Locally Administered Address* iOS/Android/Windows), `0` si MAC matérielle constructeur. |
| **Statut de confiance** | `trust_status` | `info / string` | Niveau d'autorisation courant : `known`, `guest`, `ignored` ou `unknown`. |
| **Rafraîchir (Ping)** | `refresh` | `action / other` | Exécute immédiatement un test Ping ciblé sur l'appareil pour vérifier sa présence et sa latence. |
| **Réveiller (Wake-on-LAN)** | `wol` | `action / other` | Émet un *Magic Packet* UDP Wake-on-LAN vers l'adresse MAC de l'appareil (allumage PC, NAS, TV ou serveur compatible). |
| **Scanner Ports & Services** | `probe_ports` | `action / other` | Lance à la demande l'inspection des 34 ports TCP et la capture de bannière sur cet appareil. |
| **Synchroniser Ponts IP** | `sync_ip_bridges` | `action / other` | Force la propagation immédiate de la nouvelle adresse IPv4 de l'appareil vers les équipements Jeedom tiers liés dans l'onglet *Pont IP (Sync)*. |
| **Changer statut de confiance** | `trust_status_set` | `action / select` | Modifie la qualification de l'appareil par scénario (`#select#` : `known` *Connu (Approuvé)*, `guest` *Invité temporaire (24h)*, `ignored` *Ignoré (Sans alerte)*, `unknown` *Remettre en Inconnu*). |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Détection d'Appareil Inconnu & Alerte Intrusion Wi-Fi
- **Déclencheur** : Connexion d'une adresse MAC non répertoriée sur le réseau local.
- **Action & Synergie** : Signalement immédiat d'une adresse MAC inconnue sur le réseau local avec envoi SMS prioritaire et enregistrement caméra.
- **Plugins complémentaires associés** :
  - [Alt Téléphonie, MMS & Portail GSM](https://alt-erre.github.io/jeedom-docs/altCellular/) : SMS prioritaire d'alerte réseau.
  - [Alt Caméras & Sécurité (Arlo)](https://alt-erre.github.io/jeedom-docs/altArlo/) : prise de snapshot de surveillance.
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : affichage d'un badge d'alerte sur TV.

### 2. Authentification de Présence pour Déverrouillage Sans Faux Positifs
- **Déclencheur** : Arrivée d'un membre du foyer aux abords de l'habitation.
- **Action & Synergie** : Validation de l'adresse IP et MAC du smartphone sur le Wi-Fi local avant d'autoriser l'Auto-Unlock Bluetooth.
- **Plugins complémentaires associés** :
  - [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) : sécurisation de l'ouverture d'entrée.

### 3. Détection de Gaming Clandestin Nocturne
- **Déclencheur** : Activité réseau détectée sur les adresses MAC des consoles après l'heure de coucher.
- **Action & Synergie** : Surveillance des flux réseau des consoles de jeux après le couvre-feu parental.
- **Plugins complémentaires associés** :
  - [Alt Contrôle Parental (Nintendo Switch)](https://alt-erre.github.io/jeedom-docs/altSwitch/), [Alt Contrôle Parental (PlayStation)](https://alt-erre.github.io/jeedom-docs/altPlaystation/), [Alt Contrôle Parental (Xbox)](https://alt-erre.github.io/jeedom-docs/altXbox/) : coupure forcée à distance.

---

## 5. Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux Conditions Générales d'Utilisation du Jeedom Market :
- **Fonctionnement 100 % Local (Zéro Cloud)** : L'intégralité des scans ARP, Ping, mDNS, UPnP/SSDP, NetBIOS, des analyses de ports TCP et de la résolution OUI s'effectue exclusivement en local sur votre réseau privé. Aucune adresse IP, adresse MAC ni topologie réseau n'est transmise vers Internet.
- **Protection absolue des secrets (Zéro secret dans `ps aux`)** : La clé API interne Jeedom n'est **jamais** passée en argument de ligne de commande (`ps aux`) ni affichée dans les logs. Elle est transmise au démon Python via le fichier temporaire `/tmp/jeedom/altNetGuard/daemon_config.json` verrouillé avec les permissions `0600` et supprimé automatiquement à l'arrêt du démon (`@unlink`).
- **Protection des inventaires locaux** : Les fichiers d'inventaire (`data/inventory/`) et de cache (`data/cache/`) sont protégés contre tout accès HTTP direct par un fichier `.htaccess` (`Require all denied`) et des droits `0600`.
- **Isolation technique & Licences permissives** : Le plugin n'écrit aucun fichier en dehors de son répertoire, de `/tmp/jeedom/altNetGuard` et de ses propres journaux Jeedom, et utilise uniquement un environnement virtuel Python isolé (`resources/venv`) composé de bibliothèques sous licences permissives compatibles (`aiohttp`, `requests`, `certifi`).

---

## 6. Licence & Mentions Légales

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Licence** : Propriétaire - Tous droits réservés (réinstallations illimitées sur les propres équipements de l'acheteur conformément aux CGU du Jeedom Market).
- **Non-affiliation** : Ce plugin est une création originale et indépendante. Il n'est ni affilié, ni approuvé, ni édité par Jeedom SAS ou les constructeurs tiers mentionnés. Les marques citées appartiennent à leurs propriétaires respectifs et sont mentionnées uniquement à titre de référence de compatibilité nécessaire (Art. L.713-6 CPI).
