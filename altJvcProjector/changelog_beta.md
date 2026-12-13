# Changelog Beta - Alt Ciné Projector (JVC D-ILA) (`altJvcProjector`)

Ce document résume les fonctionnalités et améliorations publiées sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altJvcProjector/changelog).

---

## [0.2.0-beta.1] - 2026-12-13 (Première version Beta publique)

- **Pilotage 100 % local haute précision des vidéoprojecteurs JVC D-ILA (protocole PJTalk)** : communication Ethernet directe avec authentification sécurisée (testé sur série **JVC DLA-NZ Laser BLU-Escent** ; compatible séries DLA-NZ, DLA-NP5, DLA-N/NX, DLA-Z1 et DLA-X).
- **Protection thermique & Sécurité matérielle intégrées** : suivi rigoureux des phases *Préchauffage*, *En marche*, *Refroidissement* et *Veille* avec verrouillage logiciel empêchant toute coupure électrique tant que le refroidissement optique n'est pas achevé.
- **Mémoires d'objectif motorisé (*Lens Memory 1 à 10*) & Bascule Cinéma 2.35:1 / 16:9** : rappel direct des formats d'installation (zoom, focus, shift, masquage d'écran, modes anamorphiques) et contrôle de l'ouverture d'iris.
- **Calibration Image, Laser BLU-Escent & Télémétrie HDMI 2.1 (48 Gbps / 8K)** : sélection des modes d'image, profils DCI-P3, *Frame Adapt HDR*, *Theater Optimizer*, *8K e-shiftX*, *Clear Motion Drive*, *Low Latency*, réglage fin du laser sur 101 paliers et lecture du signal HDMI entrant.
- **Widgets Home-Cinéma (9 thèmes) & Compatibilité Kiosk TV** : tuiles « Dark Glass » / « Light Glass » haute lisibilité et pilotage sur grand écran via *Alt Dashboard & Kiosk TV*.
