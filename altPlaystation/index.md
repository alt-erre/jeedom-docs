# Plugin Jeedom - Alt Contrôle Parental (PlayStation) (`altPlaystation`)

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés  
**Catégorie :** Multimédia / Jeux Vidéo & Contrôle Parental  

---

## Présentation

Le plugin **Alt Contrôle Parental (PlayStation)** (`altPlaystation`) permet d'intégrer, de superviser et de piloter le **Contrôle Parental officiel PlayStation Family**, l'activité **PlayStation Network (PSN)** ainsi que l'état matériel **réseau local (DDP UDP)** directement dans **Jeedom** pour l'ensemble de la gamme de consoles **Sony PlayStation** :
- **PlayStation 5** *(Standard & Édition Numérique)*
- **PlayStation 5 Slim**
- **PlayStation 5 Pro**
- **PlayStation 4 & PlayStation 4 Pro**

Grâce à son **Assistant d'Appairage SSO Sony (`npsso`)** et son **Scanner Réseau Local DDP**, le plugin découvre automatiquement les profils enfants supervisés (**PlayStation Family**) ainsi que votre profil PSN principal, remonte le **temps joué aujourd'hui**, le **temps restant**, le **jeu en cours ou dernier jeu lancé (avec sa jaquette officielle haute résolution)**, les **trophées PSN** et l'**état électrique temps réel sur le réseau local (`Allumée`, `Mode Repos`, `Éteinte`)**, et vous permet d'**agir instantanément depuis Jeedom ou vos scénarios** (ajout de temps bonus `+15 / +30 / +60 min`, mode illimité pour la journée, verrouillage immédiat `0 min`, déconnexion forcée en fin de temps, heure du coucher, niveau d'âge PEGI et réveil réseau *Wake-on-LAN / DDP*).

---
### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Alliance unique détection locale LAN / Wake-on-LAN et Cloud PlayStation Family** : supervision complète des consoles **PS5, PS5 Pro et PS4** combinant la rapidité de la présence locale (UDP DDP ports 9302/987 et Wake-on-LAN) et la finesse du contrôle parental officiel avec repli hors-ligne automatique en cas de coupure Internet.
- **Suivi en direct du temps joué et restant** : compteurs journaliers cumulatifs persistants résilients aux redémarrages de Jeedom (persistance de niveau 1 anti-oubli sur Jeedom Luna).
- **Gestion dynamique du temps bonus & couvre-feu** : ajout instantané de temps de jeu supplémentaire (+15 min, +30 min, +60 min ou curseur libre), verrouillage immédiat (0 min), déconnexion forcée du compte en fin de quota et respect des plages horaires de coucher.
- **Télémétrie de jeu en direct avec jaquettes officielles** : affichage du titre lancé (`running-app-name`), identifiant du jeu et jaquette officielle haute résolution mise en cache localement, avec suivi des trophées débloqués.
- **Synergie éducative avec la vie scolaire** : possibilité de débloquer ou conditionner automatiquement l'accès à la console à la validation des devoirs scolaires dans `altPronote` ou `altEducartable`.

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis :**
  - **Pour les fonctions Cloud (Contrôle Parental PlayStation Family, Trophées, Historique PSN) :** compte Sony PlayStation (Chef de famille / Parent) avec récupération du jeton SSO `npsso` via l'assistant intégré.
  - **Pour les fonctions 100 % Locales LAN (état électrique temps réel, détection du jeu en direct, réveil WoL et mise en veille Standby LAN) :** console sur le même réseau local que Jeedom (UDP port `9302` sur PS5 / `987` sur PS4) et option *Lecture à distance (Remote Play)* activée sur la console pour l'association PIN locale.
- **Matériel physiquement testé et validé par l'auteur :**
  - **Console Sony PlayStation 5 (PS5)**.
- **Autres consoles compatibles (même protocole DDP LAN & API PlayStation Family) :**
  - **PlayStation 5** (Standard, Édition Numérique, PS5 Slim, PS5 Pro) et **PlayStation 4** (Standard, PS4 Slim, PS4 Pro).

---

## Fonctionnalités Clés

1. **Suivi du Temps d'Écran & des Quotas Journaliers (PlayStation Family & PSN)** :
   - `Temps joué aujourd'hui` (en minutes et formaté `1h 30m`) et `Temps restant aujourd'hui` (en minutes et formaté).
   - `Limite quotidienne active` (en minutes ou `Illimité`) et `Temps bonus accordé aujourd'hui`.
   - Statut synthétique temps réel : *Prête à jouer*, *En session de jeu*, *Temps disponible*, *Bientôt écoulé (≤ 15 min)*, *Temps écoulé (Déconnexion auto / Notification)*, *Heure du coucher atteinte*, *Console verrouillée (0 min)*, *Temps libre (Sans limite)*.

2. **Pilotage Instantané & Temps Bonus (Scénarios & Dashboard)** :
   - **Boutons de temps bonus** : `Bonus +15 min`, `Bonus +30 min`, `Bonus +60 min`, `Ajouter temps bonus (slider)` et **`Mode illimité aujourd'hui`**.
   - **Verrouillage immédiat** : commande `Verrouiller aujourd'hui (0 min)` qui passe la limite du jour à `0 min` et active la déconnexion automatique de la session (idéal pour l'heure des devoirs ou du repas).
   - **Curseur de quota journalier** : commande `Définir limite quotidienne (min)` de `0` à `360 min` par pas de 15 minutes.
   - **Action en fin du temps imparti** : commandes `Activer déconnexion forcée (Fin de temps)` (`FORCE_LOGOUT`) et `Désactiver déconnexion forcée (Notification seule)` (`NOTIFY_ONLY`).
   - **Heure du coucher (*Window End*)** : commandes `Définir heure du coucher (HH:MM)` (ex. `21:00`), `Désactiver heure du coucher` et info numérique `Heure du coucher (HHMM)` (`2100`) pour vos scénarios Jeedom.
   - **Restriction d'âge PEGI** : lecture et commande `Définir niveau d'âge PEGI (1 à 11)`.

3. **Suivi des Jeux Lancés, des Profils Famille & des Trophées PSN** :
   - Remontée du **jeu principal / actif**, de sa **jaquette officielle PS5 / PS4** et du temps cumulé par titre.
   - Catalogue des **jeux récents** avec plateforme (`PS5` / `PS4`), durée totale de jeu, nombre de sessions et date de dernière partie (*Aujourd'hui*, *Hier*, `JJ/MM`).
   - Détail des **membres de la famille PlayStation** (statut en ligne, rôle *Enfant* / *Chef de famille*, avatar et jeu actif).
   - Suivi du **Niveau Trophées PSN** et du détail des trophées (*Platine*, *Or*, *Argent*, *Bronze*).

4. **Détection & Réveil Réseau Local LAN (Protocole DDP UDP `9302` PS5 / `987` PS4 - Optionnel)** :
   - Lorsque l'adresse IP locale de la console PS5 / PS4 est renseignée (ou découverte via le bouton **Scanner LAN**), le plugin interroge directement la console en UDP local pour remonter instantanément son **état matériel** (`Allumée (En ligne LAN)` code `200`, `Mode Repos (Veille LAN)` code `620`, `Éteinte`), le **titre en cours d'exécution en direct** et permet de sortir la console de veille via la commande **`Réveiller console (Wake-on-LAN / DDP)`**.

5. **Widget Personnalisé « Dark Glass » (`alt-erre`) Dashboard & Mobile** :
   - Architecture unifiée **Dark Glass** supportant **9 thèmes de couleur** (*Noir / Dark Glass*, *Blanc / Light Glass*, *Bleu Profond*, *Cyan / Turquoise*, *Vert Émeraude*, *Ambre / Or*, *Orange / Cuivré*, *Rouge / Carmin*, *Violet / Améthyste*).
   - Vignette `58×58 px` affichant dynamiquement la **jaquette du jeu actif** (ou le badge du modèle *PS5*, *PS5 SLIM*, *PS5 PRO*, *PS4*, *PS4 PRO*), jauge de progression colorée, retours visuels tactiles (`.is-triggered`, `.is-refreshing`, `.is-confirmed` avec protection anti-double-clic) et **4 onglets interactifs** (*Contrôles*, *Jeux*, *Profils*, *Trophées / LAN*).

6. **Synergie native avec `Alt Vie Scolaire (Pronote)` (`altPronote`)** :
   - Associez `altPronote` et `altPlaystation` dans un scénario Jeedom pour conditionner automatiquement l'accès à la console PS5 / PS4 à la réalisation des devoirs scolaires !

---

## Architecture Hybride : Ce qui est 100 % Local (LAN) vs Ce qui dépend d'Internet (Cloud Sony)

Le plugin **Alt Contrôle Parental (PlayStation)** combine deux canaux complémentaires - le **protocole réseau local UDP DDP / Wake-on-LAN** et les **API Cloud Sony (PlayStation Family & PlayStation Network)** - avec un **mode repli LAN automatique** en cas de coupure Internet.

### 🏠 1. Fonctionnalités 100 % Locales (Réseau LAN - Sans Internet)

Lorsque l'adresse IP locale de la console PS5 / PS4 est renseignée (ou découverte via le bouton **Scanner LAN**), les fonctions suivantes s'exécutent **intégralement sur votre réseau local**, sans aucune dépendance à Internet ni aux serveurs Sony :

- **Découverte automatique des consoles sur le LAN (`Scanner LAN`)** : scan par broadcast UDP local sur le port `9302` (PS5 / PS5 Slim / PS5 Pro - protocole DDP `00030010`) et le port `987` (PS4 / PS4 Pro - protocole DDP `00020020`).
- **État électrique matériel en temps réel (`console_power_state` & `console_awake`)** :
  - `Allumée (En ligne LAN)` (réponse DDP `HTTP/1.1 200 Ok`),
  - `Mode Repos (Veille LAN)` (réponse DDP `HTTP/1.1 620 Server Standby`),
  - `Éteinte / Hors-ligne LAN` (aucune réponse UDP locale).
- **Détection en direct du jeu ou de l'application en cours (`current_game_name`)** : lecture directe des en-têtes locaux `running-app-name` et `running-app-titleid` diffusés par la console sur le LAN.
- **Identification matérielle locale** : récupération du nom d'hôte (`host-name`), du modèle (`host-type` : `PS5` / `PS4`), de l'identifiant matériel (`host-id` / numéro de série) et de la version système (`system-version`).
- **Réveil à distance de la console (`wake_console`)** : envoi local du *Magic Packet Wake-on-LAN* (UDP ports `9` et `7`) et du paquet `DDP WAKEUP` authentifié (UDP ports `9302` et `987`).
- **Association locale par Code PIN à 8 chiffres (*Lecture à distance / Remote Play LAN*) & Mise en veille (`standby_console`)** :
  - Depuis l'onglet 2 de l'**Assistant Compte PlayStation** (*Paramètres → Système → Lecture à distance → Associer un périphérique* sur la PS5 / PS4), associez une seule fois la console avec son code PIN à 8 chiffres.
  - Active la commande **`Mettre en veille la console (Standby LAN)`** (`standby_console`) et le bouton **Veille (<i class="fas fa-moon"></i>)** du widget sur **tous les comptes (Adultes comme Enfants, sans dépendre de PlayStation Family)**.
  - Active la **mise en veille automatique sur le LAN** dès que le temps restant journalier tombe à `0 min`, que l'heure du coucher est atteinte ou lors d'un clic sur **`Verrouiller aujourd'hui (0 min)`** !
- **Compteur de temps de jeu & règles parentales locales (Mode LAN autonome / Repli hors-ligne)** : suivi du temps joué dans la journée par mesure des sessions actives DDP sur le LAN, calcul du temps restant, gestion des quotas locaux, ajout de temps bonus (`+15 / +30 / +60 min`), verrouillage `0 min` et alarme d'heure du coucher.

### 🌐 2. Fonctionnalités dépendantes d'Internet (Cloud Sony PSN & PlayStation Family)

Les fonctions suivantes nécessitent une connexion Internet active et un compte PlayStation (`npsso`) :

- **Authentification SSO & Renouvellement OAuth2** : échange initial du jeton `npsso` et rafraîchissement automatique du `refresh_token` auprès de `ca.account.sony.com`.
- **Contrôle Parental officiel PlayStation Family (`OhanaClient`)** :
  - Lecture et modification à distance des restrictions sur les **comptes enfants supervisés** : quota journalier Cloud, ajout de temps bonus, verrouillage `0 min`, mode illimité, heure du coucher (`windowEnd`), action en fin de temps (`FORCE_LOGOUT` / `NOTIFY_ONLY`) et niveau d'âge PEGI (`1` à `11`).
  - *Note technique :* Sur l'écosystème PlayStation, l'application effective d'une restriction ou la déconnexion forcée de la session d'un enfant sur la console passe obligatoirement par les serveurs Cloud de Sony.
- **Historique de la bibliothèque PSN, Temps cumulés & Trophées (`m.np.playstation.com`)** :
  - Liste des 15 derniers jeux joués avec leur durée totale cumulée sur le PSN et leur nombre de sessions.
  - Niveau et compteurs détaillés des **Trophées PSN** (*Platine*, *Or*, *Argent*, *Bronze*).
  - Présence en ligne Cloud (y compris lorsque le joueur se connecte sur une console hors du domicile).
- **Jaquettes officielles haute résolution & Avatars PSN** : images chargées depuis les CDN officiels Sony (`image.api.playstation.com`).

### 📊 Tableau récapitulatif (Local LAN vs Cloud Internet)

| Fonctionnalité | 100 % Local (LAN DDP / WoL) | Cloud Internet (PSN / Family) | Comportement si Internet est coupé |
| :--- | :---: | :---: | :--- |
| Scan & découverte des consoles PS5 / PS4 sur le réseau | ✅ Oui (UDP `9302` / `987`) | ❌ Non requis | Fonctionne à 100 % en local |
| État électrique temps réel (`Allumée`, `Mode Repos`, `Éteinte`) | ✅ Oui (DDP `200` / `620`) | ❌ Non requis | Fonctionne à 100 % en local |
| Nom & ID du jeu en cours d'exécution sur la console | ✅ Oui (`running-app-name`) | ✅ Oui (Présence PSN) | Remonté en direct via le LAN DDP |
| Réveil de la console en Mode Repos (`wake_console`) | ✅ Oui (WoL + `DDP WAKEUP`) | ❌ Non requis | Fonctionne à 100 % en local |
| Mise en veille manuelle ou auto à `0 min` (`standby_console`) | ✅ Oui (Remote Play / DDP LAN) | ✅ Oui (Family sur compte Enfant) | Mise en veille LAN active (tous comptes Adultes & Enfants) |
| Compteur de temps joué aujourd'hui & Temps restant | ✅ Oui (Compteur session LAN) | ✅ Oui (Family + Delta PSN) | Bascule automatiquement sur le compteur LAN |
| Quotas, Bonus `+15/+30/+60`, Coucher (Scénarios Jeedom) | ✅ Oui (Moteur local Jeedom) | ✅ Oui (PlayStation Family) | Règles et statuts mis à jour localement dans Jeedom |
| Déconnexion forcée Cloud de la session enfant par Sony | ❌ Non (Cloud Sony requis) | ✅ Oui (PlayStation Family) | Remplacée en local par la Mise en veille auto LAN (`Standby`) |
| Trophées PSN, Temps cumulés globaux & Jaquettes CDN | ❌ Cache local uniquement | ✅ Oui (API PSN & CDN Sony) | Conserve en cache le dernier snapshot Cloud connu |

### 🛡️ 3. Mode Repli LAN Automatique (Résilience Hors-Ligne)

Si votre connexion Internet ou les serveurs Sony PlayStation Network deviennent temporairement indisponibles (ou si vous configurez une console uniquement par son adresse IP locale sans compte PSN) :
- Le worker Python bascule automatiquement et sans erreur en **Mode Repli LAN (`lan_fallback` / `lan_only`)**.
- L'état d'alimentation (`Allumée`, `Mode Repos`, `Éteinte`), le jeu en cours (`running-app-name`), le temps joué aujourd'hui et les règles parentales locales continuent d'être mis à jour à chaque cycle.
- Les derniers profils famille, historiques de jeux et trophées récupérés avant la coupure sont préservés grâce au cache local sécurisé (`cached_cloud_snapshot` chiffré/verrouillé en `0600`).

---

## Appairage Rapide Compte PlayStation (3 étapes)

1. Dans Jeedom (*Plugins → Multimédia → Alt Contrôle Parental (PlayStation)*), cliquez sur **Assistant Compte PlayStation**.
2. Cliquez sur **« 1. Ouvrir PlayStation.com et me connecter »** et connectez-vous avec votre **compte Chef de Famille / Parent PlayStation** (celui lié à l'application mobile *PlayStation Family* ou *PlayStation App*).
3. Cliquez sur **« 2. Ouvrir la page du jeton SSO Sony (`ca.account.sony.com/api/v1/ssocookie`) »**, copiez la ligne JSON affichée (`{"npsso":"..."}`), collez-la dans l'Étape 3 de Jeedom et cliquez sur **« 3. Valider & Découvrir mes Profils / Consoles PlayStation »**.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans les scénarios Jeedom, chaque commande s'appelle via la syntaxe `#[Objet][Équipement][Nom de la commande]#` :
- Les commandes **`info`** s'utilisent en **déclencheurs** d'événements ou dans des conditions **`SI`** (ex. `#[Salon][PS5 Léo][Console allumée]# == 1` ou `#[Salon][PS5 Léo][Temps restant aujourd'hui]# <= 10`).
- Les commandes **`action`** s'exécutent dans les blocs **`ACTION`** : sans argument pour `action / other`, avec une valeur numérique (`#slider#`) pour `action / slider`, ou via le champ **Message** (`#message#`, avec repli sur `#title#`) pour `action / message`.

### Équipement : Profil Enfant / Console PlayStation (`PS5`, `PS5 Slim`, `PS5 Pro`, `PS4` & `PS4 Pro`)

Chaque équipement associe un profil **PlayStation Network / PlayStation Family** et, lorsque son IP locale est configurée, la supervision et le pilotage matériel local **LAN DDP / Remote Play** de la console :

#### 1. Commandes d'Information - État Réseau Cloud/LAN, Identité Console & Profil PSN

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Statut connexion Cloud PSN** | `online` | `info / binary` | `1` lorsque la synchronisation avec PlayStation Network / PlayStation Family (ou le repli LAN actif) est opérationnelle, `0` en cas d'erreur de communication. |
| **État matériel console (LAN)** | `console_power_state` | `info / string` | État électrique détecté en UDP DDP local (`Allumée (En ligne LAN)` code `200`, `Mode Repos (Veille LAN)` code `620`, `Éteinte / Hors-ligne LAN`, ou `Supervision Cloud PSN` sans IP locale). |
| **Console allumée** | `console_awake` | `info / binary` | `1` dès que la console est allumée sur le LAN (ou en session active PSN), `0` lorsqu'elle est en Mode Repos ou éteinte. Idéal en déclencheur d'ambiance gaming. |
| **Statut contrôle parental** | `status_label` | `info / string` | Statut lisible en français : `Prête à jouer`, `En session de jeu`, `Temps disponible`, `En jeu (Illimité)`, `Temps libre (Sans limite)`, `Bientôt écoulé (X min)`, `Temps écoulé (Déconnexion auto)`, `Temps écoulé (Notification)`, `Heure du coucher atteinte`, `Console verrouillée (0 min)`. |
| **Code statut** | `status_code` | `info / string` | Code technique stable pour les conditions `SI` : `idle`, `active`, `playing`, `unlimited`, `warning`, `limit_reached`, `bedtime`, `locked` *(non visible par défaut)*. |
| **Modèle de console** | `console_model` | `info / string` | Modèle détecté ou configuré (`PS5`, `PS5 Slim`, `PS5 Pro`, `PS4`, `PS4 Pro`). |
| **Génération console** | `console_generation` | `info / string` | Génération matérielle (`Gen 9 (PS5)` ou `Gen 8 (PS4)`). |
| **ID en ligne (PSN GamerTag)** | `online_id` | `info / string` | Identifiant en ligne PlayStation Network du joueur supervisé. |
| **Type de compte** | `account_role` | `info / string` | Rôle du profil dans la famille PlayStation (ex. `Compte Enfant supervisé`, `Chef de famille / Adulte`, `Compte PSN`). |
| **Niveau restriction d'âge (PEGI)** | `age_rating_level` | `info / string` | Niveau PEGI actif sur le compte enfant (ex. `PEGI 7`, `PEGI 12`, `PEGI 16`, `PEGI 18 (Niveau 9)`). |
| **Identifiant matériel / compte** | `serial_number` | `info / string` | Identifiant matériel `host-id` DDP de la console ou `accountId` PSN *(non visible par défaut)*. |
| **Version système** | `firmware_version` | `info / string` | Version logicielle du système PS5 / PS4 remontée via DDP LAN *(non visible par défaut)*. |
| **Dernière synchronisation** | `last_sync` | `info / string` | Horodatage de la dernière mise à jour (`JJ/MM/AAAA HH:MM`). |

#### 2. Commandes d'Information - Temps Joué, Quotas Journaliers & Couvre-Feu

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Temps joué aujourd'hui** | `time_played_today` | `info / numeric` | Temps de jeu cumulé sur la journée en `min` (`≥ 0`). |
| **Temps joué aujourd'hui (formaté)** | `time_played_today_fmt` | `info / string` | Temps joué du jour formaté (ex. `1h 25m` ou `40 min`). |
| **Temps restant aujourd'hui** | `time_remaining_today` | `info / numeric` | Temps de jeu restant autorisé aujourd'hui en `min` (`0` si épuisé/verrouillé, `-1` si illimité). |
| **Temps restant aujourd'hui (formaté)** | `time_remaining_today_fmt` | `info / string` | Temps restant lisible (ex. `15 min`, `0 min`, `Illimité`). |
| **Limite quotidienne active** | `daily_limit` | `info / numeric` | Quota quotidien de base en `min` (`0` si verrouillé, `-1` si sans limite). |
| **Limite quotidienne (formatée)** | `daily_limit_fmt` | `info / string` | Quota quotidien formaté (ex. `2h 00m`, `Illimité`). |
| **Temps bonus accordé aujourd'hui** | `extra_playing_time` | `info / numeric` | Total des minutes bonus accordées aujourd'hui en `min`. |
| **Déconnexion forcée active** | `suspend_software` | `info / binary` | `1` si la déconnexion forcée PlayStation Family (`FORCE_LOGOUT`) / mise en veille auto LAN en fin de temps est activée, `0` en mode notification seule (`NOTIFY_ONLY`). |
| **Heure du coucher** | `bedtime_alarm` | `info / string` | Heure limite de fin de jeu autorisée (`windowEnd`) au format `HH:MM` (ex. `21:00`) ou `Désactivée`. |
| **Heure du coucher (HHMM)** | `bedtime_alarm_num` | `info / numeric` | Heure du coucher convertie en entier `HHMM` pour comparaison directe avec `#time#` en scénario (ex. `2100`, ou `-1` si désactivée). |
| **Alarme du coucher active** | `bedtime_enabled` | `info / binary` | `1` si l'heure du coucher est activée, `0` sinon. |
| **Heure de début autorisée** | `window_start` | `info / string` | Heure d'ouverture de la plage de jeu matinale PlayStation Family (ex. `08:00`) *(non visible par défaut)*. |

#### 3. Commandes d'Information - Jeu en Cours, Historique & Trophées PSN

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Jeu principal / actif** | `current_game_name` | `info / string` | Titre du jeu en cours d'exécution en direct (`running-app-name` DDP LAN ou présence PSN) ou dernier jeu lancé (ex. `EA SPORTS FC`, `Fortnite`, `Astro Bot`). |
| **Jaquette du jeu principal (URL)** | `current_game_image` | `info / string` | URL de la jaquette officielle PS5 / PS4 du jeu actif *(non visible par défaut)*. |
| **Temps cumulé sur le jeu principal** | `current_game_time` | `info / numeric` | Durée totale cumulée sur le jeu principal en `min`. |
| **Joueur actif (PSN)** | `active_player_name` | `info / string` | Pseudo / Online ID du joueur actuellement actif ou associé au profil. |
| **Nombre de jeux récents** | `games_today_count` | `info / numeric` | Nombre de jeux présents dans l'historique récent du profil PSN. |
| **Titres joués récemment** | `monthly_play_days` | `info / numeric` | Nombre de titres distincts joués récemment sur le compte. |
| **Temps de jeu cumulé récent** | `monthly_play_time` | `info / numeric` | Temps de jeu cumulé sur les titres récents de la bibliothèque en `min`. |
| **Niveau Trophées PSN** | `trophy_level` | `info / numeric` | Niveau officiel de Trophées PlayStation Network du joueur (`≥ 1`). |
| **Total Trophées PSN** | `trophies_total` | `info / numeric` | Nombre total de trophées débloqués (Platine + Or + Argent + Bronze). |
| **Résumé Trophées PSN** | `trophies_summary` | `info / string` | Synthèse textuelle du niveau et de la répartition des trophées (ex. `Niv. 215 • 2P 18O 64A 190B`). |
| **Catalogue des jeux récents (JSON)** | `games_today_json` | `info / string` | Tableau JSON des derniers jeux joués (titre, plateforme `PS5`/`PS4`, jaquette, durée totale, nombre de sessions) *(non visible par défaut)*. |
| **Profils famille & joueurs (JSON)** | `players_today_json` | `info / string` | Tableau JSON des membres de la famille PlayStation (pseudo, rôle, statut en ligne, jeu en cours) *(non visible par défaut)*. |

#### 4. Commandes d'Action - Contrôle Parental, Temps Bonus, PEGI & Alimentation LAN

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Rafraîchir** | `refresh` | `action / other` | Interroge immédiatement la console en UDP DDP local ainsi que PlayStation Network / PlayStation Family. |
| **Bonus +15 min** | `add_bonus_15` | `action / other` | Octroie immédiatement `+15 min` de temps de jeu supplémentaire aujourd'hui. |
| **Bonus +30 min** | `add_bonus_30` | `action / other` | Octroie immédiatement `+30 min` de temps de jeu supplémentaire aujourd'hui. |
| **Bonus +60 min** | `add_bonus_60` | `action / other` | Octroie immédiatement `+60 min` de temps de jeu supplémentaire aujourd'hui. |
| **Ajouter temps bonus (min)** | `add_bonus_custom` | `action / slider` | Paramètre `#slider#` de `5` à `180` (`min`) : ajoute une durée libre de temps bonus sur la journée *(non visible par défaut)*. |
| **Mode illimité aujourd'hui** | `unlock_unlimited_today` | `action / other` | Autorise un temps de jeu sans limite pour la journée en cours (`daily_limit = -1`). |
| **Verrouiller aujourd'hui (0 min)** | `lock_console_today` | `action / other` | Fixe le quota du jour à `0 min`, active la déconnexion PlayStation Family et déclenche la mise en veille LAN si la console est appairée en Remote Play. |
| **Définir limite quotidienne (min)** | `set_daily_limit` | `action / slider` | Paramètre `#slider#` de `0` à `360` (`min`) : modifie le quota journalier autorisé. |
| **Activer déconnexion forcée / Veille auto (Fin de temps)** | `suspend_software_on` | `action / other` | Active la déconnexion automatique de la session enfant (`FORCE_LOGOUT`) et la mise en veille auto LAN dès l'expiration du temps. |
| **Désactiver déconnexion forcée (Notification seule)** | `suspend_software_off` | `action / other` | Bascule en notification simple à l'écran (`NOTIFY_ONLY`) sans couper brutalement la partie en cours. |
| **Définir heure du coucher (HH:MM)** | `set_bedtime` | `action / message` | Paramètre `#message#` (ou `#title#`) au format `HH:MM` (ex. `21:00`, défaut `21:00`) : fixe l'heure de couvre-feu du soir. |
| **Désactiver heure du coucher** | `disable_bedtime` | `action / other` | Désactive la restriction d'heure du coucher. |
| **Définir niveau d'âge PEGI (1 à 11)** | `set_age_rating` | `action / slider` | Paramètre `#slider#` de `1` à `11` : ajuste à distance le plafond d'âge PEGI du compte enfant PlayStation Family *(non visible par défaut)*. |
| **Réveiller console (Wake-on-LAN / DDP)** | `wake_console` | `action / other` | Sort la console PS5 / PS4 du Mode Repos sur le réseau local via Magic Packet WoL + paquet `DDP WAKEUP` (ports UDP `9302` / `987`). |
| **Mettre en veille la console (Standby LAN)** | `standby_console` | `action / other` | Place localement la console PS5 / PS4 en Mode Repos via la session locale *Remote Play* (nécessite l'association PIN locale à 8 chiffres effectuée une fois dans l'assistant). |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Ambiance Gaming PlayStation & Calibrage Audio
- **Déclencheur** : Allumage de la PS5 ou PS4.
- **Action & Synergie** : Allumage de la console, bascule de l'amplificateur Denon en mode faible latence ALLM et éclairage d'ambiance bleu PlayStation.
- **Plugins complémentaires associés** :
  - [Alt AVR Control (Denon / Marantz)](https://alt-erre.github.io/jeedom-docs/altDenon/) : sélection de la source et spatialisation sonore.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) & [Alt Éclairages & Effets LED (Twinkly)](https://alt-erre.github.io/jeedom-docs/altTwinkly/) : immersion lumineuse bleue.
  - [Alt Frame & Smart TV (Samsung)](https://alt-erre.github.io/jeedom-docs/altSamsungTv/) : commutation en mode jeu.

### 2. Règle « Pas de PS5 tant que les Devoirs ne sont pas Faits »
- **Déclencheur** : Tentative d'allumage ou session en cours avec devoirs incomplets.
- **Action & Synergie** : Mise en veille automatique de la console si des devoirs restent à faire sur Pronote.
- **Plugins complémentaires associés** :
  - [Alt Vie Scolaire (Pronote)](https://alt-erre.github.io/jeedom-docs/altPronote/) : contrôle des devoirs à faire.
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) : message vocal d'avertissement.

### 3. Préavis de Fin de Session & Extinction Nocturne Douce
- **Déclencheur** : Fin imminente du temps de jeu quotidien alloué (10 min restantes).
- **Action & Synergie** : Clignotement discret des ampoules à 10 minutes de la fin pour sauvegarder avant la coupure.
- **Plugins complémentaires associés** :
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : avertissement lumineux discret.
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : affichage de la jauge de temps de jeu restante.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 3.5, 4.3 et 4.8) :

- **Authentification SSO officielle Sony sans stockage de mot de passe** : La connexion s'effectue directement sur le portail officiel `www.playstation.com`. Votre mot de passe Sony, votre clé d'accès (*Passkey*) et vos codes de double authentification (2FA) ne transitent jamais par Jeedom.
- **Protection absolue des jetons et secrets (Art. 4.3 - Zéro secret dans `ps aux` ni dans les logs)** :
  - Le jeton `npsso` et les jetons OAuth2 (`access_token` / `refresh_token`) sont stockés exclusivement en local sur votre box Jeedom dans `data/profiles/` avec des permissions système strictes **`chmod 0600`** et un fichier **`.htaccess` (`Require all denied`)** interdisant tout accès HTTP direct.
  - Les échanges entre le moteur PHP Jeedom et le worker Python isolé (`resources/venv`) passent exclusivement par un fichier JSON temporaire dans `jeedom::getTmpFolder('altPlaystation')` verrouillé en `0600` et supprimé immédiatement après exécution (`@unlink`). Aucun jeton, secret ou clé API n'apparaît jamais dans la liste des processus (`ps aux`) ni dans les logs Jeedom.
  - Toutes les données et fichiers de profils sont intégralement supprimés lors de la suppression de l'équipement ou de la désinstallation du plugin.
- **Pause nocturne intelligente (23h00 – 06h00)** :
  - Le plugin suspend automatiquement les requêtes Cloud périodiques la nuit (23h00 – 06h00) pour respecter les serveurs Sony PlayStation Network.

---

## Auteur & Licence

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Copyright** : © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Sony Interactive Entertainment Inc.).
- **Licence** : Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.
