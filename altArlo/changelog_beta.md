# Changelog Beta - Alt Caméras & Sécurité (Arlo) (`altArlo`)

Ce document résume les fonctionnalités en cours d'ajout et les correctifs publiés sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altArlo/changelog).

---

## [0.1.0-beta.59] - 2026-12-05

- Correction d'un avertissement PHP lors de l'affichage des widgets sur certaines versions de Jeedom et amélioration de la détection de la couleur de catégorie de la barre de titre.

## [0.1.0-beta.58] - 2026-12-02

- Ajout du **son en direct** dans le mode **24 IPS Natif (Vidéo + Audio)** avec **zéro charge processeur supplémentaire** sur la box Jeedom :
  - Transmission directe du flux audio natif de la caméra (décodé matériellement par votre navigateur, téléphone, tablette ou ordinateur, sans aucun ré-encodage sur la box domotique) et adaptation automatique si le microphone d'une caméra est désactivé ;
  - Ajout d'un bouton **`Activer le son` / `Son actif`** dans la fenêtre Direct du Panel et du Widget Dashboard permettant d'activer ou couper l'écoute instantanément sans relancer le flux vidéo.

## [0.1.0-beta.57] - 2026-12-02

- Suppression complète des saccades périodiques sur le flux vidéo **24 IPS Natif** :
  - Calibrage intelligent du tampon de lecture vidéo sur l'intervalle réel des images clés des caméras Arlo afin d'assurer une lecture matérielle continue et parfaitement fluide (sans saut ni micro-gel toutes les 2 secondes) sur navigateur comme sur iPhone, iPad et Mac.
- Fiabilisation du tout premier lancement du Direct (Live) à froid (notamment juste après une mise à jour ou lorsque la caméra sort d'une veille prolongée) :
  - Allongement du délai d'accrochage initial pendant le réveil radio de la caméra, rafraîchissement préalable de la session avant le premier appel d'ouverture et relance automatique d'une nouvelle session vidéo directe une fois la caméra réveillée sans retomber sur le mode secours « Clichés HD ».

## [0.1.0-beta.56] - 2026-12-02

- Passage du mode **24 IPS Natif** en **vrai flux vidéo matériel temps réel (`< 1 s` de latence)** sans ralentissement ni décalage par rapport au direct :
  - Suppression du ré-encodage image par image côté box domotique (qui saturait le processeur, plafonnait la cadence sous 24 IPS et accumulait 10 à 25 secondes de retard au ralenti) au profit de la transmission directe du flux vidéo natif de la caméra décodé matériellement par l'écran (Mac, PC, iPhone, iPad, Android) ;
  - Démarrage calé automatiquement sur l'instant présent du direct avec maintien continu de la synchronisation temps réel (`< 1 s`) et accélération du décodage sur les modes 12, 8 et 6 IPS.

## [0.1.0-beta.55] - 2026-12-02

- Rétablissement complet du flux vidéo Direct (Live) **24 IPS Natif** (ainsi que 12, 8 et 6 IPS) sur tous les supports (Mac, PC, iPhone, iPad et application mobile) sans bascule intempestive sur le mode secours « Clichés HD » :
  - Correction de la négociation du flux vidéo direct auprès des serveurs Arlo et suppression d'un second ordre de réveil qui interrompait le flux tout juste ouvert sur la station SmartHub ;
  - Correction du dialogue avec les serveurs vidéo Arlo lors de l'ouverture des pistes vidéo et renouvellement silencieux automatique du jeton au lancement d'un Direct après plus de 2 heures (toujours sans aucun envoi d'e-mail 2FA) ;
  - Suppression de la mise en mémoire tampon du serveur web sur le flux vidéo continu afin d'assurer un affichage immédiat et fluide sur Safari (iOS, iPadOS, macOS), Chrome, Edge et Firefox.

## [0.1.0-beta.54] - 2026-12-01

- Correction de l'adresse d'enregistrement du « Navigateur de Confiance 14 jours » auprès d'Arlo (`startPairingFactor` au lieu de `startPairing`, qui renvoyait une erreur 404 invisible et obligeait le démon à redemander un code 2FA par e-mail toutes les 2 heures).
- Prise en compte immédiate de la finalisation directe du jeton lors du renouvellement silencieux et fiabilisation de l'arrêt/relance automatique du démon lors des mises à jour du plugin.

## [0.1.0-beta.53] - 2026-11-30

- Correction définitive des reconnexions 2FA par e-mail toutes les 2 heures (`01:38 -> 03:41 -> 05:45 -> 07:48 -> 09:50`) :
  - Correction du paramètre de type d'appareil lors de la demande initiale de code 2FA et de la capture des cookies de session d'authentification afin que les serveurs Arlo délivrent et conservent systématiquement le jeton d'appairage « Navigateur de Confiance » valable 14 jours ;
  - Suppression des appels de vérification redondants (`session/v2` toutes les 90 s et `validateAccessToken` toutes les 45 min) tant que le flux temps réel SSE et ses battements de cœur (`keep-alive`) avec le SmartHub sont actifs.

## [0.1.0-beta.52] - 2026-11-29

- Correction définitive des reconnexions 2FA par e-mail toutes les 2 heures (`09:06 -> 11:07 -> 13:08 -> ...`) :
  - Restauration de l'enregistrement officiel du « Navigateur de Confiance 14 jours » (`startPairing` du portail Web `my.arlo.com`) après validation d'un code 2FA (et automatiquement dès le démarrage du démon sur la session en cours), permettant de renouveler le jeton toutes les 2 heures de façon 100 % silencieuse sans aucun envoi d'e-mail ni de SMS pendant 14 jours ;
  - Maintien continu du flux temps réel SSE (avec acquittement bidirectionnel toutes les 90 s et partage des cookies de session, sans coupure ni réouverture périodique toutes les 15 minutes).

## [0.1.0-beta.51] - 2026-11-26

- Correction du flux vidéo Direct (Live) 24 IPS / 12 IPS / 8 IPS / 6 IPS qui basculait en mode secours `CLICHÉS HD` :
  - Correction de la négociation du flux vidéo direct RTSPS et de la transmission du jeton de flux lors de l'ouverture des pistes vidéo ;
  - Diffusion du Direct via un flux vidéo HTTP continu unique (sans requêtes image par image répétées) pour restituer toute la fluidité 24 / 12 / 8 / 6 IPS sur iPhone, iPad, Mac et PC tout en ménageant le processeur de la box Jeedom Luna.
- Correction de l'habillage graphique du sélecteur de mode (`24 IPS Natif`, `12 IPS`, etc.) et des boutons d'action dans la fenêtre Direct (Live).

## [0.1.0-beta.50] - 2026-11-25

- Correction de l'erreur `Session Cloud Arlo révoquée par le serveur Arlo (code 2015 sur users/devices_post_refresh)` survenant au bout de 6 heures :
  - Suppression du rechargement complet d'inventaire toutes les 6 heures et de la tentative de ré-authentification anticipée qui ouvrait une seconde connexion concurrente et provoquait une auto-révocation (erreur 2015) ;
  - Mise en cache locale de l'inventaire des équipements pour maintenir le flux temps réel SSE et la session actifs en continu sur la durée.
- Correction de l'erreur `Paramètres IMAP incomplets (serveur, identifiant ou mot de passe manquant)` lors de l'auto-reconnexion 2FA par E-mail :
  - Conservation automatique des paramètres IMAP enregistrés et déduction automatique du serveur IMAP à partir de l'adresse e-mail (Yahoo / `ymail.com`, Gmail, Outlook / Hotmail, iCloud, Orange, Free, SFR, La Poste, Bbox).

## [0.1.0-beta.49] - 2026-11-24

- Correction de la perte de session Arlo après quelques heures (`1024 - Saisissez à nouveau vos identifiants. sur session/v2`) :
  - Lorsqu'un serveur Arlo recycle son cookie de navigation interne sur `session/v2` alors que le jeton d'accès principal est toujours valide sur `users/devices`, le démon conserve désormais la session active au lieu de la déclarer expirée.
- Correction de l'erreur `Protection Cloudflare active sur ocapi-app.arlo.com (HTTP 403)` lors du renouvellement automatique :
  - Suppression du conflit interne de cookies qui faisait échouer le moteur `curl_cffi` à la 2e étape d'authentification et empêchait l'enregistrement du « Navigateur de Confiance » (14 jours).
- Fiabilisation de la réception du code 2FA par E-mail (IMAP SSL, notamment Yahoo Mail / `ymail.com`) :
  - Lecture ultra-rapide des en-têtes d'e-mails sans téléchargement des pièces jointes des autres messages de la boîte de réception, prise en charge des dossiers `Bulk` / `Bulk Mail`, et extension du délai d'attente de 50 s à 90 s.

## [0.1.0-beta.48] - 2026-11-22

- Correction de l'envoi répété d'un e-mail de vérification 2FA Arlo toutes les 2 heures :
  - Suppression de la réinitialisation périodique de la session web interne au bout de 1h50 et de la tentative de ré-authentification anticipée à 1h55 qui invalidaient la session active toutes les 2 heures et déclenchaient une reconnexion 2FA automatique ;
  - Maintien continu des cookies de session actifs avec les serveurs Arlo tant que le flux temps réel et les battements de cœur (`keep-alive`) sont acceptés.

## [0.1.0-beta.47] - 2026-11-19

- Correction de l'apparition d'anciennes captures au milieu des images du Direct (Live) :
  - Filtrage strict par empreinte d'image et exclusion des anciennes vignettes d'enregistrements de mouvement lors du flux Direct ;
  - Suppression du repli vers l'ancienne capture du widget pendant le chargement des trames Live.
- Correction de la fluidité du Direct (Live) dans tous les modes (24 IPS, 12 IPS, 8 IPS, 6 IPS) :
  - Correction du paramètre d'analyse vidéo `ffmpeg` (`nobuffer`) et du relais RTSPS qui faisaient échouer l'ouverture du flux vidéo continu des caméras 2K/4K et basculer sur le mode secours image par image ;
  - Réveil immédiat de la caméra via le SmartHub dès la première tentative et suppression du blocage temporaire de 30 minutes lorsqu'une caméra sur batterie met plusieurs secondes à se réveiller.

## [0.1.0-beta.46] - 2026-11-18

- Correction de l'erreur `Expecting value: line 1 column 1 (char 0)` lors du clic sur **« 1. Demander un code 2FA »** et lors du renouvellement automatique de la session Cloud Arlo :
  - Suppression du conflit de cookies de session qui faisait échouer la lecture de la réponse d'authentification Arlo lorsqu'une ancienne session était présente ;
  - Fiabilisation de l'envoi immédiat du code 2FA (E-mail / SMS) et du maintien de la session Cloud Arlo lors de l'ouverture des flux Direct (Live).

## [0.1.0-beta.45] - 2026-11-18

- Correction de l'erreur `Votre session Cloud Arlo est arrivée à expiration (« Access token is expired »)` lors de l'ouverture du Direct (Live) après 2 heures :
  - Le démon renouvelle désormais automatiquement et silencieusement le jeton Cloud Arlo en arrière-plan avant son échéance de 2 heures ainsi qu'immédiatement en cas d'expiration détectée à l'ouverture d'un flux Live ;
  - Fiabilisation de l'appairage « Navigateur de Confiance » (valable 14 jours sans envoi de SMS ni d'e-mail) lors de la connexion 2FA.
- Amélioration majeure de la fluidité du Direct (Live) sur Chrome (macOS / Windows), Safari et mobile en mode **🎬 24 IPS Natif** et **⚡ 12 IPS** :
  - Transmission directe des images vidéo en mémoire sans fichier tampon intermédiaire ni perte de trame ;
  - Suppression du double téléchargement d'image par trame sous Chrome et décodage matériel asynchrone sans saccade.

## [0.1.0-beta.44] - 2026-11-18

- Correction du respect effectif des cadences d'images (20 IPS, 12 IPS, 8 IPS, 6 IPS) sur iPhone, iPad et connexion VPN :
  - Déblocage de l'ouverture du flux vidéo direct RTSPS auprès des serveurs Arlo (transmission du jeton sur la commande `SETUP trackID`, en-têtes mobiles `startStream` épurés sur la session unique et compatibilité universelle H.264 / HEVC 2K/4K) afin d'éviter la bascule sur le mode secours « Clichés HD » ;
  - Chargement pipeliné des images pour éliminer le bridage lié à la latence réseau/VPN sur mobile et ajout d'un badge indicateur de la cadence active en haut à gauche du Direct (Live).

## [0.1.0-beta.43] - 2026-11-18

- Ajout du choix du mode et de la cadence d'images du Direct (Live), réglable par défaut dans la configuration du plugin et commutable à la volée directement dans la fenêtre du Live :
  - **🎬 24 IPS Natif (Vidéo H.264)** : flux vidéo H.264 natif sans ré-encodage (15 à 24 IPS comme dans l'application Arlo, charge CPU minimale) avec aperçu image instantané ;
  - **⚡ 12 IPS Haute Fluidité (JPEG)** : flux JPEG rapide compatible tous navigateurs ;
  - **⚖️ 8 IPS Équilibré (JPEG)** : compromis fluidité / ressources ;
  - **🌱 6 IPS Éco CPU (Luna)** : mode basse consommation processeur pour box Jeedom Luna ;
  - **📸 Direct HD Séquentiel (Clichés)** : rafale de clichés Cloud HD.

## [0.1.0-beta.42] - 2026-11-17

- Amélioration majeure de la fluidité et du nombre d'images par seconde (IPS) du Direct (Live) : passage du flux vidéo de 2,5 à **8 images/s**, service direct ultra-rapide des trames depuis la mémoire vive (sans solliciter la base de données à chaque image), tolérance au temps de réveil radio des caméras sur batterie pour privilégier le flux vidéo continu RTSPS, et accélération de l'enchaînement des images en mode Direct HD séquentiel.

## [0.1.0-beta.41] - 2026-11-17

- Correction de l'actualisation en temps réel de l'image en Direct (Live) : rétablissement de la négociation prioritaire du flux vidéo direct RTSPS (2,5 images/s) sur la session unique du démon et déblocage du rafraîchissement continu des trames en mode Direct HD séquentiel (remise à l'état disponible de la caméra après un échec `weblivestream`, réveil systématique via le SmartHub et préchargement fluide des images sans scintillement).

## [0.1.0-beta.40] - 2026-11-17

- Correction du message d'erreur `Rejet temporaire Arlo (users/devices) ignoré - la session Cloud est toujours valide.` à l'ouverture du Direct (Live) : la validité du jeton est désormais contrôlée directement sur l'API des équipements (`users/devices`) et toute requête intervenant au moment du renouvellement automatique des 3 heures est rejouée de façon transparente avec le nouveau jeton sans interrompre le Direct (Live).

## [0.1.0-beta.39] - 2026-11-16

- Correction du renouvellement silencieux de la session Cloud Arlo à l'échéance des 3 heures du jeton (`1024 - Saisissez à nouveau vos identifiants. sur session/v2`) : le démon renouvelle désormais automatiquement et silencieusement le jeton via le « Navigateur de Confiance » (valable 14 jours) avant toute sollicitation du canal SMS ou E-mail IMAP.
- Maintien périodique toutes les 15 minutes des cookies de confiance d'authentification Arlo et suppression des doublons de messages d'erreur dans les journaux.
- Amélioration de la gestion IMAP (prise en charge automatique des mots de passe d'application copiés avec espaces et arrêt immédiat des tentatives en cas d'identifiants IMAP refusés par le serveur mail).

## [0.1.0-beta.38] - 2026-11-14

- Correction de la lecture des états groupés (`resource: "cameras"`) renvoyés par le SmartHub Arlo lorsqu'un grand nombre de caméras y sont rattachées : le décodage complet des trames multi-blocs permet désormais de remonter immédiatement le véritable niveau de batterie, la qualité du signal RF et l'état « Hors ligne · Batterie déchargée » (`🪫 0%`) de chaque caméra (au lieu de rester figé sur les valeurs par défaut `Surveillance active · 🔋 100 % · 📶 3/4`).
- Protection de l'état « Hors ligne » des caméras rattachées à un SmartHub lors des rafraîchissements d'inventaire Cloud afin que l'état en ligne du SmartHub ne masque jamais une caméra dont la batterie est vide.

## [0.1.0-beta.37] - 2026-11-14

- Correction de la détection des caméras hors ligne et à batterie déchargée : les caméras dont la batterie est vide ou qui ne répondent plus s'affichent désormais immédiatement en « Hors ligne · Batterie déchargée » avec une batterie à `0 %` (`🪫 0%`) et un signal `⚠️ Hors ligne` (au lieu d'afficher « En ligne / Surveillance active » avec `100 %` de batterie) aussi bien sur les tuiles du Dashboard que dans le tableau de bord Accueil.
- Mise à jour du compteur « Caméras & Vidéo » du Dashboard Accueil pour ne comptabiliser comme actives que les caméras réellement en ligne et indiquer clairement le nombre de caméras hors ligne.

## [0.1.0-beta.36] - 2026-11-13

- Suppression des conflits internes de connexion (« code 2015 : compte ouvert simultanément sur un autre appareil ») : unification stricte de l'identité de session Web entre le flux temps réel, les commandes et le Direct (Live), partage des cookies de session et verrouillage contre toute requête parallèle pendant une connexion 2FA.
- Correction définitive de l'erreur `HTTP error 502 Bad Gateway sur weblivestream-z1-prod.arlo.com` lors de l'ouverture du Direct (Live) avec bascule immédiate sur le mode « Direct HD séquentiel ».

## [0.1.0-beta.35] - 2026-11-12

- Protection complète contre la suppression du plugin lors d'une mise à jour Jeedom (`plugin_info/pre_install.php`) : bascule automatique de la branche GitHub `master` vers `beta`, sauvegarde préventive des fichiers de session/auto-reconnexion et libération immédiate de la RAM `/tmp/jeedom` à la fermeture du flux Live.

## [0.1.0-beta.34] - 2026-11-12

- Sécurisation du processus de mise à jour Jeedom (`altArlo_pre_update` / `altArlo_update`) : arrêt du démon et purge du cache Live avant le remplacement des fichiers, et maintien automatique de l'activation du plugin si la fenêtre Direct (Live) ou le Dashboard était ouvert pendant la mise à jour.

## [0.1.0-beta.33] - 2026-11-12

- Correction de l'erreur `HTTP error 502 Bad Gateway sur weblivestream-z1-prod.arlo.com` à l'ouverture du flux Direct (Live) : amélioration de la négociation RTSPS et bascule instantanée sur le moteur « Direct HD séquentiel » sans endormir la caméra.

## [0.1.0-beta.32] - 2026-11-12

- Correction de l'erreur `1024 - Saisissez à nouveau vos identifiants. sur session/v3` et fiabilisation du maintien de session Cloud Arlo.
- Correction du renouvellement silencieux (« Navigateur de Confiance ») et de l'auto-reconnexion 2FA (prise en compte immédiate de la ressaisie des identifiants via le bouton Sauvegarder, réinitialisation automatique du délai d'attente de 30 minutes et bascule directe sur l'e-mail IMAP lorsqu'aucun équipement SMS 4G n'est présent).

## [0.1.0-beta.31] - 2026-11-12

- Correction de l'affichage responsive du Dashboard Accueil sur petits écrans et tablettes (suppression du chevauchement des blocs « Catégories Arlo » et « Pièces / Zones » avec les tuiles des équipements, et barres de filtres horizontales glissables sur mobile).

## [0.1.0-beta.30] - 2026-11-11

- Ajout d'un Dashboard complet dans le menu Accueil de Jeedom (vue d'ensemble par catégorie et par pièce, cartes KPI avec actions groupées, Mur Vidéo 16:9, Synthèse, Widgets, Tableau technique, Direct Live et Bibliothèque intégrés).

## [0.1.0-beta.29] - 2026-11-10

- Implémentation complète du protocole d'appairage et de renouvellement silencieux « Trusted Browser » d'Arlo.

## [0.1.0-beta.28] - 2026-11-08

- Suppression des reconnexions 2FA toutes les 2 heures grâce à la persistance des cookies « Navigateur de Confiance » et au renouvellement silencieux.
- Maintien de session haute fréquence toutes les 90 s et protection de la session Web en journée.

## [0.1.0-beta.27] - 2026-11-08

- Amélioration de la lisibilité et des contrastes du thème clair (Blanc / Light Glass) sur les widgets.

## [0.1.0-beta.26] - 2026-11-07

- Correction d'un problème d'accès à la page de configuration sous Jeedom 4.4+.

## [0.1.0-beta.25] - 2026-11-06

- Ajout de l'option de coloration de la barre de titre par catégorie et harmonisation de l'en-tête des widgets.

## [0.1.0-beta.24] - 2026-11-05

- Priorité au flux RTSPS natif sans verrouillage Web préalable.
- Synchronisation temps réel SSE userStreamActive et relais HTTP/2 curl_cffi.
- Moteur de repli automatique « Direct HD séquentiel » pour les caméras Arlo WebRTC-only.

## [0.1.0-beta.23] - 2026-11-05

- Correction de l'erreur HTTP error 502 Bad Gateway à l'ouverture du flux Direct.
- Prise en charge complète de MPEG-DASH et durcissement de LocalRtspTlsRelay.
- Cascade automatique multi-protocole et journalisation diagnostique.

## [0.1.0-beta.22] - 2026-11-05

- Détection exacte de l'expiration Access token is expired dans le démon.
- Arrêt immédiat sans boucle inutile et reprise transparente sur startStream & users/library.
- Affichage dédié « Session expirée » dans la fenêtre Direct et la Galerie.

## [0.1.0-beta.21] - 2026-11-05

- Réparation complète du Flux Direct Live sur les widgets.
- Réparation de la lecture des vidéos de la Bibliothèque Cloud Arlo, Base SD/USB & Clips RAM sur tous les navigateurs.

## [0.1.0-beta.20] - 2026-11-05

- Suppression des cookies Cloudflare éphémères figés dans session.json.
- Handshake 2FA officiel complet & endpoints universels session/v2.
- Protection contre la double relance concurrente au démarrage de la box.
- Diagnostic exact dans les logs Jeedom.

## [0.1.0-beta.19] - 2026-11-04

- Verrouillage Singleton du démon et suppression des sous-processus curl concurrents.
- Élimination des auto-invalidations par faux positifs.
- Maintien de session nocturne 24h/24.
- Suppression des accès CLI concurrents et des rafales post-capture.

## [0.1.0-beta.18] - 2026-11-01

- Arrêt automatique de l'ancien processus démon en RAM lors d'une mise à jour ou d'une demande 2FA.
- Bascule automatique de canal 2FA en cas de quota 1110 sur un facteur.
- Support élargi de la « Méthode 2 : Import rapide Token / Commande cURL ».

## [0.1.0-beta.17] - 2026-11-01

- Protection contre le blocage Arlo 1110 lors de l'Auto-Reconnexion 2FA.

## [0.1.0-beta.16] - 2026-11-01

- Arrêt propre du démon sans trace cffi callback buffer_callback.

## [0.1.0-beta.15] - 2026-11-01

- Contrat natif Kiosk TV 10-Foot.

## [0.1.0-beta.14] - 2026-11-01

- Mode « 🔴 Live ».
- Refonte complète de la « 🖼️ Galerie Photos & Vidéos » en vraie grille visuelle de vignettes.

## [0.1.0-beta.13] - 2026-10-31

- Attribution automatique de la catégorie et du type d'équipement Jeedom.

## [0.1.0-beta.12] - 2026-10-31

- Affichage du numéro de version du plugin dans l'interface de gestion.

## [0.1.0-beta.11] - 2026-10-31

- Exploitation native du Stockage Local de la Base SmartHub Arlo.

## [0.1.0-beta.10] - 2026-10-31

- Stockage 100 % Cloud Arlo pour les vidéos & Galerie en Streaming direct.

## [0.1.0-beta.9] - 2026-10-31

- Bouton « Vidéo » & Enregistrement de clips MP4.
- Archivage local & Modale Galerie Photos & Vidéos intégrée.
- Affichage des vignettes sur toutes les caméras.
- Lisibilité et contraste des textes sur les widgets.

## [0.1.0-beta.8] - 2026-10-31

- Prise en charge sécurisée de l'expéditeur SMS alphanumérique « Arlo » lorsque le plugin officiel SMS de Jeedom filtre les numéros non autorisés.

## [0.1.0-beta.7] - 2026-10-31

- Reconnexion Automatique 2FA 100 % autonome.

## [0.1.0-beta.6] - 2026-10-31

- Protection anti-révocation du jeton Cloud Arlo lors de la synchronisation.
- Détection temps réel de l'expiration de session & Maintien de session.
- Exécution des actions et rafraîchissement des widgets Dashboard.

## [0.1.0-beta.5] - 2026-10-30

- Élimination des timeouts sur le callback interne vers Jeedom.

## [0.1.0-beta.4] - 2026-10-30

- Authentification 2FA Cloud sous Linux/Debian.
- Auto-installation transparente.

## [0.1.0-beta.3] - 2026-10-30

- Port socket interne dédié 55102.

## [0.1.0-beta.2] - 2026-10-27

- Ajout d'animations visuelles sur les boutons des widgets Dashboard et Mobile.

## [0.1.0-beta.1] - 2026-10-23

- Première version Beta.
- Moteur Python natif 100 % indépendant.
- Double méthode d'authentification Cloud Arlo.
- Auto-découverte complète du parc matériel Arlo.
- **Support dynamique des Modes Personnalisés & Plannings** : création automatique des commandes d'action pour chaque mode personnalisé défini dans l'application Arlo.
- Gestion avancée de l'alimentation.
- Widgets personnalisés « Dark Glass » (Dashboard & Mobile).
- Sécurité renforcée.
