# Changelog Beta - Alt Frame & Smart TV (Samsung) (`altSamsungTv`)

Ce document résume les fonctionnalités en cours d'ajout et les correctifs publiés sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altSamsungTv/changelog).

---

## [0.1.0-beta.30] - 2026-12-07

- Optimisation de la vérification périodique de l'état du démon (réduction importante de la charge CPU toutes les 5 minutes, notamment sur Jeedom Luna).

## [0.1.0-beta.29] - 2026-12-05

- Correction d'un avertissement PHP lors de l'affichage des widgets sur certaines versions de Jeedom et amélioration de la détection de la couleur de catégorie de la barre de titre.

## [0.1.0-beta.28] - 2026-11-25

- Correction d'une erreur de doublon de nom (`Duplicate entry`) lors de la sauvegarde d'un téléviseur ou vidéoprojecteur découvert dans une pièce où un équipement d'un autre plugin porte déjà le même nom.

## [0.1.0-beta.27] - 2026-11-23

- Ajout d'un bouton corbeille sur les widgets (Dashboard & Mobile) et d'une commande permettant de supprimer une œuvre ou photo de la mémoire du téléviseur Samsung **The Frame**, avec bascule automatique sur l'œuvre suivante.

## [0.1.0-beta.26] - 2026-11-22

- Correction du renommage personnalisé des œuvres du Mode Art depuis le bouton crayon du widget Dashboard et ajout du renommage rapide sur le widget Mobile.

## [0.1.0-beta.25] - 2026-11-22

- Ajout d'un bouton **« Scanner le réseau »** permettant de détecter et créer automatiquement les téléviseurs Samsung Smart TV, les écrans **The Frame** et les vidéoprojecteurs Samsung (**The Premiere**, **The Freestyle**) présents sur le réseau local.
- Identification automatique du type d'appareil (*The Frame*, *Vidéoprojecteur* ou *Smart TV*), du modèle, de l'adresse IP et de l'adresse MAC (Wake-on-LAN).

## [0.1.0-beta.24] - 2026-11-08

- Amélioration de la lisibilité et des contrastes du thème clair (Blanc / Light Glass) sur les widgets.

## [0.1.0-beta.23] - 2026-11-07

- Correction d'un problème d'accès à la page de configuration sous Jeedom 4.4+.

## [0.1.0-beta.22] - 2026-11-06

- Ajout de l'option de coloration de la barre de titre par catégorie et harmonisation de l'en-tête des widgets.

## [0.1.0-beta.21] - 2026-11-02

- Ajout de la compatibilité avec l'interface grand écran Kiosk TV.

## [0.1.0-beta.20] - 2026-11-01

- Correction de l'alignement de la barre de volume sur le widget Dashboard.
- Mise en valeur des œuvres The Frame & vignettes multimédias (Dashboard & Mobile).

## [0.1.0-beta.19] - 2026-10-31

- Ajout d'un sélecteur rapide de plafond de volume directement sur le widget Dashboard.

## [0.1.0-beta.18] - 2026-10-31

- Attribution automatique de la catégorie et du type d'équipement Jeedom.

## [0.1.0-beta.17] - 2026-10-31

- Affichage du numéro de version du plugin dans l'interface de gestion.

## [0.1.0-beta.16] - 2026-10-27

- Ajout du plafonnement dynamique du volume maximum par mode.

## [0.1.0-beta.15] - 2026-10-27

- Ajout d'animations visuelles sur les boutons des widgets Dashboard et Mobile.

## [0.1.0-beta.14] - 2026-10-23

- Téléversement direct d'une œuvre / photo depuis le widget.

## [0.1.0-beta.13] - 2026-10-21

- Épuration du widget Dashboard & repli automatique de la barre d'outils du navigateur.

## [0.1.0-beta.12] - 2026-10-21

- Ouverture d'URL dans le navigateur Web Samsung Internet sur Tizen 2020-2025+.

## [0.1.0-beta.11] - 2026-10-20

- Ouverture d'URL dans le navigateur Web intégré en plein écran.

## [0.1.0-beta.10] - 2026-10-20

- **Détection de l'orientation de l'écran et rotation motorisée (The Frame)**.

## [0.1.0-beta.9] - 2026-10-20

- Rendu visuel fidèle à la base altAirMedia.

## [0.1.0-beta.8] - 2026-10-20

- Vignette au format 16:9 et visuel dynamique par Source / Application dans la Carte État (Dashboard & Mobile).

## [0.1.0-beta.7] - 2026-10-20

- Harmonisation graphique des widgets Dashboard et Mobile.

## [0.1.0-beta.6] - 2026-10-20

- Mode de communication « Local direct ».

## [0.1.0-beta.5] - 2026-10-19

- Maintien de la sélection active dans les menus déroulants « Œuvre » et « Passe-partout » du widget.

## [0.1.0-beta.4] - 2026-10-19

- Nommage personnalisé des œuvres du Mode Art (The Frame).
- Sélecteur « Passe-partout » sur Samsung The Frame.
- Aperçu miniature de l'œuvre en cours dans le cadre du widget.

## [0.1.0-beta.3] - 2026-10-19

- Liste des œuvres du Studio The Frame.
- **Sortie de veille prolongée sur Samsung Smart TV & The Frame**.

## [0.1.0-beta.2] - 2026-10-19

- Lancement des applications Smart TV.
- Sélection des sources HDMI sur Samsung The Frame.
- Widget Dashboard & Mobile.
- Ajout des applications **Apple Music** , **france.tv** , **TF1+** , **ARTE** et **Max** , avec migration automatique des équipements existants.

## [0.1.0-beta.1] - 2026-10-19

- Pilotage 100 % en local des téléviseurs **Samsung Smart TV ** et **The Frame** sans dépendance au Cloud SmartThings.
- Prise en charge complète du **Mode Art de The Frame** : état actif, bascule TV/Art, réglage de la luminosité Mode Art, sélection des passe-partout , navigation dans la galerie et récupération de la vignette de l'œuvre affichée.
- Téléversement direct d'images locales ou d'URLs vers le Mode Art de The Frame local D2D.
- Lecture et contrôle exact du volume et de la sourdine 'API locale RenderingControl , sélection des sources HDMI, lancement direct des applications Tizen et télécommande complète.
- Transmission sécurisée du jeton d'appairage au démon temporaire protégé.
- Documentation complète des mesures de sécurité et de confidentialité.
