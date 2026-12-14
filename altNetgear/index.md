# Alt Réseau, Switches & PoE (Netgear) - Plugin Jeedom (`altNetgear`)

**Alt Réseau, Switches & PoE (Netgear)** (`altNetgear`) est un plugin Jeedom **100 % Local LAN (Zéro Cloud)** dédié à la supervision et au pilotage de votre infrastructure réseau compatible Netgear :
- **Switches Smart Managed Pro & PoE/PoE++** (`MS510TXUP`, séries GS/MS/GC) : supervision SNMP v1/v2c (`IF-MIB`, `POWER-ETHERNET-MIB`, MIB entreprise Netgear) + **pilotage PoE par port (ON / OFF / Redémarrage)** via **SSH Lite CLI** + **Watchdog Ping Auto-Reboot PoE** anti-boucle.
- **Switches Plus Web Managed** (`XS724EM`, `GS110EMX`, séries GS1xxE/GS3xxE/XS5xxEM/XS7xxEM) : découverte locale **NSDP** (UDP `63322`/`63324`) et interrogation **HTTP locale** authentifiée (`merge(password, rand)` + MD5) pour suivre l'état des ports, vitesses (`100M / 1G / 2.5G / 5G / 10G`), débits Rx/Tx et erreurs.
- **Routeurs Pro Dual-WAN** (`PR460X`, BR200/BR500) : supervision SNMP, suivi **WAN 1 / WAN 2**, détection de **bascule Failover WAN** et débits Internet temps réel.
- **Bornes Wi-Fi Pro** (`WAX630E`, WAX6xx) : supervision SNMP + liaison optionnelle au port PoE de son switch parent pour couper ou redémarrer la borne en 1 clic ou par scénario.

---

## Prérequis & Matériels Physiquement Testés

- **Matériels physiquement testés** : Netgear `MS510TXUP` (×2), `XS724EM`, `GS110EMX`, `PR460X` et `WAX630E` sur réseau local IPv4 avec box **Jeedom Luna** (compatible Jeedom ≥ 4.2, Debian 11/12, Python ≥ 3.9).
- **Équipements Pro (`MS510TXUP`, `PR460X`, `WAX630E`)** : activez **SNMP v2c** (communauté lecture) dans l'interface Web locale ou Netgear Insight. Sur `MS510TXUP`, le serveur SSH Lite CLI (activé par défaut à partir du firmware `1.0.5.5`) permet le pilotage PoE par port.
- **Switches Plus (`XS724EM`, `GS110EMX`)** : renseignez simplement l'adresse IP locale et le mot de passe d'administration Web local du switch.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Toutes les commandes sont utilisables dans les scénarios Jeedom sous la forme `#[Objet][Équipement][Nom de la commande]#`.

### 1. Commandes communes à tous les profils (`switch_pro`, `switch_plus`, `router_pro`, `ap_pro`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario & valeurs |
| :--- | :--- | :--- | :--- |
| **En ligne** | `online` | `info / binary` | `1` = équipement joignable, `0` = hors ligne (historisé). |
| **Statut** | `status` | `info / string` | Synthèse textuelle (`En ligne (SNMP OK)`, `En ligne (HTTP Plus OK)`, `Hors ligne`). |
| **Uptime** | `uptime_human` | `info / string` | Durée de fonctionnement formatée (ex. `14j 05h 12m`). |
| **Uptime (s)** | `uptime_sec` | `info / numeric` | Durée de fonctionnement brute en secondes (`s`). |
| **Ports actifs** | `ports_up` | `info / numeric` | Nombre de ports physiques actuellement actifs (`UP`). |
| **Ports total** | `ports_total` | `info / numeric` | Nombre total de ports physiques détectés. |
| **Débit réception** | `rx_mbps` | `info / numeric` | Débit entrant agrégé (ou WAN 1 sur routeur) en `Mbps` (historisé). |
| **Débit émission** | `tx_mbps` | `info / numeric` | Débit sortant agrégé (ou WAN 1 sur routeur) en `Mbps` (historisé). |
| **État détaillé ports (JSON)** | `ports_json` | `info / string` | Tableau JSON temps réel par port (statut, vitesse, Rx/Tx, PoE W). |
| **Rafraîchir** | `refresh` | `action / other` | Force une interrogation immédiate des équipements. |

### 2. Switch Smart Managed Pro & PoE (`device_type = switch_pro`, ex. `MS510TXUP`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario & paramètres |
| :--- | :--- | :--- | :--- |
| **Puissance PoE utilisée** | `poe_used_w` | `info / numeric` | Puissance PoE totale délivrée en `W` (historisé). |
| **Budget PoE total** | `poe_budget_w` | `info / numeric` | Budget PoE maximal du switch en `W` (ex. `295 W` sur MS510TXUP). |
| **Dernier événement Watchdog** | `last_watchdog_event` | `info / string` | Détail du dernier auto-reboot PoE déclenché par le Watchdog. |
| **Reboots Watchdog** | `watchdog_reboot_count` | `info / numeric` | Compteur cumulatif de redémarrages automatiques PoE. |
| **Activer PoE (Port)** | `poe_port_on` | `action / message` | Champ `message` = numéro de port (ex. `1`). Active le PoE sur ce port via SSH. |
| **Couper PoE (Port)** | `poe_port_off` | `action / message` | Champ `message` = numéro de port (ex. `1`). Coupe le PoE sur ce port via SSH. |
| **Redémarrer PoE (Port)** | `poe_port_cycle` | `action / message` | Champ `message` = numéro de port (ex. `1`). Coupe le PoE 5 s puis le rétablit. |

### 3. Routeur Pro Dual-WAN (`device_type = router_pro`, ex. `PR460X`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario & valeurs |
| :--- | :--- | :--- | :--- |
| **WAN 1 en ligne** | `wan1_online` | `info / binary` | `1` = accès WAN principal actif, `0` = coupé (historisé). |
| **WAN 2 en ligne** | `wan2_online` | `info / binary` | `1` = accès WAN secondaire actif, `0` = inactif (historisé). |
| **Alerte Failover WAN** | `wan_failover` | `info / binary` | Déclencheur (`1` si WAN 1 est tombé et WAN 2 a pris le relais). |

### 4. Borne Wi-Fi Pro (`device_type = ap_pro`, ex. `WAX630E`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario & prérequis |
| :--- | :--- | :--- | :--- |
| **Allumer Borne (PoE)** | `ap_poe_on` | `action / other` | Active le port PoE du switch parent configuré sur la borne. |
| **Éteindre Borne (PoE)** | `ap_poe_off` | `action / other` | Coupe le port PoE du switch parent (ex. mode nuit / absence). |
| **Redémarrer Borne (PoE)** | `ap_poe_reboot` | `action / other` | Redémarre proprement la borne par coupure/rétablissement PoE (5 s). |

---

## Confidentialité, Protection des Données & Mesures de Sécurité

- **100 % Local LAN (Zéro Cloud)** : aucune donnée, aucun identifiant et aucune métrique réseau ne transite par un serveur externe ou par Netgear Insight Cloud.
- **Zéro secret en ligne de commande (`ps aux`)** : ni la clé API Jeedom (`apikey`), ni les communautés SNMP, ni les mots de passe SSH ou Web ne sont passés en arguments CLI au démon Python. Ils sont écrits dans le fichier temporaire RAM `/tmp/jeedom/altNetgear/daemon_config.json` verrouillé en droits stricts `0600` et supprimé automatiquement à l'arrêt du démon.
- **Isolation et sobriété flash eMMC (Jeedom Luna)** : le démon Python fonctionne dans un environnement virtuel isolé (`resources/venv`) composé uniquement de bibliothèques sous licences permissives (`aiohttp`, `requests`, `certifi`, `asyncssh`, `cryptography`). Les callbacks vers Jeedom sont filtrés par delta afin d'éviter toute écriture inutile sur la mémoire flash eMMC.
- **Bonnes pratiques réseau** : utilisez une communauté SNMP dédiée en lecture seule (évitez `public` sur un réseau exposé), restreignez l'accès SSH et SNMP à l'adresse IP de votre box Jeedom si votre switch le permet, et conservez vos firmwares Netgear à jour.
