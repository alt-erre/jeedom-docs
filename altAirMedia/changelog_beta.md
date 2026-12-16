# Changelog Beta - Alt Air Média (`altAirMedia`)

Ce document résume les fonctionnalités en cours d'ajout et les correctifs publiés sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altAirMedia/changelog).

---

## [0.1.0-beta.26] - 2026-12-16

- Optimisation importante de la consommation mémoire du démon, en particulier lorsque plusieurs HomePod sont en lecture simultanée ou en groupe Multiroom (élimination des téléchargements redondants de pochettes, traitement regroupé des mises à jour de lecture et libération périodique de la mémoire).

## [0.1.0-beta.25] - 2026-12-10

- Filtrage intelligent du panneau Multiroom AirPlay 2 : le menu *« Retirer une enceinte »* n'affiche plus que les enceintes actuellement couplées (masqué si autonome) et *« Ajouter une enceinte »* masque celles déjà dans le groupe.

## [0.1.0-beta.24] - 2026-12-10

- Correction de l'affichage *« En attente de lecture »* sous le titre d'un morceau en cours de lecture lorsque l'artiste n'est pas renseigné.

## [0.1.0-beta.23] - 2026-12-10

- Propagation en temps réel de l'état de groupement Multiroom AirPlay 2 sur les widgets des enceintes de destination (badge Multiroom ambré et liste des enceintes groupées visibles aussi sur le HomePod couplé, avec retrait possible depuis l'un ou l'autre).

## [0.1.0-beta.22] - 2026-12-10

- Affichage propre des sources HomePod sur le widget (**`Apple Music`** au lieu de `AirMusic` et **`AirPlay`** au lieu de `com.apple.tvairplayd`).

## [0.1.0-beta.21] - 2026-12-10

- Correction de l'ajout et du retrait d'enceintes AirPlay 2 depuis le widget Dashboard (validation de la liste déroulante par Jeedom et résolution fiable de l'identifiant UUID AirPlay 2 de chaque HomePod).

## [0.1.0-beta.20] - 2026-12-10

- Ajout d'un bouton et d'un panneau interactif **Multiroom AirPlay 2** directement sur le widget Dashboard pour voir les enceintes groupées et ajouter/retirer une enceinte en 1 clic (avec rafraîchissement automatique du cache widget).

## [0.1.0-beta.19] - 2026-12-10

- Affichage de la source active (*Apple Music*, *Podcasts*, *AirPlay*…) sur les HomePod (avec badge et vignette dédiés).
- Remontée en temps réel et pilotage du groupement Multiroom AirPlay 2 (liste des enceintes groupées, ajout/retrait d'enceintes et badge Multiroom sur le widget).
- Ajout des boutons de saut rapide `-15 s` / `+15 s` (Dashboard & Mobile) et amélioration de l'application du plafond de volume sur les HomePod au repos.

## [0.1.0-beta.18] - 2026-12-10

- Élimination des avertissements répétitifs dans le journal du démon en mode « Défaut » (jaquettes absentes et réponses RTSP non sollicitées) et réduction des requêtes réseau inutiles sur les flux sans pochette.

## [0.1.0-beta.17] - 2026-12-07

- Optimisation de la vérification périodique de l'état du démon (réduction importante de la charge CPU toutes les 5 minutes, notamment sur Jeedom Luna).

## [0.1.0-beta.16] - 2026-12-05

- Correction d'un avertissement PHP lors de l'affichage des widgets sur certaines versions de Jeedom et amélioration de la détection de la couleur de catégorie de la barre de titre.

## [0.1.0-beta.15] - 2026-11-08

- Amélioration de la lisibilité et des contrastes du thème clair (Blanc / Light Glass) sur les widgets.

## [0.1.0-beta.14] - 2026-11-07

- Correction d'un problème d'accès à la page de configuration sous Jeedom 4.4+.

## [0.1.0-beta.13] - 2026-11-06

- Ajout de l'option de coloration de la barre de titre par catégorie et harmonisation de l'en-tête des widgets.

## [0.1.0-beta.12] - 2026-11-02

- Ajout de la compatibilité avec l'interface grand écran Kiosk TV.

## [0.1.0-beta.11] - 2026-11-01

- Correction de l'alignement de la barre de volume sur le widget Dashboard.
- Mise en valeur immersive des jaquettes multimédias (Dashboard & Mobile).

## [0.1.0-beta.10] - 2026-10-31

- Ajout d'un sélecteur rapide de plafond de volume directement sur le widget Dashboard.

## [0.1.0-beta.9] - 2026-10-31

- Attribution automatique de la catégorie et du type d'équipement Jeedom.

## [0.1.0-beta.8] - 2026-10-31

- Affichage du numéro de version du plugin dans l'interface de gestion.

## [0.1.0-beta.7] - 2026-10-30

- Démon.

## [0.1.0-beta.6] - 2026-10-30

- Métadonnées & Jaquettes des applications vidéo tvOS.

## [0.1.0-beta.5] - 2026-10-27

- Ajout du plafonnement dynamique du volume maximum par mode.

## [0.1.0-beta.4] - 2026-10-27

- Ajout d'animations visuelles sur les boutons des widgets Dashboard et Mobile.

## [0.1.0-beta.3] - 2026-10-20

- Vignette dynamique par Application / Source dans la Carte État (Dashboard & Mobile).

## [0.1.0-beta.2] - 2026-10-19

- Démon.

## [0.1.0-beta.1] - 2026-10-19

- Démon mono-processus 100 % Python à très faible empreinte mémoire.
- Pilotage temps réel des **Apple TV** et **HomePod**.
- Appairage interactif AirPlay et Companion directement depuis l'interface web Jeedom.
- Outil d'import automatique en 1 clic des équipements et clés depuis l'ancien plugin aTVremote.
- Double mode de widget par équipement : Widget Télécommande / Lecteur dédié ou Widget standard Jeedom Core v4.
- Gestion asynchrone du cache des pochettes d'album avec nettoyage automatique.
- Transmission sécurisée des équipements et clés d'appairage au démon temporaire protégé.
- Documentation complète des mesures de sécurité et de confidentialité.
