# Changelog Beta - Alt Multiroom Audio (Sonos) (`altSonos`)

Ce document résume les fonctionnalités et améliorations publiées sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altSonos/changelog).

---

## [0.2.0-beta.1] - 2026-12-13 (Première version Beta publique)

- **Architecture 100 % locale sans aucun compte Cloud Sonos (UPnP / SOAP & Événements GENA)** : retour d'état push instantané `< 50 ms` même sans Internet (testé sur **Sonos Amp `S16`** ; compatible avec toutes les enceintes, barres de son, amplis et caissons Sonos générations **S1 et S2** ainsi que **IKEA SYMFONISK**).
- **Groupement Multiroom instantané & Favoris Sonos** : association/dissociation d'enceintes à la volée, mode *Party* général, volume individuel et volume de groupe, lancement direct des favoris, radios, playlists et entrées *Line-In* RCA partagées.
- **Annonces vocales TTS & Carillons avec *Snapshot & Restore*** : diffusion d'annonces vocales sur une enceinte ou tout un groupe puis reprise automatique de la musique, de la radio ou du son TV exactement à l'état et au volume précédents.
- **Plafond dynamique de volume par mode & Fonctions Home-Cinéma** : bridage temps réel du volume maximal (`Max 10 %` à `Max 100 %`), bascule entrée TV HDMI ARC, *Mode Nuit*, *Amélioration vocale*, *Trueplay*, niveaux Surround / Dolby Atmos et gain Subwoofer.
- **Découverte automatique en 1 clic, Widgets 9 thèmes & Kiosk TV** : détection LAN immédiate, jaquettes en mémoire vive (zéro usure eMMC), widgets « Dark Glass » / « Light Glass » et compatibilité *Alt Dashboard & Kiosk TV*.
