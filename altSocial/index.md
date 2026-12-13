# Alt Réseaux Sociaux, Lives & Créateurs (`altSocial`)

Plugin Jeedom unifié permettant de suivre vos **comptes de réseaux sociaux**, le **nombre d'abonnés ou de membres**, la **liste de vos abonnements**, les **chaînes et salons actuellement en Live** ainsi que les **nouveaux posts, vidéos et annonces** (compatible **Twitch**, **YouTube**, **Instagram** et **Discord**).

---
### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Hub unifié multi-plateformes dans un seul plugin sobre** : centralisation complète de **Twitch, YouTube, Instagram, Discord, Kick et TikTok** évitant la multiplication d'extensions disparates.
- **Mode « Zéro Console Développeur » en 1 clic** : liaison ultra-simple via QR Code, activation par code court (`twitch.tv/activate`, `google.com/device`) ou simples identifiants publics (`@pseudo`, liens `discord.gg/...`), sans obliger à créer de projet Google Cloud, d'application Meta ou de Bot Discord.
- **Moteur hybride au choix (Sobriété Luna vs Temps Réel ultra-réactif)** : fonctionnement par défaut en Cron PHP léger (0 Mo de RAM au repos sur Jeedom Luna) **OU** par démon Python temps réel (port `55107`) avec WebSockets sortants (Twitch EventSub, Discord Gateway v10) pour des alertes instantanées en moins de 2 secondes.
- **Résumés vocaux TTS prêts à diffuser** : commande `tts_summary` formatée pour annoncer clairement les nouveautés, vidéos publiées et débuts de Live sur vos enceintes multiroom.
- **Liaison dynamique aux utilisateurs Jeedom & dédoublonnage précis** : filtrage des notifications par membre du foyer et prévention stricte des déclenchements multiples de scénarios.
- **Architecture à zéro usure flash eMMC sur Jeedom Luna** : maintien des états volatils en mémoire vive `tmpfs` (`/tmp/jeedom/altSocial/`).

---

## Prérequis, Compatibilités & Environnement de Test

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis :**
  - Connexion Internet HTTPS sortante.
  - Aucune clé API ni console développeur n'est obligatoire (assistant de liaison en 1 clic par code d'activation / QR Code ou suivi direct par `@pseudo` / lien d'invitation `discord.gg/...`).

---

## 1. Fonctionnalités Principales

- **3 Modes d'Équipements Complémentaires (Utilisables simultanément)** :
  1. **Hub Global Multi-Réseaux (`hub`)** : regroupe dans un seul widget unifié vos 4 plateformes avec filtres instantanés (*Tous*, *Twitch*, *YouTube*, *Instagram*, *Discord*), total des Lives en cours, nouveaux posts et abonnements.
  2. **Espace Plateforme (`platform`)** : un équipement dédié par réseau (*Mon Espace Twitch*, *Mon Espace YouTube*, *Mon Espace Instagram*, *Mon Espace Discord*) centralisant votre profil, vos abonnés, tous vos abonnements, les Lives actifs et le flux des publications.
  3. **Compte / Chaîne / Serveur Ciblé (`target`)** : un équipement dédié au suivi précis d'une chaîne créateur ou d'un serveur communautaire (historisation de la courbe d'abonnés/membres et déclencheurs directs de scénarios Jeedom dès le démarrage d'un Live ou la sortie d'une vidéo/publication).
- **Connexion Simplifiée en 1 Clic & Mode « Zéro Console Développeur » sur les 4 Plateformes** :
  - **Twitch (Popup / Code d'activation 1 clic ou simple `@pseudo`)** : cliquez sur **Se connecter avec Twitch en 1 clic** (aucun *Client ID* ni compte développeur requis) pour lier votre compte via `twitch.tv/activate` et récupérer automatiquement votre profil, tous vos abonnements suivis et les Lives en cours. Vous pouvez également suivre n'importe quelle chaîne (`@zerator`, `@kamet0`...) sans même connecter de compte grâce au moteur GraphQL intégré.
  - **YouTube (Popup / Code d'activation `google.com/device` en 1 clic ou simple `@handle`)** : cliquez sur **Se connecter avec YouTube en 1 clic** (aucun projet ni clé Google Cloud requis) pour lier votre compte YouTube via `google.com/device` (popup + QR Code) et importer automatiquement votre chaîne et toute votre liste d'abonnements suivis. Vous pouvez également suivre n'importe quelle chaîne par simple `@handle` ou importer une liste par copier-coller en 1 clic.
  - **Instagram (Connexion directe au compte ou simple `@pseudo` sans Meta Developer)** : connectez directement votre compte Instagram (votre mot de passe n'est jamais conservé, seul le jeton de session `0600` est enregistré) pour récupérer vos abonnements suivis, les Lives en direct et les nouveaux posts/Reels, ou indiquez simplement des `@pseudos` publics sans connexion.
  - **Discord (QR Code Mobile en 1 clic ou liens `discord.gg/...`)** : scannez le QR Code affiché dans Jeedom avec l'application mobile Discord de votre téléphone (*Paramètres > Scanner le code QR*) pour retrouver instantanément tous vos serveurs rejoints, les membres en ligne, les conférences Stage / événements en direct et les annonces sans créer de Bot Discord.
  - *Mode Avancé (Optionnel)* : les clés API développeur (Client ID Twitch, API Key YouTube Data v3, Jeton Meta Graph Business, Bot Token Discord) restent disponibles dans un tiroir replié pour les utilisateurs avancés.
- **Moteur Hybride au Choix : Sobriété Luna (`Cron`) ou Temps Réel (`Démon WebSocket`)** :
  - **Mode Cron PHP léger (par défaut)** : `0 Mo` de RAM au repos, cadence configurable par équipement (`1` à `60` min) et pause nocturne programmable.
  - **Mode Hybride Démon Python Temps Réel (optionnel, port `55107`)** : maintient des connexions WebSocket sortantes **Twitch EventSub** (`stream.online` / `stream.offline`) et **Discord Gateway v10** pour déclencher vos scénarios domotiques en moins de `2` secondes lors d'un passage en Live ou d'une annonce Discord.
- **Multi-Utilisateurs / Multi-Profils & Liaison aux Comptes Utilisateurs Jeedom (`user::all()`)** :
  - Créez autant de **profils sociaux nommés** que de membres du foyer ou d'espaces (*Profil principal*, *Aurélien*, *Léa*, *Association*...), chacun avec ses propres comptes et jetons OAuth2 **Twitch**, **YouTube**, **Instagram** et **Discord**.
  - Associez chaque profil (ou chaque équipement) à un **compte utilisateur Jeedom** :
    - **Sélection fixe par équipement** : l'équipement utilise le profil choisi et expose les commandes `profile_name`, `jeedom_user_id` et `jeedom_user_login` pour cibler automatiquement le bon destinataire dans vos scénarios de notification.
    - **Mode dynamique (`auto_jeedom_user`)** : un même widget *Hub Global* peut basculer automatiquement sur le profil social lié à l'utilisateur Jeedom actuellement connecté au Dashboard ou à l'application Mobile.
    - **Visibilité restreinte optionnelle (`restrictToJeedomUser`)** : masquez un équipement personnel sur le Dashboard des autres comptes utilisateurs Jeedom (hors administrateurs).
- **Annonces Vocales (`tts_summary`), Widgets « Dark Glass » v1.4 & Kiosk TV (`altTvDashboard`)** :
  - Résumé vocal naturel prêt à diffuser sur vos enceintes (`altSonos`, `altAirCast`, `altAirMedia`).
  - Widgets Dashboard et Mobile aux **9 thèmes Dark Glass** avec lightbox vignette, recherche d'abonnements et compatibilité native **10-Foot UI** (`getKioskWidgetData()`) dans **Alt Dashboard & Kiosk TV (`altTvDashboard`)**.

---

## 2. Guide de Configuration Rapide en 1 Clic (Sans Console Développeur)

Ouvrez **Plugins -> Communication -> Alt Réseaux Sociaux, Lives & Créateurs**, puis cliquez sur **Assistant Comptes & Création**.

### 2.1. Twitch (Popup & Code d'activation en 1 clic ou `@pseudo`)
1. Cliquez sur **Se connecter avec Twitch en 1 clic** : la fenêtre d'autorisation Twitch (`twitch.tv/activate`) s'ouvre automatiquement (accompagnée d'un QR Code scannable au téléphone).
2. Cliquez sur **Autoriser** sur Twitch : votre profil, vos abonnés, toute votre liste d'abonnements et les Lives en cours sont immédiatement liés, sans créer aucune application développeur.
3. *Sans compte connecté* : vous pouvez aussi simplement saisir des pseudos (`zerator, kamet0...`) dans *Chaînes suivies complémentaires*.

### 2.2. YouTube (Popup & Code `google.com/device` en 1 clic ou `@handle`)
1. **Avec votre compte YouTube / Google (1 clic)** : cliquez sur **Se connecter avec YouTube en 1 clic** : la fenêtre `https://www.google.com/device` s'ouvre automatiquement (accompagnée d'un QR Code pour téléphone). Validez le code affiché pour lier votre chaîne et importer automatiquement tous vos abonnements YouTube, sans créer de projet Google Cloud.
2. **Sans connexion (`@handle` ou copier-coller)** : saisissez simplement votre chaîne (`@MaChaine`) et/ou vos chaînes suivies (`@Micode, @LofiGirl...`), ou utilisez l'outil **Importer une liste d'abonnements par copier-coller en 1 clic** depuis [youtube.com/feed/channels](https://www.youtube.com/feed/channels).

### 2.3. Instagram (Connexion directe au compte ou simple `@pseudo`)
1. **Avec votre compte Instagram** : saisissez votre identifiant Instagram et votre mot de passe puis cliquez sur **Connecter Instagram** (votre mot de passe n'est jamais stocké, seul le jeton de session `0600` est enregistré) pour récupérer automatiquement votre liste de comptes suivis, les Lives en cours et les derniers posts/Reels.
2. **Sans connexion** : indiquez simplement les `@pseudos` publics dans *Mon compte Instagram* ou *Comptes suivis complémentaires*.

### 2.4. Discord (Lien d'invitation `discord.gg/...` en 1 clic sans Bot, Widget Serveur ou Bot/QR)
1. **Lier un serveur en 1 clic par lien d'invitation (`discord.gg/xxxx` - Recommandé, 100 % officiel, sans Bot)** : collez simplement le lien d'invitation d'un ou plusieurs serveurs Discord (`discord.gg/xxxx` ou ID de serveur avec Widget activé) et cliquez sur **Lier le serveur en 1 clic**. L'API publique officielle de Discord récupère immédiatement le nom du serveur, son icône, le nombre total de membres, le nombre de membres en ligne, les événements actifs et les salons vocaux actifs, sans créer de Bot et sans aucun risque pour votre compte Discord personnel.
2. **Mode Avancé (Bot Discord / OAuth2 / QR Code)** : permet en complément de lire les salons d'annonces ou de remonter tous vos serveurs rejoints.

---

## 3. Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans vos scénarios Jeedom, appelez chaque commande par son **nom français exact** via `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** : utilisables en **déclencheurs** sans doublon (ex. `#[Bureau][Twitch - ZeratoR][En Live]# == 1` pour le début d'un stream ou `#[Salon][Hub Réseaux Sociaux][ID dernier post]#` pour toute nouvelle vidéo/publication/annonce) et dans vos conditions **`SI`**.
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** (`Rafraîchir` sans option, ou `Filtrer plateforme` en sélectionnant la valeur `#select#` dans la liste déroulante du scénario).

Le plugin propose **3 types d'équipements complémentaires (`eqRole`)** partageant un socle commun de 23 commandes et ajoutant des commandes spécialisées selon le rôle :
1. **Type 1 - Hub Global Multi-Réseaux (`eqRole = hub`)** : agrège en un seul point toutes les plateformes activées du profil (*Twitch*, *YouTube*, *Instagram*, *Discord*) et ajoute les commandes de **filtrage dynamique de plateforme** (`Filtre plateforme actif`, `Filtrer plateforme`).
2. **Type 2 - Espace Plateforme (`eqRole = platform` : Twitch / YouTube / Instagram / Discord)** : centralise votre compte personnel et toute votre liste d'abonnements sur un réseau donné (*Mon Espace Twitch*, *Mon Espace YouTube*, etc.), **historise par défaut** `Abonnés / Membres` et ajoute les compteurs globaux **`Publications / Vidéos`** et **`Vues totales`**.
3. **Type 3 - Cible Unitaire : Chaîne, Créateur ou Serveur Discord (`eqRole = target`)** : suit individuellement un streamer, un créateur YouTube/Instagram ou un serveur Discord précis, **historise par défaut** sa courbe `Abonnés / Membres`, expose **`Publications / Vidéos`** et **`Vues totales`**, et fournit des déclencheurs unitaires ultra-précis (`En Live`, `ID dernier post`).

### 3.1. Commandes Communes aux 3 Types d'Équipements (`Hub Global`, `Espace Plateforme` & `Cible Unitaire`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Rafraîchir** | `refresh` | `action / other` | Synchronise immédiatement l'équipement (ou sollicite le démon WebSocket temps réel s'il est actif). |
| **Abonnés / Membres** | `followers_count` | `info / numeric` | Nombre d'abonnés/followers ou de membres du serveur Discord (cumulé sur un `Hub`, historisé par défaut sur `Espace Plateforme` et `Cible Unitaire`). |
| **Abonnements suivis** | `subscriptions_count` | `info / numeric` | Nombre total de chaînes, créateurs ou serveurs Discord suivis par l'équipement. |
| **Spectateurs / En ligne** | `online_count` | `info / numeric` | Nombre de spectateurs simultané en Live (Twitch / YouTube) ou nombre de membres actuellement en ligne sur un serveur Discord. |
| **En Live** | `is_live` | `info / binary` | `1` dès qu'au moins un Live / événement Stage est en direct, `0` sinon (**déclencheur principal de début et fin de Live**). |
| **Nombre de Lives en cours** | `live_count` | `info / numeric` | Nombre de chaînes suivies ou de salons actuellement en direct (`0` ou `1` sur une `Cible Unitaire`, `0..N` sur un `Hub` ou `Espace Plateforme`). |
| **Résumé des Lives** | `live_summary` | `info / string` | Synthèse lisible des Lives actifs (auteur, plateforme et nombre de spectateurs) ou `Aucun live en cours`. |
| **Dernière chaîne en Live** | `last_live_author` | `info / string` | Nom du créateur / chaîne du principal Live en cours (vide si aucun Live actif). |
| **Titre du Live** | `last_live_title` | `info / string` | Titre du stream ou de l'événement en direct en cours. |
| **Catégorie / Jeu du Live** | `last_live_category` | `info / string` | Jeu, catégorie ou salon vocal du Live en cours (ex. `Just Chatting`, `League of Legends`, `Stage`). |
| **URL du Live** | `last_live_url` | `info / string` | Lien HTTPS direct vers le stream ou le serveur en direct (idéal à insérer dans une notification mobile ou pour ouvrir le flux sur TV). |
| **Nouveaux posts (24h)** | `posts_count_24h` | `info / numeric` | Nombre de nouvelles vidéos, publications, Reels ou annonces publiés au cours des dernières 24 heures. |
| **ID dernier post** | `last_post_id` | `info / string` | Identifiant unique de la toute dernière publication détectée (**déclencheur exact de scénario sans doublon** à chaque nouvelle sortie). |
| **Auteur dernier post** | `last_post_author` | `info / string` | Nom du créateur ou du serveur ayant publié le dernier contenu. |
| **Titre dernier post** | `last_post_title` | `info / string` | Titre de la dernière vidéo YouTube, légende Instagram ou aperçu de la dernière annonce Discord. |
| **Plateforme dernier post** | `last_post_platform` | `info / string` | Réseau d'origine de la dernière publication (`twitch`, `youtube`, `instagram`, `discord`). |
| **URL dernier post** | `last_post_url` | `info / string` | Lien HTTPS direct vers la dernière vidéo, publication ou annonce. |
| **Date dernier post** | `last_post_date` | `info / string` | Date/heure de publication du dernier contenu détecté. |
| **Résumé vocal TTS** | `tts_summary` | `info / string` | Phrase vocale naturelle prête à diffuser en TTS résumant les directs en cours, les spectateurs et la dernière publication. |
| **Profil social** | `profile_name` | `info / string` | Nom du profil social rattaché à l'équipement (ex. `Profil Principal`, `Aurélien`, `Léa`). |
| **ID Utilisateur Jeedom** | `jeedom_user_id` | `info / numeric` | Identifiant numérique du compte utilisateur Jeedom lié au profil ou à l'équipement (`0` si non rattaché). |
| **Utilisateur Jeedom** | `jeedom_user_login` | `info / string` | Login du compte utilisateur Jeedom rattaché (pratique pour router dynamiquement les notifications au bon membre du foyer). |
| **Dernière synchronisation** | `last_sync` | `info / string` | Horodatage court de la dernière synchronisation réussie (`JJ/MM HH:MM`). |

### 3.2. Commandes Exclusives au Type 1 - Hub Global Multi-Réseaux (`eqRole = hub`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Filtre plateforme actif** | `active_filter` | `info / string` | Filtre de réseau social actuellement appliqué au widget Hub Global et à sa vue Kiosk TV (`all`, `twitch`, `youtube`, `instagram`, `discord`). |
| **Filtrer plateforme** | `filter_platform` | `action / select` | Change dynamiquement la plateforme affichée sur le Hub Global via l'option **`#select#`** : `all` (*Tous*), `twitch` (*Twitch*), `youtube` (*YouTube*), `instagram` (*Instagram*) ou `discord` (*Discord*). |

### 3.3. Commandes Spécifiques aux Types 2 & 3 - Espace Plateforme (`platform`) & Cible Unitaire (`target`)

Ces deux compteurs de statistiques de chaîne/compte sont créés uniquement sur les équipements **Espace Plateforme** et **Cible Unitaire** (et absents du Hub Global multi-réseaux) :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Publications / Vidéos** | `media_count` | `info / numeric` | Nombre total de vidéos publiées (chaîne YouTube / VOD) ou de publications (compte Instagram) de la cible ou de votre espace personnel. |
| **Vues totales** | `views_count` | `info / numeric` | Nombre cumulé de vues totales enregistrées sur la chaîne suivie ou sur votre propre chaîne (YouTube / Twitch). |

### Exemples de Scénarios Domotiques
- **Alerte Lumineuse & Audio au démarrage d'un Live (`Cible Unitaire`)** :
  - *Déclencheur* : `#[Bureau][Twitch - ZeratoR][En Live]# == 1`
  - *Actions* : passer les barres `altHue` en violet pendant 10 secondes et diffuser `#[Bureau][Twitch - ZeratoR][Résumé vocal TTS]#` sur `altAirCast` / `altSonos`.
- **Notification multi-réseaux sans doublon sur nouvelle vidéo ou annonce (`Hub Global`)** :
  - *Déclencheur* : `#[Salon][Hub Réseaux Sociaux][ID dernier post]#`
  - *Action* : envoyer une notification contenant `Nouveau contenu sur #[Salon][Hub Réseaux Sociaux][Plateforme dernier post]# par #[Salon][Hub Réseaux Sociaux][Auteur dernier post]# : #[Salon][Hub Réseaux Sociaux][Titre dernier post]# (#[Salon][Hub Réseaux Sociaux][URL dernier post]#)`.

---

## 4. Sobriété Matérielle (Jeedom Luna) & Architecture de Persistance

- **Équilibre RAM `tmpfs` vs Flash `eMMC`** : les vignettes, listes de streams et flux de publications sont maintenus exclusivement en mémoire vive (`/tmp/jeedom/altSocial/state_eq_<id>.json`) avec rotation automatique `LRU < 1.8 Mo`, évitant toute usure de la mémoire eMMC.
- **Écriture atomique POSIX** : les jetons OAuth2 rafraîchis et l'empreinte de référence anti-doublon (`data/state/eq_<id>.json`) sont écrits via fichier temporaire `.tmp`, `fsync()` et `rename()` atomique uniquement lorsqu'une donnée critique change réellement.
- **Démon Temps Réel sobre (`0,00 %` CPU au repos)** : lorsqu'il est activé, `altSociald.py` repose intégralement sur `asyncio` et `aiohttp` avec filtrage par delta et hystérésis de `5 %` sur les compteurs de spectateurs afin de ne réveiller Apache/PHP que sur changement significatif.

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Ambiance « Live Streamer » & Notification Visuelle
- **Déclencheur** : Passage en direct d'un créateur ou streamer favori sur Twitch ou YouTube.
- **Action & Synergie** : Illumination de la pièce en violet Twitch ou rouge YouTube dès qu'un créateur favori passe en direct.
- **Plugins complémentaires associés** :
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) & [Alt Éclairages & Effets LED (Twinkly)](https://alt-erre.github.io/jeedom-docs/altTwinkly/) : ambiance lumineuse thématique.
  - [Alt Air Média](https://alt-erre.github.io/jeedom-docs/altAirMedia/) & [Alt Frame & Smart TV (Samsung)](https://alt-erre.github.io/jeedom-docs/altSamsungTv/) : affichage du direct sur grand écran.
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : toast de notification d'événement.

### 2. Hub Discord & Événements Communautaires sur Kiosk TV
- **Déclencheur** : Notification d'événement serveur ou salon vocal actif.
- **Action & Synergie** : Visualisation en direct des membres en ligne et salons vocaux actifs sur l'écran du salon.
- **Plugins complémentaires associés** :
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : tuile de statistiques Discord.
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) : carillon d'annonce discret.

### 3. Sanctuaire d'Étude & Filtrage des Notifications Vidéo
- **Déclencheur** : Plage horaire de devoirs scolaires.
- **Action & Synergie** : Suspension des alertes vidéo pendant les créneaux d'étude et de devoirs des enfants.
- **Plugins complémentaires associés** :
  - [Alt Vie Scolaire (Pronote)](https://alt-erre.github.io/jeedom-docs/altPronote/) & [Alt Vie Scolaire (Educartable)](https://alt-erre.github.io/jeedom-docs/altEducartable/) : verrouillage pendant les devoirs.

---

## 5. Confidentialité, Protection des Données & Mesures de Sécurité

- **Communication directe sans serveur intermédiaire** : votre box Jeedom communique directement en HTTPS/WSS (`TLS 1.2+`) avec les API officielles de Twitch (`api.twitch.tv`), Google/YouTube (`googleapis.com` / `youtube.com`), Meta/Instagram (`graph.instagram.com` / `graph.facebook.com`) et Discord (`discord.com`). Aucune clé, statistique ou liste d'abonnements ne transite par un serveur tiers de l'auteur.
- **Isolation stricte des secrets (`0600` & `.htaccess`)** : les clés API, secrets OAuth2 et tokens Bot sont stockés hors de la base SQL et hors du DOM navigateur, dans `plugins/altSocial/data/profiles/accounts.json` verrouillé en permissions `0600` dans un dossier `0700` protégé par `.htaccess` (`Require all denied`).
- **Zéro secret dans `ps aux` ni dans les logs** : aussi bien le worker ponctuel Cron que le démon temps réel lisent leur configuration et la clé API interne Jeedom exclusivement depuis un fichier JSON temporaire `0600` dans `/tmp/jeedom/altSocial/`, supprimé dès la fin de l'exécution ou l'arrêt du démon.
- **Clause de non-affiliation** : ce plugin est un développement indépendant et n'est ni affilié, ni approuvé, ni édité par Jeedom SAS, Twitch Interactive Inc., Google LLC, Meta Platforms Inc. ou Discord Inc.

---

## 6. Support & Licence

- **Documentation en ligne** : [https://alt-erre.github.io/jeedom-docs/altSocial/](https://alt-erre.github.io/jeedom-docs/altSocial/)
- **Changelog** : [https://alt-erre.github.io/jeedom-docs/altSocial/changelog](https://alt-erre.github.io/jeedom-docs/altSocial/changelog)
- **Tickets & Support** : [https://github.com/alt-erre/jeedom-docs/issues](https://github.com/alt-erre/jeedom-docs/issues)
- **Auteur** : Aurélien Léovant (`alt-erre`) - Licence `Propriétaire - Tous droits réservés` (réinstallations illimitées sur les équipements de l'acheteur conformément aux CGU du Jeedom Market).
