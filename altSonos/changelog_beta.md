# Changelog Beta - Alt Multiroom Audio (Sonos) (`altSonos`)

Ce document résume les fonctionnalités en cours d'ajout et les correctifs publiés sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altSonos/changelog).

---

## [0.1.0-beta.15] - 2026-12-07

- Optimisation de la vérification périodique de l'état du démon (réduction importante de la charge CPU toutes les 5 minutes, notamment sur Jeedom Luna).

## [0.1.0-beta.14] - 2026-12-05

- Correction d'un avertissement PHP lors de l'affichage des widgets sur certaines versions de Jeedom et amélioration de la détection de la couleur de catégorie de la barre de titre.

## [0.1.0-beta.13] - 2026-11-12

- Correction du retour d'état visuel du volume (pourcentage et curseur) lors de l'utilisation des boutons `+` et `-` sur le widget.
- Ajout d'une barre de progression interactive du morceau en cours, de l'aperçu du titre suivant, du numéro de piste et de la sauvegarde de la file d'attente en playlist Sonos.
- Ajout des réglages avancés pour Sonos Amp, Port, Sub et barres de son Home-Cinéma : balance gauche/droite, mode Stéréo / Double Mono, fréquence de coupure (`50–110 Hz`) et phase (`0°/180°`) du caisson, réglages Surround arrière, effets verticaux Dolby Atmos et synchronisation labiale TV.
- Ajout du réglage de sensibilité d'entrée RCA (`1–10`) et de la configuration complète de l'Autoplay RCA (activation, pièces groupées, volume de démarrage).
- Ajout du verrouillage des boutons tactiles physiques (sécurité enfant), du pilotage des réveils Sonos, du décompte de la minuterie de veille et du suivi de batterie sur Sonos Move et Roam.

## [0.1.0-beta.12] - 2026-11-08

- Amélioration de la lisibilité et des contrastes du thème clair (Blanc / Light Glass) sur les widgets.

## [0.1.0-beta.11] - 2026-11-07

- Correction d'un problème d'accès à la page de configuration sous Jeedom 4.4+.

## [0.1.0-beta.10] - 2026-11-06

- Ajout de l'option de coloration de la barre de titre par catégorie et harmonisation de l'en-tête des widgets.

## [0.1.0-beta.9] - 2026-11-02

- Ajout de la compatibilité avec l'interface grand écran Kiosk TV.

## [0.1.0-beta.8] - 2026-11-01

- Correction de l'alignement de la barre de volume sur le widget Dashboard.
- Mise en valeur immersive des jaquettes d'albums et stations (Dashboard & Mobile).

## [0.1.0-beta.7] - 2026-10-31

- Ajout d'un sélecteur rapide de plafond de volume directement sur le widget Dashboard.

## [0.1.0-beta.6] - 2026-10-31

- Attribution automatique de la catégorie et du type d'équipement Jeedom.

## [0.1.0-beta.5] - 2026-10-31

- Affichage du numéro de version du plugin dans l'interface de gestion.

## [0.1.0-beta.4] - 2026-10-27

- Ajout du plafonnement dynamique du volume maximum par mode.

## [0.1.0-beta.3] - 2026-10-27

- Ajout d'animations visuelles sur les boutons des widgets Dashboard et Mobile.

## [0.1.0-beta.2] - 2026-10-22

- Retour d'état en temps réel du Volume et des contrôles sur les widgets Dashboard & Mobile.

## [0.1.0-beta.1] - 2026-10-21

- Première version Beta publique.
- Architecture Bi-Mode 100 % Locale.
- Découverte Automatique 1 Clic.
- Support approfondi des Amplis & Lecteurs Réseau ainsi que de toute la gamme S1 & S2.
- Gestion Multiroom complète & Délégation transparente au Coordinateur.
- Synchronisation dynamique des Favoris Sonos & Playlists Sonos.
- Synthèse Vocale TTS & Jingles MP3 avec reprise automatique.
- Égaliseur Hi-Fi & Modes Home-Cinéma.
- Widgets personnalisés Dashboard & Mobile « Dark Glass ».
