# Alt Audit Ressources, Disque & Santé Plugins (`altSystemGuard`)

**Nom commercial Market :** **Alt Audit Ressources, Disque & Santé Plugins**  
**Identifiant technique :** `altSystemGuard`  
**Version actuelle :** `0.1.0-beta.25`  
**Auteur :** Aurélien Léovant (`alt-erre`)  
**Catégorie :** Supervision (`monitoring`)  
**Compatibilité :** Jeedom v4.0+ (Jeedom Luna, Atlas, Smart, Mini+, Raspberry Pi, Docker, VM & DIY)

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Profilage chirurgical plugin par plugin** : calcul rigoureux de la charge processeur, des requêtes HTTP et de l'empreinte mémoire vive réelle en PSS (*Proportional Set Size*) au lieu de métriques globales floues.
- **Audit des 4 vecteurs d'écriture disque/flash et d'usure matérielle eMMC** : isolation des 4 canaux réels d'écriture sur tout support (Flash eMMC, Carte MicroSD, SSD NVMe, Disque SSD, VM Proxmox : I/O démons, logs, insertions SQL `history`, données `data/`) et lecture directe des registres matériels JEDEC 5.0/5.1 de fin de vie (`life_time`, `pre_eol_info`) sur les puces eMMC.
- **Détection proactive d'anomalies critiques** : identification immédiate des logs oubliés en niveau `DEBUG`, des fuites de mémoire vive et des commandes textuelles historisées saturant MariaDB.
- **Remédiation corrective en 1 clic** : boutons d'action immédiate pour repasser les logs en mode `Défaut`, purger les journaux excessifs ou désactiver les historisations polluantes sans ouvrir la configuration avancée.

---

### 📸 Aperçu de l'Interface & des Fonctionnalités Clés

![Cockpit Plein Écran Temps Réel 100 % RAM](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altSystemGuard/assets/altSystemGuard_market_01_cockpit_global.png)
*Cockpit global dédié (`Accueil -> Alt Audit Ressources, Disque & Santé Plugins`) : 5 cartes KPI temps réel, 4 barres empilées de décomposition à 100 % (CPU, RAM PSS, Écritures Flash/Disque 24h, Stockage racine), diagnostic du score de santé et podiums Top 5 par plugin.*

![Bandeau 5 KPI Temps Réel & Podiums Top 5 Consommateurs](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altSystemGuard/assets/altSystemGuard_market_02_bandeau_kpi_podiums.png)
*Zoom sur le bandeau supérieur 5 KPI (Score `/100`, débit et usure matérielle JEDEC eMMC, RAM & cache `tmpfs`, charge CPU & température SoC, MariaDB & Apache) et les 4 classements Top 5 consommateurs.*

![Widget Dashboard Dark Glass - Jauges Matérielles & Top Écritures Disque / eMMC](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altSystemGuard/assets/altSystemGuard_market_03_widget_box_top_emmc.png)
*Widget Dashboard « Dark Glass » (Onglets `Box & eMMC` et `Top eMMC`) : jauges matérielles temps réel, santé JEDEC eMMC et classement 24h par vecteur d'écriture (I/O démon, logs, SQL `history`) avec épinglage d'équipement dédié en 1 clic.*

![Widget Dashboard Dark Glass - Profilage RAM PSS & Remédiation en 1 Clic](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altSystemGuard/assets/altSystemGuard_market_04_widget_ram_alertes_1clic.png)
*Widget Dashboard « Dark Glass » (Onglets `Top RAM/CPU` et `Alertes`) : empreinte mémoire réelle PSS sans double comptage, cumul CPU 24h et remédiation directe en 1 clic depuis le Dashboard.*

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** Développé et testé en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64 Rockchip, 2 Go de RAM, mémoire flash eMMC 16 Go).
- **Compatibilité système :**
  - Toutes installations **Jeedom ≥ 4.0 / 4.2** sous Linux Debian 11 / 12 (**Jeedom Luna**, **Jeedom Atlas**, **Jeedom Smart**, Raspberry Pi sur MicroSD/SSD/NVMe, Mini-PC, VM Proxmox et Docker).
  - Le plugin détecte automatiquement la nature du support de stockage (`Flash eMMC`, `Carte MicroSD`, `SSD NVMe`, `Disque SSD`, `Disque Virtuel VM`). La lecture matérielle des registres d'usure **JEDEC eMMC 5.0/5.1** (`/sys/block/mmcblk*/device/life_time` et `pre_eol_info`) s'active automatiquement sur toutes les box équipées d'une puce eMMC (Luna, Atlas, Smart) ; toutes les autres métriques (I/O par plugin, RAM PSS, Swap, `tmpfs`, CPU, SQL MariaDB, logs) fonctionnent sur l'ensemble des plateformes Linux.

---

## 1. Présentation Générale

Contrairement aux outils de supervision Linux classiques qui n'affichent que la charge globale de la machine, **Alt Audit Ressources, Disque & Santé Plugins (`altSystemGuard`)** est conçu spécifiquement pour l'architecture interne de Jeedom afin de **calculer la consommation exacte de chacun des plugins installés sur la box** et de **protéger le support de stockage (eMMC, MicroSD, SSD)** contre l'usure prématurée :

1. **Mesure des Lectures / Écritures sur la Mémoire Flash eMMC par Plugin (`Mo / 24h` & `Ko / s`)** :
   - **I/O Disque direct des démons et workers** (`/proc/<pid>/io` : `read_bytes` & `write_bytes` hors cache RAM `/tmp`).
   - **Écritures dans les fichiers de logs** (`/var/www/html/log/<plugin>*`), avec prise en compte automatique de la rotation et de la troncature des journaux.
   - **Écritures indirectes en base SQL MariaDB** (`history` & `historyArch` par `eqType_name`) : comptage des points d'historique insérés sur 24h par plugin et détection des commandes de type `info / string` (texte) historisées par erreur.
   - **Écritures directes dans les répertoires `plugins/<plugin>/data/`**.
   - **Lecture des registres matériels d'usure JEDEC eMMC 5.0/5.1** (`/sys/block/mmcblk*/device/life_time` et `pre_eol_info`) sur les box équipées d'une puce eMMC (Jeedom Luna, Atlas, Smart).
2. **Empreinte Mémoire Vive Réelle par Plugin (`RAM PSS` + `Swap` + Cache `tmpfs`)** :
   - Lecture de `/proc/<pid>/smaps_rollup` pour extraire le **PSS (*Proportional Set Size*)** de chaque démon Python/Node.js/binaire (qui répartit équitablement les bibliothèques partagées du système au lieu de les compter plusieurs fois comme le `RSS`).
   - Mesure de l'espace occupé en RAM dans `/tmp/jeedom/<plugin>` et mémorisation du **pic RAM sur 24h**.
3. **Charge Processeur (`% CPU` & Temps CPU cumulé 24h) & Callbacks HTTP vers Apache** :
   - Attribution de chaque processus démon et tâche planifiée (`jeeCron.php`) à son plugin.
   - Comptage non-bloquant des requêtes HTTP envoyées par chaque démon vers `/plugins/<plugin>/core/php/jee<Plugin>.php` (`req/24h` et `req/min`).
4. **Audit de l'Espace Disque par Plugin** :
   - Répartition précise entre le code du plugin, son environnement virtuel (`resources/venv` ou `node_modules`), ses données (`data/`) et ses fichiers de logs.
5. **Détection Automatique des Anomalies & Actions Correctives en 1 Clic** :
   - Détection des plugins oubliés en niveau de log **`DEBUG`**.
   - Détection des commandes textuelles (`info / string`) historisées par erreur.
   - Détection des fichiers de logs volumineux, des dépassements de budget d'écriture eMMC et des surconsommations RAM/CPU.
   - **Boutons de remédiation directe** dans l'interface et sur le widget : *Repasser le log en Défaut*, *Vider les logs*, *Couper l'historisation texte*, *Relancer le démon* et *Corriger toutes les anomalies*.

### ⏱️ Temps d'Acquisition & Pertinence des Mesures (Cycle de 24h)

Le plugin combine deux familles d'indicateurs dont la temporalité diffère :
- **Données immédiatement pertinentes dès la 1re minute** : dès le démarrage du démon (~30 à 60 secondes), l'empreinte mémoire vive réelle (**RAM PSS** et cache `tmpfs`), la charge CPU instantanée, la température SoC, l'occupation disque (`venv`, `node_modules`, `data/`, logs, taille SQL MariaDB), l'état d'usure matériel **JEDEC eMMC**, le volume d'historique SQL déjà présent sur les 24 dernières heures ainsi que la **détection des anomalies de configuration** (logs laissés en `DEBUG`, commandes `info / string` historisées, démons inactifs) sont exacts et exploitables sans attente.
- **Données cumulatives nécessitant quelques heures à 24h de recul** : les compteurs d'écritures disque/eMMC par plugin et par service système (I/O direct des démons, croissance et rotation des journaux plugins / Core / `/var/log`, fichiers `data/`, pages Swap `pswpout`, activité InnoDB MariaDB), le temps CPU cumulé (`s / 24h`), les callbacks HTTP vers Apache et la **projection annuelle d'usure (`Go / an`)** reposent sur une **mesure différentielle continue** sur la journée en cours (`00h00 -> 23h59`).
- **Recommandation après installation (ou après minuit / RAZ 24h)** : il est tout à fait normal que certains compteurs d'écriture démarrent près de `0 Mo` juste après l'installation, après la remise à zéro quotidienne de minuit ou après un clic sur **RAZ 24h**. Laissez tourner le démon pendant **quelques heures - idéalement sur un cycle complet de 24 heures** englobant l'activité de journée, les tâches planifiées (`jeeCron`), la rotation des logs et la sauvegarde nocturne Jeedom - pour obtenir une répartition et des podiums pleinement représentatifs de votre installation.

---

## 2. Architecture Hybride d'Équipements & Widgets « Dark Glass »

Le plugin fonctionne selon un **modèle hybride** :
* **1 Équipement Maître auto-créé (`Santé Box, eMMC & Top Plugins`)** :
  * Regroupe toutes les jauges matérielles de la box (Score de santé `/100`, Écriture/Lecture eMMC du jour, Usure matérielle eMMC JEDEC, RAM, Swap, Cache `/tmp/jeedom`, CPU, `iowait`, Température SoC, MariaDB, Apache) ainsi que les **4 onglets interactifs** (*Box & eMMC*, *Top eMMC*, *Top RAM/CPU*, *Alertes & Actions*).
* **Équipements dédiés « Plugin épinglé » (à la demande en 1 clic)** :
  * Depuis le tableau comparatif ou le widget Maître, cliquez sur l'icône d'épingle (**`📌 Épingler`**) en face de n'importe quel plugin installé pour créer instantanément un équipement Jeedom dédié à ce plugin, utilisable sur vos Dashboards, Vues, Designs, Kiosk TV (`altTvDashboard`) et dans vos scénarios Jeedom.

---

## 3. Architecture de Persistance à 3 Niveaux (Zéro Usure eMMC par le Plugin d'Audit)

Pour qu'`altSystemGuard` ne génère lui-même aucune usure sur la mémoire flash eMMC de votre box (notamment sur une **Jeedom Luna**) :
* **Niveau 3 - Instantané Temps Réel `100 % RAM tmpfs`** : Le démon Python `altSystemGuardd.py` écrit la photographie complète toutes les 30 secondes exclusivement en mémoire vive dans `/tmp/jeedom/altSystemGuard/live_metrics.json`. L'ouverture de la page du plugin ou du widget lit ce fichier en RAM sans aucune écriture disque.
* **Niveau 2 - Callbacks HTTP Filtrés par Delta & Hystérésis** : Le démon ne sollicite Apache/PHP (`jeeAltSystemGuard.php`) que lorsque les valeurs ont réellement varié au-delà du seuil d'hystérésis, en un seul appel groupé.
* **Niveau 1 - Compteurs Journaliers Cumulés (`data/counters/daily_counters.json`)** : Les cumuls sur 24h sont sauvegardés par écriture atomique POSIX (`.tmp` + `fsync` + `os.replace`) au maximum toutes les 15 minutes et lors de l'arrêt propre du démon (`< 50 Ko/jour` écrits sur l'eMMC), garantissant qu'aucun compteur journalier n'est perdu en cas de redémarrage.

---

## 4. Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Toutes les commandes créées par le plugin sont utilisables directement dans les scénarios Jeedom sous la forme `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** (`binary`, `numeric`, `string`) : utilisables comme **déclencheurs** (ex. `#[Système][Santé Box, eMMC & Top Plugins][Température SoC]# > 75` ou `#[Système][Plugin Sonos][Démon actif]# == 0`) et dans les conditions **`SI` / `TANT QUE`**.
- **Commandes `action`** (`action / other`) : utilisables dans les blocs **`ACTION`** pour lancer un audit immédiat ou déclencher une **auto-remédiation sans intervention humaine** (relance d'un démon tombé, coupure d'un log oublié en `DEBUG`, purge d'un journal saturé).

Le plugin propose **deux types d'équipements complémentaires** distingués par leur rôle (`device_role`) :

### 1. Équipement « Hub Box & Top Plugins » (`device_role = hub`)

Équipement maître unique (`logicalId` = `systemguard_hub_main`, nommé par défaut *Santé Box, eMMC & Top Plugins*) auto-créé à l'installation. Il regroupe **35 commandes** (`32 info` + `3 action`) couvrant la santé globale de la box, l'usure matérielle eMMC JEDEC, la RAM, le CPU, MariaDB/Apache et les podiums N°1 consommateurs. *Pour préserver MariaDB et la flash eMMC, seules les 3 jauges structurantes (`emmc_write_today_mb`, `ram_used_pct`, `cpu_usage_pct`) sont historisées par défaut.*

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Score de santé Box** | `health_score` | `info / numeric` | Note globale de santé de la box Jeedom sur `/100` (`0` à `100`). |
| **Statut de santé** | `health_status` | `info / string` | Diagnostic synthétique global (ex. `Optimal`, `Attention`, `Critique`). |
| **Anomalies actives** | `alerts_count` | `info / numeric` | Nombre total d'anomalies actives détectées sur la box et les plugins (logs `DEBUG`, textes historisés, surchauffe, saturation). |
| **Alerte active** | `alert_active` | `info / binary` | `1` dès qu'au moins une anomalie est active (`alerts_count > 0`), `0` lorsque tout est nominal (`ALARM_STATE`). |
| **Écriture eMMC Jour (Box)** | `emmc_write_today_mb` | `info / numeric` | Volume total écrit sur le stockage flash/disque depuis minuit en `Mo` (historisé par défaut). |
| **Lecture eMMC Jour (Box)** | `emmc_read_today_mb` | `info / numeric` | Volume total lu sur le stockage flash/disque depuis minuit en `Mo`. |
| **Débit écriture eMMC** | `emmc_write_rate_kbps` | `info / numeric` | Débit instantané d'écriture disque/flash en `Ko/s`. |
| **Usure matérielle eMMC JEDEC** | `emmc_wear_pct` | `info / numeric` | Taux d'usure matériel JEDEC 5.0/5.1 de la puce eMMC en `%` (sur Jeedom Luna, Atlas, Smart). |
| **État matériel eMMC** | `emmc_wear_label` | `info / string` | État de santé JEDEC `pre_eol_info` du support de stockage (ex. `Sain`, `Avertissement`, `Critique`). |
| **Disque eMMC occupé** | `disk_used_pct` | `info / numeric` | Pourcentage d'occupation de la partition racine `/` en `%`. |
| **Disque eMMC libre** | `disk_free_gb` | `info / numeric` | Espace disque libre restant sur la partition racine en `Go`. |
| **RAM Box occupée** | `ram_used_pct` | `info / numeric` | Taux d'occupation réel de la mémoire vive de la box en `%` (historisé par défaut). |
| **RAM Box utilisée** | `ram_used_mb` | `info / numeric` | Mémoire vive actuellement utilisée sur la box en `Mo`. |
| **RAM Box disponible** | `ram_available_mb` | `info / numeric` | Mémoire vive immédiatement disponible (`MemAvailable`) en `Mo`. |
| **Swap occupé** | `swap_used_pct` | `info / numeric` | Taux d'utilisation de la partition ou du fichier d'échange Swap en `%`. |
| **Cache RAM /tmp/jeedom** | `tmpfs_jeedom_mb` | `info / numeric` | Volume occupé en RAM `tmpfs` par l'ensemble des dossiers `/tmp/jeedom/*` en `Mo`. |
| **Charge CPU Box** | `cpu_usage_pct` | `info / numeric` | Taux global d'utilisation processeur de la box en `%` (historisé par défaut). |
| **Load Average 1 min** | `cpu_load_1m` | `info / numeric` | Charge système Linux moyenne sur 1 minute (`loadavg`). |
| **Attente I/O Disque (iowait)** | `cpu_iowait_pct` | `info / numeric` | Pourcentage de temps CPU passé à attendre les entrées/sorties disque en `%` (indicateur clé de ralentissement eMMC/SD). |
| **Température SoC** | `soc_temp_c` | `info / numeric` | Température interne du processeur / SoC de la box en `°C`. |
| **Uptime Box** | `uptime_days` | `info / numeric` | Durée de fonctionnement continu de la box Linux en jours (`j`). |
| **RAM MariaDB** | `mariadb_ram_mb` | `info / numeric` | Empreinte mémoire vive réelle du serveur SQL MariaDB en `Mo`. |
| **Taille Base SQL MariaDB** | `mariadb_db_size_mb` | `info / numeric` | Poids total sur disque de la base de données Jeedom MariaDB en `Mo`. |
| **RAM Apache / PHP** | `apache_ram_mb` | `info / numeric` | Empreinte mémoire cumulée des workers Web Apache / PHP en `Mo`. |
| **Plugins actifs** | `plugins_active_count` | `info / numeric` | Nombre de plugins activés sur l'installation Jeedom. |
| **Démons actifs** | `daemons_running_count` | `info / numeric` | Nombre de démons de plugins actuellement en cours d'exécution. |
| **RAM totale des Démons Plugins** | `plugins_ram_total_mb` | `info / numeric` | Somme de la RAM réelle (`PSS`) consommée par tous les démons de plugins en `Mo`. |
| **Écriture eMMC Jour des Plugins** | `plugins_emmc_write_today_mb` | `info / numeric` | Cumul journalier en `Mo` des écritures imputables aux plugins (I/O démons + logs + SQL `history`). |
| **N°1 Écriture eMMC** | `top_emmc_plugin` | `info / string` | Identifiant/nom du plugin générant le plus d'écritures disque/flash sur 24h. |
| **N°1 Consommation RAM** | `top_ram_plugin` | `info / string` | Identifiant/nom du plugin occupant le plus de mémoire vive `PSS`. |
| **N°1 Charge CPU** | `top_cpu_plugin` | `info / string` | Identifiant/nom du plugin consommant le plus de temps processeur. |
| **N°1 Occupation Disque** | `top_disk_plugin` | `info / string` | Identifiant/nom du plugin occupant le plus d'espace disque (`code + venv + data + logs`). |
| **Rafraîchir l'audit** | `refresh` | `action / other` | Force immédiatement une collecte complète des métriques système, disque et SQL. |
| **Corriger les anomalies (Logs DEBUG & Textes)** | `fix_all_anomalies` | `action / other` | Remédie automatiquement sur toute la box aux plugins laissés en log `DEBUG` et coupe l'historisation erronée des commandes `info / string`. |
| **Remettre à zéro les compteurs 24h** | `reset_daily_counters` | `action / other` | Réinitialise manuellement les compteurs journaliers cumulés du démon `altSystemGuardd`. |

---

### 2. Équipement « Plugin Épinglé » (`device_role = plugin`)

Équipement dédié à un plugin précis (`logicalId` = `plugin_<pluginId>`, créé en 1 clic via le bouton **`📌 Épingler`** dans le Cockpit ou le Widget Maître). Il expose **27 commandes** (`22 info` + `5 action`) permettant de surveiller finement un plugin critique et d'automatiser son *Watchdog* par scénario :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Score de santé Plugin** | `health_score` | `info / numeric` | Score de sobriété et de santé spécifique à ce plugin sur `/100`. |
| **Anomalies actives** | `anomalies_count` | `info / numeric` | Nombre d'anomalies détectées sur ce plugin (`0` = aucun problème). |
| **Démon actif** | `daemon_state_bin` | `info / binary` | **Déclencheur Watchdog** : `1` = démon du plugin opérationnel (`ok`), `0` = démon arrêté ou en erreur. |
| **Processus actifs** | `processes_count` | `info / numeric` | Nombre de processus Linux actifs rattachés à ce plugin (démon + workers). |
| **Empreinte RAM réelle (PSS)** | `ram_pss_mb` | `info / numeric` | Mémoire vive réelle (*Proportional Set Size*) consommée par le plugin en `Mo` (historisé par défaut, idéale pour détecter une fuite mémoire). |
| **Pic RAM 24h (PSS)** | `peak_ram_pss_mb` | `info / numeric` | Valeur maximale de RAM `PSS` atteinte par ce plugin sur la journée en `Mo`. |
| **Cache RAM /tmp/jeedom** | `tmpfs_ram_kb` | `info / numeric` | Volume occupé par ce plugin dans `/tmp/jeedom/<plugin>` en `Ko`. |
| **Charge CPU** | `cpu_pct` | `info / numeric` | Charge processeur instantanée consommée par le plugin en `%` (historisé par défaut). |
| **Temps CPU cumulé 24h** | `cpu_time_today_sec` | `info / numeric` | Temps processeur total consommé par ce plugin depuis minuit en secondes (`s`). |
| **Écriture eMMC Totale 24h** | `emmc_write_today_mb` | `info / numeric` | Total des écritures flash/disque générées par ce plugin sur 24h en `Mo` (historisé par défaut). |
| **Écriture Disque Démon 24h** | `io_write_daemon_today_mb` | `info / numeric` | Écritures disque directes (`/proc/<pid>/io`) des processus du démon sur 24h en `Mo`. |
| **Lecture Disque Démon 24h** | `io_read_daemon_today_mb` | `info / numeric` | Lectures disque directes des processus du démon sur 24h en `Mo`. |
| **Écriture Logs 24h** | `log_write_today_mb` | `info / numeric` | Volume écrit dans `/var/www/html/log/<plugin>*` depuis minuit en `Mo`. |
| **Écriture SQL Historique 24h** | `sql_write_est_today_mb` | `info / numeric` | Volume estimé d'écritures SQL MariaDB généré par les commandes historisées de ce plugin sur 24h en `Mo`. |
| **Points d'historique SQL 24h** | `sql_history_rows_24h` | `info / numeric` | Nombre de lignes insérées dans `history` / `historyArch` par ce plugin en 24h (`pts`). |
| **Callbacks HTTP Apache 24h** | `http_callbacks_today` | `info / numeric` | Nombre de requêtes HTTP `jee<Plugin>.php` émises vers Apache depuis minuit (`req`). |
| **Callbacks HTTP / min** | `http_callbacks_rpm` | `info / numeric` | Cadence courante de callbacks HTTP du démon vers Apache en `req/m`. |
| **Espace disque occupé (Total)** | `disk_total_mb` | `info / numeric` | Espace disque total occupé par le plugin (`code + dépendances + data + logs`) en `Mo`. |
| **Poids dépendances (venv/node)** | `venv_size_mb` | `info / numeric` | Espace disque occupé par `resources/venv` ou `node_modules` en `Mo`. |
| **Poids des fichiers de log** | `log_size_mb` | `info / numeric` | Taille actuelle cumulée des journaux du plugin dans `/var/www/html/log/` en `Mo`. |
| **Niveau de log actuel** | `log_level` | `info / string` | Niveau de verbosité actif du plugin (ex. `DEFAUT`, `INFO`, `WARNING`, `ERROR`, `DEBUG`). |
| **Commandes texte historisées** | `cmds_string_historized` | `info / numeric` | Nombre de commandes `info / string` historisées par erreur sur les équipements de ce plugin. |
| **Rafraîchir** | `refresh` | `action / other` | Actualise immédiatement l'audit des métriques du plugin. |
| **Repasser le log en Défaut** | `fix_log_default` | `action / other` | Bascule automatiquement le niveau de log de ce plugin sur `Défaut` (utile en scénario de fin de soirée si un mode `DEBUG` a été oublié). |
| **Vider les logs du plugin** | `clear_log` | `action / other` | Purge proprement les fichiers de journaux du plugin via `log::clear()` lorsque `log_size_mb` dépasse un seuil. |
| **Couper l'historisation texte** | `fix_string_historized` | `action / other` | Désactive l'historisation sur les commandes `info / string` non ignorées de ce plugin. |
| **Relancer le démon du plugin** | `restart_daemon` | `action / other` | Redémarre proprement le démon du plugin cible via `$plugin->deamon_start()` (idéal en scénario Watchdog ou en cas de fuite RAM). |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Protection Thermique de la Baie Domotique & Relais SMS d'Urgence
- **Déclencheur** : Détection d'une hausse de température du processeur (`Température SoC`) en été ou d'un seuil critique d'espace disque / d'écriture flash.
- **Action & Synergie** : Activation automatique d'une prise de ventilation de l'armoire technique pour refroidir la box et envoi d'un SMS prioritaire hors Internet à l'administrateur.
- **Plugins complémentaires associés** :
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : pilotage local d'une prise ou d'un module de ventilation de la baie technique.
  - [Alt Téléphonie, MMS & Portail GSM](https://alt-erre.github.io/jeedom-docs/altCellular/) : canal SMS d'urgence autonome hors connexion Internet.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : signal lumineux discret d'alerte matérielle.

### 2. Vérification de Sobriété & Continuité de Service 24h/24
- **Déclencheur** : Audit comparatif des ressources ou surveillance proactive d'un service tiers lourd installé sur la box.
- **Action & Synergie** : Mesure objective en temps réel de l'empreinte ultra-sobre (`< 15 à 35 Mo` de RAM, zéro usure eMMC inutile grâce au cache `tmpfs`) des démons locaux optimisés, et auto-remédiation des plugins tiers gourmands (retour automatique d'un log `DEBUG` oublié en `Défaut` en fin de soirée).
- **Plugins complémentaires associés** :
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/), [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/), [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : architecture locale haute disponibilité à empreinte minimale sur Jeedom Luna.

### 3. Tableau de Bord NOC de Santé Matérielle sur Écran TV
- **Déclencheur** : Affichage de supervision sur écran mural ou téléviseur.
- **Action & Synergie** : Visualisation en 1 clin d'œil de l'état CPU, RAM tmpfs, eMMC et de la disponibilité des 29 plugins.
- **Plugins complémentaires associés** :
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : vue NOC de supervision intégrée.

---

## 5. Confidentialité, Protection des Données & Mesures de Sécurité

* **Traitement 100 % Local (Zéro Cloud)** : Toutes les mesures système (`/proc`, `/sys`, tailles de dossiers et statistiques SQL) sont collectées et traitées localement sur votre box Jeedom. Aucune donnée télémétrique n'est transmise vers Internet.
* **Protection absolue de la clé API interne (`Art. 4.3 CGU`)** : La clé API interne Jeedom n'est jamais passée en argument de ligne de commande (`ps aux`). Elle est encapsulée dans le fichier temporaire `/tmp/jeedom/altSystemGuard/daemon_config.json` verrouillé avec les permissions POSIX `0600` et supprimé dès l'arrêt du démon.
* **Socket de contrôle local isolé (`127.0.0.1:55109`)** : Le serveur d'écoute du démon Python n'est attaché qu'à l'interface de bouclage locale `127.0.0.1` sur le port dédié `55109` et vérifie systématiquement la clé API interne sur chaque requête.
* **Protection des répertoires internes** : Le dossier `data/counters/` est protégé contre tout accès HTTP direct par un fichier `.htaccess` (`Require all denied`) et les fichiers de compteurs sont écrits en permissions `0600`.
* **Isolation technique stricte (`Art. 4.4 CGU`)** : Les actions de remédiation rapide (bascule d'un niveau de log en `DEFAUT`, vidage de log, désactivation de l'historisation sur une commande `string`, relance d'un démon) utilisent exclusivement les méthodes officielles de l'API du Core Jeedom (`config::save`, `log::clear`, `$cmd->save()`, `$plugin->deamon_start()`) sans jamais modifier ni altérer le code source du Core ou d'un autre plugin.

---

## 6. Licence & Droits d'Auteur

* **Licence :** Propriétaire - Tous droits réservés (`Copyright (c) 2026 Aurélien Léovant (alt-erre)`).
* L'acquisition du plugin sur le Market Jeedom confère un droit d'utilisation personnel avec **réinstallations illimitées** sur les propres équipements de l'acheteur conformément aux CGU du Jeedom Market.
* Ce projet est indépendant et n'est affilié ni à Jeedom SAS ni aux constructeurs tiers.
