# Changelog Beta - Alt Audio (Cambridge) (`altCambridgeAudio`)

Ce document résume les fonctionnalités et améliorations publiées sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altCambridgeAudio/changelog).

---

## [0.2.0-beta.1] - 2026-12-13 (Première version Beta publique)

- **Pilotage 100 % local instantané (protocole StreamMagic WebSocket)** : connexion directe sur le réseau local sans compte Cloud (testé sur **Cambridge Audio Evo 150** ; compatible gammes Evo 75 / Evo One, lecteurs CXN V2, CXN100, EXN100, AXN10, MXN10 et Edge NQ).
- **Contrôle audio complet & Métadonnées Hi-Res** : mise sous tension / veille réseau, sélection dynamique des entrées, rappel direct des Presets favoris, transport multimédia, jaquette en mémoire vive (zéro usure flash eMMC) et affichage de la qualité du flux (*Lossless*, codec, fréquence d'échantillonnage, débit).
- **Plafond dynamique de volume par mode (`Max 10 %` à `Max 100 %`)** : bridage automatique du volume maximal (ex. mode *Nuit* vs mode *Jour*), y compris en cas de hausse manuelle via la molette physique ou l'application mobile.
- **Fonctions avancées amplificateurs & préamplis** : sélection des borniers d'enceintes (*Speaker A*, *B*, *A+B*), balance, égaliseur, mode préamplificateur, extinction automatique APD, luminosité d'écran en façade et *Control Bus*.
- **Découverte automatique en 1 clic, Widgets 9 thèmes & Kiosk TV** : détection automatique sur le réseau local, widgets « Dark Glass » / « Light Glass » haute lisibilité et compatibilité *Alt Dashboard & Kiosk TV*.
