# Changelog Beta - Alt Éclairages & Effets LED (Twinkly) (`altTwinkly`)

Ce document résume les fonctionnalités et améliorations publiées sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altTwinkly/changelog).

---

## [0.2.0-beta.1] - 2026-12-13 (Première version Beta publique)

- **Pilotage 100 % local bi-mode des éclairages connectés Twinkly (API REST `xled` & Streaming UDP Temps Réel)** : fonctionnement autonome sans compte Cloud (testé sur **Twinkly Flex `TWFL300STW`** et groupe synchronisé **Twinkly Strings 600 LED `TWS600STP` + Twinkly Tree Topper** ; compatible gammes Twinkly Gen I, Gen II, Plus & Pro : Strings RGB/RGBW/AWW, Squares, Matrix, Curtain, Icicle, Line, Dots, Cluster, Festoon et Twinkly Music).
- **Catalogue d'effets embarqués, Playlists & 27 Ambiances Temps Réel 2D/3D** : sélection directe des animations enregistrées dans le contrôleur, création/pilotage de playlists, téléversement d'animations en mémoire flash ou diffusion fluide d'effets 2D/3D exploitant la cartographie spatiale des LEDs.
- **Colorimétrie multi-profils (`RGB`, `RGBW`, `AWW`) & Plafond dynamique de luminosité** : réglage précis de la couleur, du canal blanc ambré/pur, de la température Kelvin et bridage automatique de la luminosité maximale par mode (`Max 10 %` à `Max 100 %`).
- **Gestion native des Groupes Synchronisés Maître / Esclave & Twinkly Music** : détection automatique de la topologie des groupes Twinkly (routage transparent des commandes vers le maître du groupe) et pilotage des modes réactifs à la musique.
- **Découverte réseau en 1 clic, Catégorie Market « Objets connectés », Widgets 9 thèmes & Kiosk TV** : détection LAN immédiate, widgets « Dark Glass » / « Light Glass » et compatibilité *Alt Dashboard & Kiosk TV*.
