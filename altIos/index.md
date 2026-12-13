# Plugin Jeedom - Alt Contrôle Parental (iPhone & iPad) (`altIos`)

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés  
**Catégorie :** Multimédia / Appareils Mobiles & Contrôle Parental  

---

## Présentation

Le plugin **Alt Contrôle Parental (iPhone & iPad)** (`altIos`) permet d'intégrer, de superviser et de piloter le **Temps d'Écran** et le **Contrôle Parental** directement dans **Jeedom** pour l'ensemble de la gamme d'appareils **Apple** :
- **iPhone** *(Standard, Plus, Pro, Pro Max & SE)*
- **iPad & iPad mini**
- **iPad Air & iPad Pro**
- **Mac** *(MacBook Air, MacBook Pro, iMac & Mac mini)*

Conçu selon une **architecture Hybride 100 % Autonome (Apple ↔ Jeedom, sans aucun service tiers)** en **3 canaux complémentaires**, le plugin remonte en temps réel le **temps d'écran passé aujourd'hui**, le **temps restant**, l'**application ou le jeu ouvert en direct (avec son icône officielle haute résolution Apple App Store)**, le **niveau de batterie (`%`)** et l'**état de charge**, et vous permet d'**agir instantanément depuis Jeedom ou vos scénarios** (ajout de temps bonus `+15 / +30 / +60 min`, mode illimité pour la journée, verrouillage immédiat de l'écran `0 min`, heure du coucher, sonnerie à distance *iCloud Find My* même en mode silencieux, cache de déplacement hors-ligne scellé **`SHA-256`** et **Bouclier Anti-Sabotage** protégeant l'application *Raccourcis*).

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Véritable Temps d'Écran et Contrôle Parental Apple sans MDM ni abonnement** : supervision complète et autonome des iPhone, iPad et Mac au sein de votre domotique Jeedom sans imposer de profils d'entreprise intrusifs ni de frais mensuels récurrents.
- **Suivi temps réel des applications ouvertes avec icônes officielles App Store** : affichage immédiat de l'application ou du jeu actif avec résolution dynamique de sa jaquette officielle en haute définition.
- **Pilotage instantané & Ajout de temps bonus (+15 / +30 / +60 min)** : ajustement des quotas journaliers en un clic ou passage en mode illimité pour récompenser un comportement.
- **Verrouillage immédiat de l'écran (`Lock Screen`)** : application instantanée des restrictions ou de l'heure du coucher renvoyant l'appareil sur l'écran verrouillé à chaque tentative d'ouverture.
- **Bouclier Anti-Sabotage & Parade Anti-Mode Avion** : neutralisation des contournements locaux et verrouillage d'office si l'enfant tente de modifier l'application *Raccourcis* ou le dossier *Fichiers*.
- **Mode Déplacement hors-ligne scellé par empreinte `SHA-256`** : maintien strict des quotas en voyage (voiture, train, avion) avec détection et sanction immédiate de toute falsification de fichier.
- **Détection de présence 100 % locale LAN (`TCP 62078 lockdownd`)** : repérage instantané sur le Wi-Fi sans solliciter la batterie de l'appareil.

---

## Prérequis, Compatibilités & Environnement de Test

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis sur les appareils Apple supervisés :**
  - **iPhone** ou **iPad** sous **iOS / iPadOS 16.4 ou supérieur** (requis pour disposer de l'action native *« Verrouiller l'écran »* et de l'option *« Exécuter immédiatement sans notifier »* dans l'application officielle **Raccourcis / Shortcuts**).
  - Accès HTTP/HTTPS de l'appareil vers la box Jeedom (en Wi-Fi local LAN ou via votre accès externe DNS Jeedom en 4G/5G ; un mode hors-ligne scellé `SHA-256` prend le relais en déplacement sans réseau).
  - *(Optionnel - Canal 2 iCloud)* : identifiants du compte Apple familial pour la remontée continue de batterie et la sonnerie à distance *Localiser (Find My)*.

---

## Fonctionnalités Clés

1. **Suivi du Temps d'Écran & des Quotas Journaliers** :
   - `Temps d'écran aujourd'hui` (en minutes et formaté `1h 30m`) et `Temps restant aujourd'hui` (en minutes et formaté).
   - `Limite quotidienne active` (en minutes ou `Illimité`) et `Temps bonus accordé aujourd'hui`.
   - Statut synthétique temps réel : *Temps disponible*, *En cours : [Application]*, *Bientôt écoulé (≤ 15 min)*, *Temps écoulé (Verrouillage écran / Alerte seule)*, *Heure du coucher*, *Appareil verrouillé (0 min)*, *Bloqué (Alerte sécurité SHA-256)*, *Temps libre (Illimité)*.

2. **Pilotage Instantané, Temps Bonus & Actions Parentales (Scénarios & Dashboard)** :
   - **Boutons de temps bonus** : `Bonus +15 min`, `Bonus +30 min`, `Bonus +60 min`, `Ajouter temps bonus (slider)` et **`Mode illimité aujourd'hui`**.
   - **Verrouillage immédiat** : commande `Verrouiller aujourd'hui (0 min)` qui passe la limite du jour à `0 min` et déclenche le verrouillage automatique de l'écran (`Lock Screen`) à chaque tentative d'ouverture d'application (tout en laissant *PRONOTE* et *Educartable* accessibles pour les devoirs !).
   - **Curseur de quota journalier** : commande `Définir limite quotidienne (min)` de `0` à `360 min` par pas de 15 minutes.
   - **Action en fin du temps imparti** : commandes `Activer verrouillage écran auto (Fin de temps)` (`Lock Screen` natif iOS) et `Désactiver verrouillage écran auto (Alerte seule)`.
   - **Heure du coucher** : commandes `Définir heure du coucher (HH:MM)` (ex. `21:00`), `Désactiver heure du coucher` et info numérique `Heure du coucher (HHMM)` (`2100`) pour vos scénarios Jeedom.
   - **Sonnerie à distance (`Faire sonner l'appareil - iCloud Find My`)** : fait sonner l'iPhone ou l'iPad à distance **même s'il est en mode Silencieux / Vibreur** (idéal pour signaler la fin du temps d'écran ou appeler un enfant à table).
   - **Bouclier Anti-Sabotage & Mode Maintenance Parent (`5 min`)** : empêche l'enfant d'ouvrir l'application *Raccourcis* ou *Fichiers* tant que le parent n'a pas activé `Déverrouiller Maintenance Parent (5 min)` dans Jeedom.

3. **Suivi des Applications & Jeux Ouverts (Icônes Officielles App Store)** :
   - Remontée en temps réel (`< 1 s`) de l'**application ou du jeu ouvert** (*TikTok, YouTube, Instagram, Snapchat, Roblox, Brawl Stars, Clash Royale, Minecraft, Fortnite, Netflix, Disney+, Twitch, Discord, Safari…*), résolution automatique de son **icône officielle haute résolution sur l'Apple App Store** (via l'API publique *Apple iTunes Search*) et comptabilisation du temps passé par titre.
   - Vue synthétique des **appareils de la famille Apple** avec leur niveau de batterie (`%`), leur état de charge et leur présence.

4. **Widget Personnalisé « Dark Glass » (`alt-erre`) Dashboard, Mobile & Kiosk TV (`altTvDashboard`)** :
   - Architecture unifiée **Dark Glass** supportant **9 thèmes de couleur** (*Noir / Dark Glass*, *Blanc / Light Glass*, *Bleu Profond*, *Cyan / Turquoise*, *Vert Émeraude*, *Ambre / Or*, *Orange / Cuivré*, *Rouge / Carmin*, *Violet / Améthyste*).
   - Vignette `58×58 px` affichant dynamiquement l'**icône officielle App Store de l'application active** (ou le badge du modèle *IPHONE*, *IPAD*, *IPAD AIR*, *IPAD PRO*, *IPAD MINI*, *MAC*), jauge de progression colorée, retours visuels tactiles (`.is-triggered`, `.is-refreshing`, `.is-confirmed` avec protection anti-double-clic) et **4 onglets interactifs** (*Contrôles*, *Apps*, *Appareils*, *Sécurité / PIN*).
   - **Compatibilité Kiosk TV 10-Foot (`altTvDashboard`)** native via `getKioskWidgetData()`.

5. **Synergie native avec `Alt Vie Scolaire (Pronote)` (`altPronote`) & `Alt Vie Scolaire (Educartable)` (`altEducartable`)** :
   - Associez `altPronote` / `altEducartable` et `altIos` dans un scénario Jeedom pour verrouiller automatiquement les applications de divertissement et jeux sur l'iPhone/iPad tant que les devoirs ne sont pas faits (les applications *PRONOTE* et *Educartable* restant toujours autorisées sur l'appareil !).

---

## Architecture Hybride 100 % Autonome en 3 Canaux (Apple ↔ Jeedom)

Contrairement aux consoles de jeux, Apple chiffre son système interne *Screen Time* de bout en bout sans API Web directe. Le plugin **Alt Contrôle Parental (iPhone & iPad)** combine **3 canaux natifs 100 % autonomes** (sans dépendre d'aucun service tiers) :

### 📱 Canal 1 - Le Pont « Raccourcis iOS / iPadOS » (*Apple Shortcuts Bridge*) & Sceau `SHA-256`
- **Suivi temps réel & Verrouillage d'écran natif (`Lock Screen`)** :
  - Utilise l'application officielle **Raccourcis (*Shortcuts*)** préinstallée sur tous les iPhone et iPad (avec une automatisation silencieuse *« Quand l'app est ouverte »* → *« Exécuter immédiatement sans notifier »*).
  - À chaque ouverture d'application, l'iPhone/iPad interroge en `< 50 ms` le Webhook local ou externe de votre box Jeedom (`jeeIos.php`).
  - Si le quota journalier est épuisé, si l'appareil est verrouillé (`0 min`) ou si l'heure du coucher est atteinte, Jeedom répond `"lock_screen": true` et le Raccourci exécute immédiatement l'action native iOS **`Verrouiller l'écran`**.
- **Parade Anti-Mode Avion & Bouclier Anti-Sabotage (`Raccourcis` / `Fichiers`)** :
  - Le Raccourci désactive automatiquement le Mode Avion et réactive le Wi-Fi avant d'interroger Jeedom.
  - En incluant l'application **`Raccourcis`** et **`Fichiers`** dans la liste des applications déclenchant l'automatisation, toute tentative de l'enfant d'ouvrir *Raccourcis* (en ligne comme hors-ligne) verrouille instantanément l'écran en `< 0,1 s` tant que le parent n'a pas cliqué sur **`Déverrouiller Maintenance Parent (5 min)`** dans Jeedom !
- **Mode Déplacement Hors-Ligne (Voiture / Train / iPad Wi-Fi seul) scellé par empreinte `SHA-256`** :
  - En mode normal (Wi-Fi maison ou 4G/5G), **aucun fichier local n'est requis** : seul le compteur du serveur Jeedom fait foi.
  - Pour les déplacements hors réseau (ex. iPad Wi-Fi en voiture), Jeedom génère un paquet de quota signé par une empreinte cryptographique **`SHA-256`** (`SHA-256(Clé secrète | Date | Limite | Temps joué)`).
  - En voyage sans connexion, le Raccourci iOS vérifie et recalcule cette empreinte via la brique native d'Apple **`Générer le hachage (SHA-256)`**. Si l'enfant modifie un seul chiffre dans le fichier JSON local, la signature `SHA-256` devient invalide : le Raccourci verrouille immédiatement l'iPad et remonte une **`Alerte falsification SHA-256`** à Jeedom dès le retour du Wi-Fi !

### ☁️ Canal 2 - Le Cloud Apple iCloud (`Localiser / Find My` & Partage Familial)
- **Découverte automatique en 1 clic** de tous les **iPhone, iPad (Normal / Air / Pro / mini) et Mac** associés à votre compte Apple (validation 2FA unique à 6 chiffres dans l'Assistant Jeedom).
- **Télémétrie matérielle continue** : remontée du **niveau de batterie (`%`)**, de l'**état de charge** (*En charge ⚡*, *Sur batterie*, *Batterie pleine*) et de la **présence**.
- **Action parentale `Faire sonner l'appareil` (*Play Sound*)** : fait sonner l'iPhone ou l'iPad à distance même s'il est en mode Silencieux.

### 🏠 Canal 3 - La Détection 100 % Locale LAN Apple (`TCP 62078 lockdownd` / AirPlay)
- **Scanner Réseau Local sans Internet** : détecte sur votre Wi-Fi local les iPhone, iPad et Mac via le port système exclusif Apple **`TCP 62078` (`lockdownd` / synchronisation Wi-Fi iOS)** et `TCP 7000` (AirPlay / Mac), assurant le suivi de présence au domicile même en cas de coupure Internet.

### 📊 Tableau récapitulatif des 3 Canaux

| Fonctionnalité | Canal 1 (Pont Raccourcis iOS + `SHA-256`) | Canal 2 (Cloud Apple iCloud) | Canal 3 (Local LAN `62078`) |
| :--- | :---: | :---: | :---: |
| **Découverte auto des iPhone / iPad / Mac** | Auto-création 1 clic | ✅ Oui (Cloud Apple) | ✅ Oui (Scan LAN Wi-Fi) |
| **Niveau de batterie (`%`) & État de charge** | ✅ Oui (lors des Webhooks) | ✅ Oui (En continu) | - |
| **Application / Jeu ouvert en direct + Icône App Store** | ✅ Oui (Temps réel `< 1 s`) | - | - |
| **Verrouillage immédiat de l'écran (`Lock Screen`)** | ✅ Oui (Action native iOS) | ✅ Mode Perdu iCloud | - |
| **Fonctionnement en voiture sans réseau (iPad Wi-Fi)** | ✅ Oui (Cache scellé `SHA-256`) | - | - |
| **Faire sonner l'iPhone/iPad (même en silencieux)** | ✅ Alerte vocale Siri | ✅ Oui (*Find My Sound*) | - |
| **Présence domicile 100 % locale sans Internet** | ✅ Webhook LAN local | ❌ Cloud requis | ✅ Oui (`TCP 62078`) |

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans les scénarios Jeedom, chaque commande s'appelle via la syntaxe `#[Objet][Équipement][Nom de la commande]#` :
- Les commandes **`info`** s'utilisent en **déclencheurs** d'événements ou dans des conditions **`SI`** (ex. `#[Maison][iPad Léo][Temps restant aujourd'hui]# <= 10` ou `#[Maison][iPhone Emma][Alerte falsification SHA-256 / Contournement]# == 1`).
- Les commandes **`action`** s'exécutent dans les blocs **`ACTION`** : sans argument pour `action / other`, avec une valeur numérique (`#slider#`) pour `action / slider`, ou via le champ **Message** (`#message#`, avec repli automatique sur `#title#`) pour `action / message`.

### Équipement : Appareil Apple Enfant (`iPhone`, `iPad`, `iPad Air`, `iPad Pro`, `iPad mini` & `Mac`)

Chaque appareil Apple supervisé expose l'ensemble des commandes suivantes, créées automatiquement par `postSave()` :

#### 1. Commandes d'Information - Identité, Présence Réseau, Batterie & Statut

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Statut connexion** | `online` | `info / binary` | `1` si la synchronisation avec l'appareil / iCloud est opérationnelle, `0` sinon. |
| **État matériel / Réseau** | `device_power_state` | `info / string` | État réseau et activité remontés (ex. `Actif`, détection Wi-Fi LAN `TCP 62078` ou Webhook Raccourcis). |
| **Appareil actif** | `device_awake` | `info / binary` | `1` lorsque l'appareil est actif / déverrouillé sur le réseau ou en session d'application, `0` au repos. |
| **Batterie** | `battery_level` | `info / numeric` | Niveau de batterie en `%` (`0` à `100`, type générique Jeedom `BATTERY`). |
| **État de charge** | `battery_status` | `info / string` | État d'alimentation (ex. `En charge`, `Sur batterie`, `Batterie pleine`). |
| **Présence / Localisation** | `location_label` | `info / string` | Libellé de présence ou zone détectée via LAN / iCloud (ex. `Domicile`, `En déplacement`). |
| **Statut contrôle parental** | `status_label` | `info / string` | Libellé synthétique en français (ex. `Temps disponible`, `En cours : YouTube`, `Bientôt écoulé (10 min)`, `Temps écoulé (Verrouillage écran)`, `Heure du coucher`, `Appareil verrouillé (0 min)`, `Temps libre (Illimité)`). |
| **Code statut** | `status_code` | `info / string` | Code technique stable idéal pour les tests `SI` en scénario : `idle`, `active`, `warning`, `limit_reached`, `bedtime`, `locked`, `unlimited` *(non visible par défaut sur la tuile)*. |
| **Modèle d'appareil** | `device_model` | `info / string` | Modèle Apple détecté ou sélectionné (ex. `iPhone`, `iPad`, `iPad Air`, `iPad Pro`, `iPad mini`, `Mac`). |
| **Famille d'appareil** | `device_family` | `info / string` | Famille matérielle : `iPhone`, `iPad` ou `Mac`. |
| **Profil utilisateur** | `owner_name` | `info / string` | Prénom ou profil de l'enfant / membre de la famille Apple associé à l'équipement. |
| **Version système** | `os_version` | `info / string` | Version d'iOS, iPadOS ou macOS remontée *(non visible par défaut)*. |
| **Dernière synchronisation** | `last_sync` | `info / string` | Horodatage de la dernière remontée Webhook, LAN ou iCloud (`JJ/MM/AAAA HH:MM`). |

#### 2. Commandes d'Information - Temps d'Écran, Quotas, Coucher & Intégrité `SHA-256`

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Temps d'écran aujourd'hui** | `time_played_today` | `info / numeric` | Durée cumulée d'utilisation du jour en `min` (`≥ 0`). |
| **Temps d'écran aujourd'hui (formaté)** | `time_played_today_fmt` | `info / string` | Durée du jour formatée pour affichage ou notification (ex. `1h 30m` ou `45 min`). |
| **Temps restant aujourd'hui** | `time_remaining_today` | `info / numeric` | Temps restant autorisé aujourd'hui en `min` (`0` si épuisé/verrouillé, `-1` en mode illimité). |
| **Temps restant aujourd'hui (formaté)** | `time_remaining_today_fmt` | `info / string` | Temps restant lisible (ex. `25 min`, `0 min`, `Illimité`). |
| **Limite quotidienne active** | `daily_limit` | `info / numeric` | Quota journalier de base en `min` (`0` si verrouillé, `-1` si illimité). |
| **Limite quotidienne (formatée)** | `daily_limit_fmt` | `info / string` | Quota journalier formaté (ex. `2h 00m`, `0 min`, `Illimité`). |
| **Temps bonus accordé aujourd'hui** | `extra_playing_time` | `info / numeric` | Cumul des minutes bonus accordées sur la journée en cours en `min`. |
| **Verrouillage écran auto actif** | `suspend_software` | `info / binary` | `1` si le Raccourci iOS verrouille automatiquement l'écran (`Lock Screen`) en fin de quota, `0` en mode alerte seule. |
| **Heure du coucher** | `bedtime_alarm` | `info / string` | Horaire de couvre-feu actif au format `HH:MM` (ex. `21:00`) ou `Désactivée`. |
| **Heure du coucher (HHMM)** | `bedtime_alarm_num` | `info / numeric` | Horaire du coucher sous forme d'entier `HHMM` comparable à `#time#` dans Jeedom (ex. `2100`, ou `-1` si désactivée). |
| **Alarme du coucher active** | `bedtime_enabled` | `info / binary` | `1` si un couvre-feu du soir est actif, `0` sinon. |
| **Mode Maintenance Parent actif** | `parent_maintenance_active` | `info / binary` | `1` pendant la fenêtre temporaire de 5 minutes autorisant l'ouverture de l'application *Raccourcis* / *Fichiers*, `0` lorsque le Bouclier Anti-Sabotage est armé. |
| **Alerte falsification SHA-256 / Contournement** | `tamper_detected` | `info / binary` | Passe à `1` si le sceau cryptographique `SHA-256` du paquet hors-ligne a été altéré ou en cas de tentative de contournement détectée (`0` si intègre). Idéal en déclencheur d'alerte parentale. |
| **Code PIN parental** | `pin_code` | `info / string` | Code PIN parental enregistré sur le profil de l'équipement *(non visible par défaut)*. |

#### 3. Commandes d'Information - Applications & Jeux Actifs

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Application / Jeu principal** | `current_app_name` | `info / string` | Nom de l'application ou du jeu actuellement ouvert / principal du jour (ex. `YouTube`, `Roblox`, `TikTok`, ou `Aucune application ouverte`). |
| **Icône App Store (URL)** | `current_app_image` | `info / string` | URL de l'icône officielle haute résolution Apple App Store de l'application active *(non visible par défaut)*. |
| **Catégorie application principale** | `current_app_category` | `info / string` | Catégorie App Store de l'application principale (ex. `Jeux`, `Divertissement`, `Réseaux sociaux`, `Applications`). |
| **Temps sur l'application principale** | `current_app_time` | `info / numeric` | Temps passé aujourd'hui sur l'application principale en `min`. |
| **Applications utilisées aujourd'hui** | `apps_today_count` | `info / numeric` | Nombre distinct d'applications ou jeux ouverts aujourd'hui. |
| **Jours actifs ce mois-ci** | `monthly_play_days` | `info / numeric` | Nombre de jours d'activité comptabilisés sur le mois en cours. |
| **Temps d'écran ce mois-ci** | `monthly_play_time` | `info / numeric` | Temps d'écran cumulé sur le mois en cours en `min`. |
| **Catalogue des applications du jour (JSON)** | `apps_today_json` | `info / string` | Tableau JSON détaillant chaque application ouverte aujourd'hui (nom, catégorie, icône, durée) *(non visible par défaut)*. |
| **Appareils de la famille Apple (JSON)** | `family_devices_json` | `info / string` | Tableau JSON des appareils Apple du compte familial (modèle, batterie, présence) *(non visible par défaut)*. |

#### 4. Commandes d'Action - Quotas, Bonus, Verrouillage, Coucher, Find My & Bouclier Raccourcis

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Rafraîchir** | `refresh` | `action / other` | Force une synchronisation immédiate de l'état de l'appareil (profil local, LAN `TCP 62078` et iCloud). |
| **Bonus +15 min** | `add_bonus_15` | `action / other` | Ajoute immédiatement `+15 min` de temps d'écran bonus pour la journée en cours. |
| **Bonus +30 min** | `add_bonus_30` | `action / other` | Ajoute immédiatement `+30 min` de temps d'écran bonus pour la journée en cours. |
| **Bonus +60 min** | `add_bonus_60` | `action / other` | Ajoute immédiatement `+60 min` de temps d'écran bonus pour la journée en cours. |
| **Ajouter temps bonus (min)** | `add_bonus_custom` | `action / slider` | Paramètre `#slider#` de `5` à `180` (`min`) : ajoute une durée personnalisée de temps bonus sur la journée *(non visible par défaut)*. |
| **Mode illimité aujourd'hui** | `unlock_unlimited_today` | `action / other` | Bascule l'appareil en temps libre illimité (`daily_limit = -1`) jusqu'à minuit (ex. week-end ou vacances). |
| **Verrouiller aujourd'hui (0 min)** | `lock_device_today` | `action / other` | Coupe immédiatement l'accès aux applications/jeux pour la journée (`0 min`, verrouillage `Lock Screen` à chaque ouverture d'app hors applications scolaires autorisées). |
| **Définir limite quotidienne (min)** | `set_daily_limit` | `action / slider` | Paramètre `#slider#` de `0` à `360` (`min`) : fixe le quota journalier de référence (ex. `60` en semaine, `120` le mercredi). |
| **Activer verrouillage écran auto (Fin de temps)** | `suspend_software_on` | `action / other` | Active le renvoi automatique sur l'écran verrouillé iOS/iPadOS (`Lock Screen`) dès que le quota est épuisé ou au coucher. |
| **Désactiver verrouillage écran auto (Alerte seule)** | `suspend_software_off` | `action / other` | Désactive le verrouillage forcé de l'écran en fin de temps (conserve uniquement l'alerte/notification). |
| **Définir heure du coucher (HH:MM)** | `set_bedtime` | `action / message` | Paramètre `#message#` (ou `#title#`) au format `HH:MM` (ex. `21:00`, défaut `21:00`) : active et règle le couvre-feu nocturne. |
| **Désactiver heure du coucher** | `disable_bedtime` | `action / other` | Désactive l'alarme et le blocage d'heure du coucher (`bedtime_enabled = 0`). |
| **Faire sonner l'appareil (iCloud Find My)** | `play_sound` | `action / other` | Déclenche à distance la sonnerie officielle *Localiser (iCloud Find My)* sur l'iPhone/iPad/Mac, même en mode Silencieux / Vibreur. |
| **Déverrouiller Maintenance Parent (5 min - App Raccourcis)** | `enable_parent_maintenance` | `action / other` | Désarme temporairement pendant `300 s` (`5 min`) le Bouclier Anti-Sabotage afin de permettre au parent d'éditer les automatisations dans *Raccourcis* ou *Fichiers*. |
| **Modifier code PIN parental** | `set_pin_code` | `action / message` | Paramètre `#message#` (ou `#title#`) : met à jour le code PIN parental du profil (ex. `2580`) *(non visible par défaut)*. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Heure d'Étude & Mode Concentration Automatique
- **Déclencheur** : Période d'étude ou devoirs non complétés après l'école.
- **Action & Synergie** : Bascule forcée des iPhone et iPad en mode Ne pas déranger / Étude tant que les devoirs ne sont pas achevés.
- **Plugins complémentaires associés** :
  - [Alt Vie Scolaire (Pronote)](https://alt-erre.github.io/jeedom-docs/altPronote/) & [Alt Vie Scolaire (Educartable)](https://alt-erre.github.io/jeedom-docs/altEducartable/) : détection de devoirs scolaires en attente.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : lumière bureau blanche stimulante.

### 2. Plafond Global de Temps d'Écran Multi-Plateformes
- **Déclencheur** : Dépassement d'un seuil de jeu cumulé sur console.
- **Action & Synergie** : Déduction du temps passé sur console du forfait d'écran disponible sur tablette.
- **Plugins complémentaires associés** :
  - [Alt Contrôle Parental (Nintendo Switch)](https://alt-erre.github.io/jeedom-docs/altSwitch/) : temps d'écran console nomade.
  - [Alt Contrôle Parental (PlayStation)](https://alt-erre.github.io/jeedom-docs/altPlaystation/) & [Alt Contrôle Parental (Xbox)](https://alt-erre.github.io/jeedom-docs/altXbox/) : temps d'écran salon.

### 3. Arrivée Géolocalisée & Déverrouillage Sans Contact
- **Déclencheur** : Rapprochement de l'iPhone du domicile et connexion Wi-Fi.
- **Action & Synergie** : Détection de retour au domicile par franchissement de zone et présence Wi-Fi locale.
- **Plugins complémentaires associés** :
  - [Alt Radar & Sécurité Réseau](https://alt-erre.github.io/jeedom-docs/altNetGuard/) : validation de présence réseau.
  - [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) : déverrouillage de la porte d'entrée.
  - [Alt Électromobilité & Charge (Tesla)](https://alt-erre.github.io/jeedom-docs/altTesla/) : climatisation habitacle.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 3.5, 4.3 et 4.8) :

- **Protection absolue des secrets et jetons (Art. 4.3 - Zéro secret dans `ps aux` ni dans les logs)** :
  - Les jetons Webhook dédiés par équipement (`webhook_token`), les clés secrètes de hachage `SHA-256` (`offline_salt`) et les sessions iCloud sont stockés exclusivement en local sur votre box Jeedom dans `data/profiles/` avec des permissions système strictes **`chmod 0600`** et un fichier **`.htaccess` (`Require all denied`)** interdisant tout accès HTTP direct.
  - Le Webhook Raccourcis iOS (`core/php/jeeIos.php`) utilise un jeton aléatoire isolé propre à chaque équipement (et jamais la clé API globale de Jeedom).
  - Les échanges entre le moteur PHP Jeedom et le worker Python isolé (`resources/venv`) passent exclusivement par un fichier JSON temporaire dans `jeedom::getTmpFolder('altIos')` verrouillé en `0600` et supprimé immédiatement après exécution (`@unlink`). Aucun mot de passe, jeton, code PIN ou clé API n'apparaît jamais dans la liste des processus (`ps aux`) ni dans les logs Jeedom.
  - Toutes les données et fichiers de profils sont intégralement supprimés lors de la suppression de l'équipement ou de la désinstallation du plugin.
- **Pause nocturne intelligente (23h00 – 06h00)** :
  - Le plugin suspend les interrogations Cloud iCloud automatiques la nuit (23h00 – 06h00) pour préserver la batterie des appareils et respecter les serveurs Apple, tout en laissant les Webhooks temps réel Raccourcis iOS et les scénarios actifs à tout moment.

---

## Auteur & Licence

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Copyright** : © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Apple Inc.).
- **Licence** : Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.
