# Changelog Beta - Alt AVR Control (Denon / Marantz) (`altDenon`)

Ce document résume les fonctionnalités et améliorations publiées sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altDenon/changelog).

---

## [0.2.0-beta.1] - 2026-12-13 (Première version Beta publique)

- **Architecture tri-protocole 100 % locale à retour d'état instantané** : pilotage direct sur le réseau local sans compte Cloud (testé sur **Denon AVC-X8500HA 13.2 canaux** ; compatible amplificateurs Home-Cinéma et Hi-Fi réseau **Denon** séries AVR/AVC/DRA/PMA et **Marantz** séries SR/NR/Cinema/AV/Model).
- **Gestion complète Multi-Zones (`Main Zone`, `Zone 2` et `Zone 3`)** : alimentation indépendante par zone, double échelle de volume (`0-98` et `dB`), sourdine, sélection dynamique des sources (dont `8K`), *Quick Select 1 à 4* et streaming HEOS.
- **Plafond dynamique de volume par mode** : limitation automatique et temps réel du volume maximal (ex. séance nocturne ou protection enfants), active même sur une hausse à la télécommande infrarouge.
- **Réglages Home-Cinéma & Calibration Audyssey MultEQ XT32** : modes sonores Surround / Dolby Atmos / DTS:X / Auro-3D, sélection des sorties HDMI Dual Monitor (*TV* / *Vidéoprojecteur*), *Dynamic EQ*, *Dynamic Volume*, *LFC*, *Dialog Enhancer* et niveaux voie centrale / caissons.
- **Découverte réseau automatique, Widgets 9 thèmes & Kiosk TV** : détection LAN en 1 clic, widgets « Dark Glass » / « Light Glass » haute lisibilité et compatibilité native *Alt Dashboard & Kiosk TV*.
