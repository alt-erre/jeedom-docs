# Changelog Beta - Alt AVR Control (Denon / Marantz) (`altDenon`)

Ce document résume les fonctionnalités en cours d'ajout et les correctifs publiés sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altDenon/changelog).

---

## [0.1.0-beta.16] - 2026-12-07

- Correction d'une erreur au redémarrage du démon lorsque le port local était encore en cours de libération, et amélioration de la propreté de l'arrêt du service.

## [0.1.0-beta.15] - 2026-12-07

- Optimisation de la vérification périodique de l'état du démon (réduction importante de la charge CPU toutes les 5 minutes, notamment sur Jeedom Luna).

## [0.1.0-beta.14] - 2026-12-05

- Correction d'un avertissement PHP lors de l'affichage des widgets sur certaines versions de Jeedom et amélioration de la détection de la couleur de catégorie de la barre de titre.

## [0.1.0-beta.13] - 2026-11-08

- Amélioration de la lisibilité et des contrastes du thème clair (Blanc / Light Glass) sur les widgets.

## [0.1.0-beta.12] - 2026-11-07

- Correction d'un problème d'accès à la page de configuration sous Jeedom 4.4+.

## [0.1.0-beta.11] - 2026-11-06

- Ajout de l'option de coloration de la barre de titre par catégorie et harmonisation de l'en-tête des widgets.

## [0.1.0-beta.10] - 2026-11-02

- Ajout de la compatibilité avec l'interface grand écran Kiosk TV.

## [0.1.0-beta.9] - 2026-11-01

- Correction de l'alignement de la barre de volume sur le widget Dashboard.
- Mise en valeur immersive des jaquettes HEOS & vignettes sources (Dashboard & Mobile).

## [0.1.0-beta.8] - 2026-10-31

- Ajout d'un sélecteur rapide de plafond de volume directement sur le widget Dashboard.

## [0.1.0-beta.6] - 2026-10-31

- Dissociation en 1 clic des zones d'un même amplificateur.

## [0.1.0-beta.7] - 2026-10-31

- Attribution automatique de la catégorie et du type d'équipement Jeedom.

## [0.1.0-beta.5] - 2026-10-31

- Affichage du numéro de version du plugin dans l'interface de gestion.

## [0.1.0-beta.4] - 2026-10-27

- Ajout du plafonnement dynamique du volume maximum par mode.

## [0.1.0-beta.3] - 2026-10-27

- Ajout d'animations visuelles sur les boutons des widgets Dashboard et Mobile.

## [0.1.0-beta.2] - 2026-10-21

- Découverte automatique sur le réseau local.
- Import en 1 clic depuis denonavr.

## [0.1.0-beta.1] - 2026-10-21

- Architecture Tri-Protocole 100 % locale.
- Contrôle complet du Denon AVC-X8500HA.
- Widget Cockpit Home-Cinéma « Dark Glass ».
