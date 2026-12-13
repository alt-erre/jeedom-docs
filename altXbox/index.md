# Plugin Jeedom - Alt Contrôle Parental (Xbox) (`altXbox`)

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés  
**Catégorie :** Multimédia / Jeux Vidéo & Contrôle Parental  

---

## Présentation

Le plugin **Alt Contrôle Parental (Xbox)** (`altXbox`) permet d'intégrer et de piloter le **Contrôle Parental Xbox (Microsoft Family Safety)** ainsi que l'**alimentation et l'état en direct des consoles Xbox** directement dans **Jeedom** pour l'ensemble de la gamme :
- **Xbox Series X**
- **Xbox Series S**
- **Xbox One X**
- **Xbox One S**
- **Xbox One**

Conçu selon une **architecture Hybride (Cloud Xbox Network + Fallback 100 % Local LAN SmartGlass UDP `5050`)**, le plugin combine la richesse des services Cloud Microsoft / Xbox (découverte complète, jeu en cours, jaquettes officielles, profils Gamertag, extinction à distance) et la résilience d'un **moteur local sur votre box Jeedom** capable de détecter l'allumage en `< 50 ms`, de réveiller la console (`Wake` UDP `0xDD02`) et de comptabiliser les quotas journaliers même en cas de coupure d'accès à Internet.

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Combinaison complète Contrôle Parental Microsoft Family Safety et pilotage matériel** : suivi officiel du temps d'écran des enfants et contrôle de l'alimentation des consoles Xbox Series X/S et One.
- **Réactivité locale ultra-rapide (< 50 ms) via SmartGlass UDP 5050 et Wake-on-LAN** : allumage instantané et détection d'état matérielle en direct sans latence cloud.
- **Repli hors-ligne et résilience des quotas au redémarrage** : gestion locale continue du temps imparti et persistance atomique de Niveau 1 interdisant toute réinitialisation frauduleuse du temps de jeu après coupure de courant ou reboot.
- **Suivi des jeux lancés avec jaquettes officielles et Gamertag** : affichage en direct du titre en cours, temps par jeu et attribution de temps bonus (`+15 / +30 / +60 min` ou illimité) ou verrouillage immédiat 0 min.

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis console & compte Microsoft :**
  - Sur la console Xbox (*Paramètres → Appareils et connexions → Fonctionnalités à distance*) : cocher **« Activer les fonctionnalités à distance »** et régler le mode d'alimentation sur **Veille (*Instant-On*)** pour autoriser l'allumage à distance (UDP `5050` local + Cloud).
  - Compte Microsoft Parent (*Microsoft Family Safety*) lié via l'assistant `microsoft.com/link`.
- **Matériels physiquement testés et validés par l'auteur :**
  - **Console Microsoft Xbox Series X**
  - **Console Microsoft Xbox Series S**
- **Autres consoles compatibles (même protocole SmartGlass UDP `5050` & API Xbox Live) :**
  - **Xbox One X**, **Xbox One S** et **Xbox One**.

---

## Fonctionnalités Clés

1. **Suivi du Temps d'Écran & des Quotas Journaliers** :
   - `Temps joué aujourd'hui` (en minutes et formaté `1h 15m`) et `Temps restant aujourd'hui` (en minutes et formaté).
   - `Limite quotidienne active` (en minutes ou `Illimité`) et `Temps bonus accordé aujourd'hui`.
   - Statut synthétique temps réel : *Prête à jouer*, *Console allumée*, *En jeu sur Xbox*, *Temps disponible*, *Bientôt écoulé (≤ 15 min)*, *Temps écoulé (Bloquée / Alarme)*, *Heure du coucher*, *Console verrouillée (0 min)*, *Temps libre (Sans limite)*.

2. **Pilotage Instantané, Temps Bonus & Alimentation Console (Scénarios & Dashboard)** :
   - **Alimentation à distance (SmartGlass Cloud & Local UDP `5050`)** : commandes `Allumer la console (Wake)`, `Éteindre la console`, `Redémarrer la console`, `Console allumée`, `Joignable en local (UDP 5050)` et `Mode de communication`.
   - **Boutons de temps bonus** : `Bonus +15 min`, `Bonus +30 min`, `Bonus +60 min`, `Ajouter temps bonus (slider)` et **`Mode illimité aujourd'hui`**.
   - **Verrouillage immédiat** : commande `Verrouiller aujourd'hui (0 min)` qui passe la limite du jour à `0 min` et éteint immédiatement la console Xbox (idéal pour l'heure des devoirs ou du repas).
   - **Curseur de quota journalier** : commande `Définir limite quotidienne (min)` de `0` à `360 min` par pas de 15 minutes.
   - **Mode de fin du temps imparti** : commandes `Activer extinction auto fin de temps` (éteint automatiquement la Xbox lorsque le quota ou l'heure du coucher est atteint) et `Désactiver extinction auto (Alarme seule)`.
   - **Heure du coucher (*Couvre-feu*)** : commandes `Définir heure du coucher (HH:MM)` (ex. `21:00`), `Désactiver heure du coucher` et info numérique `Heure du coucher (HHMM)` (`2100`) pour vos scénarios Jeedom.
   - **Code PIN Parental de la console** : lecture masquée/révélable au clic dans le widget et commande `Modifier code PIN console` (`4` à `8` chiffres).

3. **Suivi des Jeux Lancés & des Profils Gamertag** :
   - Remontée du **jeu en cours en direct** (via *Xbox Live Presence*) ou du **jeu principal joué aujourd'hui**, de sa **jaquette officielle** (*Xbox TitleHub*) et du temps passé par titre (avec mise en cache locale automatique).
   - Détail du **temps de jeu par profil Gamertag** avec son **Gamerpic Xbox**.
   - Statistiques mensuelles (`Jours joués ce mois-ci`, `Temps joué ce mois-ci`).

4. **Widget Personnalisé « Dark Glass » (`alt-erre`) Dashboard & Mobile** :
   - Architecture unifiée **Dark Glass** supportant **9 thèmes de couleur** (*Noir / Dark Glass*, *Blanc / Light Glass*, *Bleu Profond*, *Cyan / Turquoise*, *Vert Émeraude (Xbox Green)*, *Ambre / Or*, *Orange / Cuivré*, *Rouge / Carmin*, *Violet / Améthyste*).
   - Vignette `58×58 px` affichant dynamiquement la **jaquette du jeu joué aujourd'hui** (ou le badge du modèle *SERIES X*, *SERIES S*, *ONE X*, *ONE S*, *XBOX*), jauge de progression colorée et **4 onglets interactifs** (*Contrôles*, *Jeux*, *Profils*, *PIN / Infos*).

5. **Synergie native avec `Alt Vie Scolaire (Pronote)` (`altPronote`)** :
   - Associez `altPronote` et `altXbox` dans un scénario Jeedom pour conditionner automatiquement l'accès à la console Xbox Series X|S ou Xbox One à la réalisation des devoirs scolaires !

---

## Architecture Hybride : Ce qui est 100 % Local (LAN) vs Ce qui dépend d'Internet (Cloud)

Le plugin `altXbox` combine **deux canaux de communication complémentaires** et bascule automatiquement en **Fallback 100 % Local (LAN)** si votre connexion Internet ou les serveurs Xbox Live sont momentanément indisponibles :

### 1. Fonctionnalités 100 % Locales (Réseau Local LAN - Sans Internet)

Dès lors que la console Xbox est sur le même réseau local que Jeedom (et/ou que son **Adresse IP locale** est renseignée dans l'équipement), les fonctions suivantes s'exécutent **intégralement en local sans aucune dépendance à Internet** :

| Fonctionnalité 100 % Locale | Protocole / Mécanisme local utilisé |
| :--- | :--- |
| **Détection instantanée de l'état Allumée / Éteinte (`power_state`, `local_reachable`)** | Sonde binaire UDP *SmartGlass Discovery Request (`0xDD00`)* sur le port **`UDP 5050`** (réponse `< 50 ms` sur le LAN). |
| **Découverte locale & Extraction automatique du `Live Device ID` et du Nom** | Décodage binaire du paquet *SmartGlass Discovery Response (`0xDD01`)* en Broadcast LAN (`255.255.255.255:5050`) ou IP directe lorsque la console est allumée. |
| **Allumage de la console (`Allumer la console (Wake)` / `power_on`)** | Envoi direct et broadcast sur le LAN du paquet binaire *SmartGlass PowerOn (`0xDD02`)* sur le port **`UDP 5050`** contenant le `Live Device ID` (`FD00...` / `F400...`) de la console (en mode d'alimentation *Veille / Instant-On*). |
| **Extinction directe en local (`Éteindre la console` / `power_off` & fin de quota)** | Session chiffrée locale SmartGlass sur le port **`UDP 5050`** : extraction du certificat X.509 local (`0xDD01`), échange ECDH + KDF `SHA-512` (`AES-128-CBC` + `HMAC-SHA256`), `ConnectRequest` (`0xCC00`), `LocalJoin` (`0x0003`) et commande **`PowerOff` (`0x0039`)** directe sur le LAN (avec le jeton `XSTS` mis en cache ou en mode anonyme si autorisé sur la console), doublée de la commande Cloud `TurnOff` (`xccs.xboxlive.com`). |
| **Comptabilisation du Temps joué aujourd'hui & Cumul mensuel** | Calculé et persisté localement sur votre box Jeedom (`data/profiles/eq_<id>.json`) tant que la console répond au ping local `UDP 5050`. |
| **Moteur de Quotas, Temps Bonus (`+15 / +30 / +60 min`), Mode Illimité, Verrouillage & Heure du coucher** | Évalué à 100 % en local par Jeedom : toutes les commandes d'action parentales et les déclencheurs de scénarios (`time_remaining_today`, `status_code`, `bedtime_alarm_num`) restent opérationnels hors-ligne. |
| **Affichage des derniers jeux & profils connus** | Conservés dans le cache local chiffré/verrouillé de l'équipement pour rester consultables dans le widget même pendant une coupure Internet. |

### 2. Fonctionnalités dépendantes d'Internet (Cloud Microsoft / Xbox Network)

Les opérations suivantes nécessitent un accès Internet vers les serveurs officiels Microsoft / Xbox Live :

| Fonctionnalité Cloud | Serveur / API sollicité | Comportement en cas de coupure Internet |
| :--- | :--- | :--- |
| **Appairage initial OAuth2 & Renouvellement périodique du jeton `XSTS`** | `login.live.com`, `user.auth.xboxlive.com`, `xsts.auth.xboxlive.com` | Le plugin ne bloque pas et bascule automatiquement en mode **`100% Local LAN (Hors-ligne)`** jusqu'au retour d'Internet. |
| **Découverte Cloud des consoles éteintes** (Modèle exact, n° de série, version OS) | `xccs.xboxlive.com/lists/devices` | Remplacé par la découverte Broadcast UDP `5050` sur le LAN (pour les consoles allumées). |
| **Extinction à distance (`Éteindre la console` / `TurnOff`) & Redémarrage (`Reboot`)** *(ainsi que l'extinction logicielle auto en fin de quota)* | `xccs.xboxlive.com/commands` + Canal local chiffré `UDP 5050` (`0xCC00` → `0x0039 PowerOff`) | En cas de coupure Internet, le plugin tente d'éteindre directement la console sur le réseau local `UDP 5050` via la session chiffrée SmartGlass (à l'aide du jeton `XSTS` en cache ou en mode anonyme si autorisé dans *Paramètres → Appareils et connexions → Fonctionnalités à distance*). |
| **Nom du jeu actif en direct (*Presence*)** | `userpresence.xboxlive.com` | Affiche *« Session locale active »* (ou le dernier jeu en cache) tout en continuant de décompter le temps joué via le ping local `UDP 5050`. |
| **Actualisation du catalogue de jeux, des jaquettes officielles & du profil Gamertag** | `titlehub.xboxlive.com`, `profile.xboxlive.com` & CDN `images-eds-ssl.xboxlive.com` | Conserve et affiche le dernier catalogue de jeux et profil Gamertag mis en cache localement. |
| **Synchronisation bidirectionnelle avec le vrai Contrôle Parental Microsoft Family Safety** | `mobileaggregator.family.microsoft.com/api` (`/v2/roster`, `/v4/activityreport/deviceScreenTimeUsage`, `/v4/activityReport/appUsage`, `/v4/devicelimits/.../overrides`, `/v4/devicelimits/schedules`) | Lit le temps d'écran réel cumulé sur toutes les Xbox, le temps exact joué aujourd'hui par jeu et pilote le verrouillage/déblocage natif Microsoft Family Safety. En cas de coupure Internet, le moteur local prend le relais sans interruption. |

---

## Gestion Multi-Consoles Xbox & Synchronisation Microsoft Family Safety

Si votre foyer possède **plusieurs consoles Xbox** (ex. *Xbox Series X Salon* + *Xbox Series S Chambre*), le plugin propose deux paramètres dédiés sur chaque équipement :
1. **Mode de quota de temps (`quotaMode`)** :
   - **Quota familial partagé multi-Xbox + Microsoft Family Safety (par défaut)** : Le temps joué par votre enfant est **cumulé sur l'ensemble des consoles Xbox** (via l'API officielle *Microsoft Family Safety* `deviceScreenTimeUsage` et la politique familiale partagée). S'il joue 45 min au salon puis passe sur la Xbox de sa chambre, le compteur continue à 45 min et tout ajout de temps bonus (`+15/+30/+60 min`) ou verrouillage s'applique simultanément aux consoles et à Microsoft Family Safety.
   - **Quota indépendant propre à cette console Xbox** : Chaque console gère son propre compteur et son propre quota indépendamment des autres consoles.
2. **Filtrage des profils sur cette console (`profileFilterMode`)** :
   - **Tous les profils de la famille Microsoft / Xbox** (par défaut), ou **Uniquement les Gamertags listés** dans le champ *Profils Gamertag supplémentaires* si chaque enfant possède sa propre console dédiée.

---

## Appairage Rapide Microsoft / Xbox via `microsoft.com/link` (Sans copie d'URL)

1. Sur votre console Xbox (*Paramètres → Appareils et connexions → Fonctionnalités à distance*), vérifiez que l'option **« Activer les fonctionnalités à distance »** est cochée et que le mode d'alimentation est sur **Veille (Instant-On)** si vous souhaitez pouvoir l'allumer à distance.
2. Dans Jeedom (*Plugins → Multimédia → Alt Contrôle Parental (Xbox)*), cliquez sur **Assistant Compte Microsoft / Xbox**.
3. Dans l'**Onglet 1 (Recommandé)**, cliquez sur **« 1. Générer mon Code d'Appairage & Ouvrir microsoft.com/link »** : un code à 8 caractères s'affiche (et est copié automatiquement) tandis que le portail officiel `https://www.microsoft.com/link` s'ouvre dans un nouvel onglet.
4. Saisissez ou confirmez ce code sur `microsoft.com/link`, connectez-vous avec votre compte Microsoft associé à la console Xbox et acceptez *(aucune URL n'est à copier)*.
5. Revenez dans Jeedom et cliquez sur **« 2. J'ai validé le code sur Microsoft - Découvrir mes Consoles Xbox »** : vos consoles sont automatiquement créées et synchronisées dans Jeedom !
6. *(Recommandé pour le mode Hybride / 100 % Local LAN)* : Indiquez l'**Adresse IP locale** fixe de votre Xbox dans l'onglet *Équipement* (ou laissez la découverte locale UDP `5050` la remplir automatiquement lorsque la console est allumée).

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans les scénarios Jeedom, chaque commande s'appelle via la syntaxe `#[Objet][Équipement][Nom de la commande]#` :
- Les commandes **`info`** s'utilisent en **déclencheurs** d'événements ou dans des conditions **`SI`** (ex. `#[Salon][Xbox Series X][Console allumée]# == 1` ou `#[Salon][Xbox Series X][Temps restant aujourd'hui]# <= 10`).
- Les commandes **`action`** s'exécutent dans les blocs **`ACTION`** : sans argument pour `action / other`, avec une valeur numérique (`#slider#`) pour `action / slider`, ou via le champ **Message** (`#message#`, avec repli sur `#title#`) pour `action / message`.

### Équipement : Console Xbox Series X|S & Xbox One (+ Profil Enfant Gamertag & Microsoft Family Safety)

Chaque équipement Xbox combine en temps réel :
1. **La télémétrie matérielle LAN (`SmartGlass UDP 5050`) & Cloud Xbox Network** (état d'allumage `< 50 ms`, réveil local `0xDD02`, extinction locale chiffrée `0x0039 PowerOff` et distante `TurnOff`).
2. **Le jeu en cours et les profils Gamertag** (présence en direct Xbox Live, jaquettes TitleHub, temps par titre et par joueur).
3. **Le quota parental cumulé multi-Xbox / Microsoft Family Safety** (ou indépendant par console selon l'option `quotaMode` de l'équipement).

#### 1. Commandes d'Information - État Temps Réel LAN / Cloud & Identité Console

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Statut connexion Cloud** | `online` | `info / binary` | `1` si la liaison Cloud Xbox Network / Microsoft Family Safety est active, `0` lorsque le plugin fonctionne en repli hors-ligne LAN. |
| **Joignable en local (UDP 5050)** | `local_reachable` | `info / binary` | `1` dès que la console répond en direct aux sondes locales *SmartGlass Discovery* (`UDP 5050`, `< 50 ms`), `0` lorsqu'elle est en veille ou hors-ligne LAN. |
| **Mode de communication** | `connection_mode` | `info / string` | Canal actif : `Hybride (Family Safety + LAN UDP)`, `Hybride (Cloud + LAN UDP)`, `Cloud (Xbox + Family Safety)`, `Cloud Xbox Network` ou `100% Local LAN (Hors-ligne)`. |
| **Console allumée** | `power_state` | `info / binary` | `1` lorsque la Xbox est allumée, `0` lorsqu'elle est éteinte ou en veille connectée (*Instant-On*). Idéal comme déclencheur de scénario Home Cinéma / Gaming. |
| **État alimentation** | `power_state_label` | `info / string` | État lisible en français (ex. `Allumée`, `Veille connectée`, `Éteinte`). |
| **Statut contrôle parental** | `status_label` | `info / string` | Libellé synthétique : `Prête à jouer`, `Console allumée`, `En jeu sur Xbox`, `Temps disponible`, `Temps libre (Sans limite)`, `Bientôt écoulé (X min)`, `Temps écoulé (Bloquée)`, `Temps écoulé (Alarme)`, `Heure du coucher`, `Console verrouillée (0 min)`. |
| **Code statut** | `status_code` | `info / string` | Code technique stable pour les tests `SI` : `idle`, `playing`, `unlimited`, `warning`, `limit_reached`, `bedtime`, `locked` *(non visible par défaut)*. |
| **Modèle de console** | `console_model` | `info / string` | Modèle détecté ou configuré (`Xbox Series X`, `Xbox Series S`, `Xbox One X`, `Xbox One S`, `Xbox One`). |
| **Génération console** | `console_generation` | `info / string` | Génération matérielle (`Gen 9 (Series X|S)` ou `Gen 8 (Xbox One)`). |
| **Numéro de série** | `serial_number` | `info / string` | Numéro de série matériel remonté par `xccs.xboxlive.com` *(non visible par défaut)*. |
| **Version système** | `firmware_version` | `info / string` | Version de l'OS Xbox installée sur la console. |
| **Dernière synchronisation** | `last_sync` | `info / string` | Horodatage de la dernière synchronisation (`JJ/MM/AAAA HH:MM`). |

#### 2. Commandes d'Information - Quotas Cumulés Multi-Xbox / Family Safety & Couvre-Feu

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Temps joué aujourd'hui** | `time_played_today` | `info / numeric` | Temps joué aujourd'hui en `min` (`≥ 0`), cumulé sur toutes les Xbox / appareils Microsoft Family Safety en mode `quotaMode` familial partagé (ou propre à la console en mode indépendant). |
| **Temps joué aujourd'hui (formaté)** | `time_played_today_fmt` | `info / string` | Temps joué du jour formaté (ex. `1h 15m` ou `50 min`). |
| **Temps restant aujourd'hui** | `time_remaining_today` | `info / numeric` | Temps restant autorisé aujourd'hui en `min` (`0` si épuisé/verrouillé, `-1` si illimité). |
| **Temps restant aujourd'hui (formaté)** | `time_remaining_today_fmt` | `info / string` | Temps restant lisible (ex. `20 min`, `0 min`, `Illimité`). |
| **Limite quotidienne active** | `daily_limit` | `info / numeric` | Quota quotidien actif en `min` (`0` si verrouillé, `-1` si sans limite). |
| **Limite quotidienne (formatée)** | `daily_limit_fmt` | `info / string` | Quota quotidien formaté (ex. `2h 00m`, `Illimité`). |
| **Temps bonus accordé aujourd'hui** | `extra_playing_time` | `info / numeric` | Total des minutes bonus accordées aujourd'hui en `min`. |
| **Extinction auto fin de temps active** | `suspend_software` | `info / binary` | `1` si la console Xbox s'éteint automatiquement (et applique le blocage Family Safety) à l'expiration du quota ou au couvre-feu, `0` en mode alarme seule. |
| **Heure du coucher** | `bedtime_alarm` | `info / string` | Horaire de couvre-feu configuré au format `HH:MM` (ex. `21:00`) ou `Désactivée`. |
| **Heure du coucher (HHMM)** | `bedtime_alarm_num` | `info / numeric` | Horaire du coucher sous forme d'entier `HHMM` comparable à `#time#` en scénario (ex. `2100`, ou `-1` si désactivée). |
| **Couvre-feu du coucher actif** | `bedtime_enabled` | `info / binary` | `1` si le couvre-feu nocturne est actif, `0` sinon. |
| **Code PIN parental console** | `pin_code` | `info / string` | Code PIN parental enregistré sur l'équipement *(non visible par défaut)*. |

#### 3. Commandes d'Information - Jeu en Cours, Profils Gamertag & Statistiques Mensuelles

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Jeu principal aujourd'hui** | `current_game_name` | `info / string` | Titre en cours d'exécution en direct (*Xbox Live Presence*) ou jeu principal joué aujourd'hui (ex. `Forza Horizon 5`, `Minecraft`, `Halo Infinite`). |
| **Jaquette du jeu principal (URL)** | `current_game_image` | `info / string` | URL de la jaquette officielle Xbox TitleHub du jeu principal *(non visible par défaut)*. |
| **Temps sur le jeu principal aujourd'hui** | `current_game_time` | `info / numeric` | Temps passé aujourd'hui sur le jeu principal en `min`. |
| **Joueur principal aujourd'hui** | `active_player_name` | `info / string` | Gamertag du joueur actuellement en ligne ou principal du jour (ou `Tous les profils`). |
| **Nombre de jeux joués aujourd'hui** | `games_today_count` | `info / numeric` | Nombre de titres différents lancés aujourd'hui. |
| **Jours joués ce mois-ci** | `monthly_play_days` | `info / numeric` | Nombre de jours avec session de jeu sur le mois en cours en `j`. |
| **Temps joué ce mois-ci** | `monthly_play_time` | `info / numeric` | Temps de jeu cumulé sur le mois en cours en `min`. |
| **Jeux joués aujourd'hui (JSON)** | `games_today_json` | `info / string` | Tableau JSON des jeux associés à la console et à Family Safety (`appUsage`) *(non visible par défaut)*. |
| **Profils joueurs aujourd'hui (JSON)** | `players_today_json` | `info / string` | Tableau JSON des Gamertags de la famille (pseudo, rôle, Gamerpic, présence en ligne, temps joué) *(non visible par défaut)*. |

#### 4. Commandes d'Action - Alimentation Locale/Distante, Temps Bonus & Quotas Family Safety

> **Astuce Notifications TV & Salon :** Pour afficher un bandeau d'avertissement ou un message vocal avant extinction (ex. à `Temps restant aujourd'hui == 10`), combinez dans un scénario le déclencheur `#[Salon][Xbox][Temps restant aujourd'hui]# <= 10` avec la notification Toast sur votre téléviseur (`Alt Frame & Smart TV (Samsung)` / `Alt Dashboard & Kiosk TV`), un flash lumineux (`Alt Éclairage & Ambiance (Philips Hue)`) ou une annonce vocale (`Alt Multiroom Audio (Sonos)` / `Alt Diffusion, Sons & Multiroom (AirPlay)`), avant que `power_off` ou `suspend_software_on` n'éteigne proprement la console à `0 min`.

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Rafraîchir** | `refresh` | `action / other` | Force une synchronisation immédiate LAN (`UDP 5050`) + Cloud Xbox Network + Microsoft Family Safety. |
| **Allumer la console (Wake)** | `power_on` | `action / other` | Réveille instantanément la Xbox en mode *Veille (Instant-On)* via paquet local SmartGlass `PowerOn` (`0xDD02` sur `UDP 5050`) doublé de la commande Cloud `WakeUp`. |
| **Éteindre la console** | `power_off` | `action / other` | Éteint immédiatement la console Xbox via session locale chiffrée SmartGlass (`0x0039 PowerOff` sur `UDP 5050`) et commande distante Cloud `TurnOff`. |
| **Redémarrer la console** | `reboot_console` | `action / other` | Envoie un ordre de redémarrage complet (`Reboot`) à la console Xbox *(non visible par défaut)*. |
| **Bonus +15 min** | `add_bonus_15` | `action / other` | Ajoute immédiatement `+15 min` au quota du jour (et pousse l'extension de temps vers Microsoft Family Safety). |
| **Bonus +30 min** | `add_bonus_30` | `action / other` | Ajoute immédiatement `+30 min` au quota du jour. |
| **Bonus +60 min** | `add_bonus_60` | `action / other` | Ajoute immédiatement `+60 min` au quota du jour. |
| **Ajouter temps bonus (min)** | `add_bonus_custom` | `action / slider` | Paramètre `#slider#` de `5` à `180` (`min`) : accorde une durée libre de temps bonus aujourd'hui *(non visible par défaut)*. |
| **Mode illimité aujourd'hui** | `unlock_unlimited_today` | `action / other` | Débloque la console en temps libre sans limite jusqu'à minuit (`daily_limit = -1`). |
| **Verrouiller aujourd'hui (0 min)** | `lock_console_today` | `action / other` | Passe la limite du jour à `0 min`, verrouille le profil dans Microsoft Family Safety et éteint immédiatement la console si elle est allumée. |
| **Définir limite quotidienne (min)** | `set_daily_limit` | `action / slider` | Paramètre `#slider#` de `0` à `360` (`min`) : fixe le quota quotidien autorisé. |
| **Activer extinction auto fin de temps** | `suspend_software_on` | `action / other` | Active l'extinction automatique locale/distante de la Xbox dès que le quota journalier est épuisé ou que l'heure du coucher est atteinte. |
| **Désactiver extinction auto (Alarme seule)** | `suspend_software_off` | `action / other` | Désactive l'extinction automatique par Jeedom en fin de temps (conserve uniquement le suivi et les alertes). |
| **Définir heure du coucher (HH:MM)** | `set_bedtime` | `action / message` | Paramètre `#message#` (ou `#title#`) au format `HH:MM` (ex. `21:00`, défaut `21:00`) : active et règle l'heure du couvre-feu nocturne. |
| **Désactiver heure du coucher** | `disable_bedtime` | `action / other` | Désactive le couvre-feu du coucher (`bedtime_enabled = 0`). |
| **Modifier code PIN console** | `set_pin_code` | `action / message` | Paramètre `#message#` (ou `#title#`) de `4` à `8` chiffres : met à jour le code PIN mémorisé sur l'équipement *(non visible par défaut)*. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Ambiance Xbox Cyberpunk & Audio Dolby Atmos
- **Déclencheur** : Allumage de la console Xbox Series X/S.
- **Action & Synergie** : Allumage de la console, spatialisation surround Dolby Atmos pour le jeu et éclairage thématique vert Xbox.
- **Plugins complémentaires associés** :
  - [Alt AVR Control (Denon / Marantz)](https://alt-erre.github.io/jeedom-docs/altDenon/) : commutation HDMI et audio multicanal.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) & [Alt Éclairages & Effets LED (Twinkly)](https://alt-erre.github.io/jeedom-docs/altTwinkly/) : ambiance verte gaming.
  - [Alt Frame & Smart TV (Samsung)](https://alt-erre.github.io/jeedom-docs/altSamsungTv/) : affichage haute fréquence VRR.

### 2. Contrat Scolaire & Déblocage Progressif du Temps de Jeu
- **Déclencheur** : Validation de tous les devoirs du lendemain.
- **Action & Synergie** : Déverrouillage automatique du temps de jeu uniquement lorsque les devoirs du lendemain sont cochés.
- **Plugins complémentaires associés** :
  - [Alt Vie Scolaire (Pronote)](https://alt-erre.github.io/jeedom-docs/altPronote/) & [Alt Vie Scolaire (Educartable)](https://alt-erre.github.io/jeedom-docs/altEducartable/) : validation des devoirs scolaires.
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) : carillon vocal d'avertissement.

### 3. Supervision Parentale en 1 Clic sur Kiosk TV
- **Déclencheur** : Consultation ou demande de temps de jeu depuis le salon.
- **Action & Synergie** : Suivi du temps de jeu Xbox restant et octroi d'un bonus `+15 min` ou `+30 min` au D-Pad TV.
- **Plugins complémentaires associés** :
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : supervision et prolongation au D-Pad TV.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 3.5, 4.3 et 4.8) :

- **Authentification OAuth2 officielle Microsoft Live sans stockage de mot de passe** : La connexion s'effectue directement sur le serveur officiel `login.live.com`. Votre mot de passe Microsoft et vos codes de double authentification (2FA / Microsoft Authenticator / Passkey) ne transitent jamais par Jeedom.
- **Protection absolue des jetons et secrets (Art. 4.3 - Zéro secret dans `ps aux` ni dans les logs)** :
  - Les jetons OAuth2 (`refresh_token`) et Xbox Live (`XSTS`) sont stockés exclusivement en local sur votre box Jeedom dans `data/profiles/` avec des permissions système strictes **`chmod 0600`** et un fichier **`.htaccess` (`Require all denied`)** interdisant tout accès HTTP direct.
  - Les échanges entre le moteur PHP Jeedom et le worker Python isolé (`resources/venv`) passent exclusivement par un fichier JSON temporaire dans `jeedom::getTmpFolder('altXbox')` verrouillé en `0600` et supprimé immédiatement après exécution (`@unlink`). Aucun jeton, code PIN ou clé API n'apparaît jamais dans la liste des processus (`ps aux`) ni dans les logs Jeedom.
  - Toutes les données et fichiers de profils sont intégralement supprimés lors de la suppression de l'équipement ou de la désinstallation du plugin.
- **Pause nocturne intelligente (23h00 – 06h00)** :
  - Le plugin suspend les interrogations Cloud automatiques la nuit (23h00 – 06h00) pour respecter les serveurs Xbox Network / Microsoft tout en laissant les commandes manuelles et scénarios actifs à tout moment.

---

## Auteur & Licence

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Copyright** : © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Microsoft Corporation).
- **Licence** : Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.
