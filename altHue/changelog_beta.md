# Changelog Beta - Alt Éclairage & Ambiance (Philips Hue) (`altHue`)

Ce document résume les fonctionnalités en cours d'ajout et les correctifs publiés sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altHue/changelog).

---

## [0.1.0-beta.19] - 2026-12-06

- Correction d'un bug lors du changement d'effet dynamique sur le widget qui forçait l'effet « Bougie » après plusieurs sélections successives.

## [0.1.0-beta.18] - 2026-12-05

- Correction d'un avertissement PHP lors de l'affichage des widgets sur certaines versions de Jeedom et amélioration de la détection de la couleur de catégorie de la barre de titre.

## [0.1.0-beta.17] - 2026-12-05

- Correction du design des widgets sous thème clair Jeedom (listes déroulantes sombres lisibles, curseur de luminosité affiné, boutons et pastilles de couleur arrondis).

## [0.1.0-beta.16] - 2026-11-23

- Ajout du sélecteur rapide de plafond de luminosité (`Max 10%` à `Max 70%` / `Max 100%`) directement en bout de barre de luminosité sur le widget Dashboard des lampes, Hue Play, pièces et zones.

## [0.1.0-beta.15] - 2026-11-12

- Correction de l'affichage du Dashboard Accueil sur petits écrans et tablettes (suppression de la superposition de la colonne Familles / Pièces avec les tuiles d'appareils lors du défilement).

## [0.1.0-beta.14] - 2026-11-11

- Ajout des fonctions avancées Philips Hue & HDMI Sync Box : comportement au retour du secteur, signalisation lumineuse bicolore, repérage physique (clignotement), simulateur d'aube/crépuscule, vitesse des effets et des scènes dynamiques, durée de fondu personnalisable, capture de scène, sensibilité et autoprotection des capteurs, santé Zigbee, automatisations internes du pont et réglages avancés Sync Box (zone cible, LED de façade, CEC, format vidéo).

## [0.1.0-beta.13] - 2026-11-11

- Option Anti-Doublon : Masquage automatique de l'équipement interrupteur amont en référence.

## [0.1.0-beta.12] - 2026-11-11

- Mise à l'échelle typographique et ergonomique du Dashboard Accueil.

## [0.1.0-beta.11] - 2026-11-11

- Dashboard Global de Supervision & Pilotage dans le Menu Accueil.

## [0.1.0-beta.10] - 2026-11-11

- Association d'un Interrupteur / Prise Commandée Amont Externe sur les Lampes, Hue Play, Pièces & Zones.
- Harmonisation complète de la documentation du code source.

## [0.1.0-beta.9] - 2026-11-08

- Amélioration de la lisibilité et des contrastes du thème clair (Blanc / Light Glass) sur les widgets.

## [0.1.0-beta.8] - 2026-11-07

- Correction d'un problème d'accès à la page de configuration sous Jeedom 4.4+.

## [0.1.0-beta.7] - 2026-11-06

- Ajout de l'option de coloration de la barre de titre par catégorie et harmonisation de l'en-tête des widgets.

## [0.1.0-beta.6] - 2026-11-01

- Correction d'une erreur lors de l'enregistrement des équipements et commandes.

## [0.1.0-beta.5] - 2026-11-01

- Correction de l'erreur HTTP 500 lors de la synchronisation automatique post-appairage du Pont Hue.

## [0.1.0-beta.4] - 2026-10-31

- Attribution automatique de la catégorie et du type d'équipement Jeedom.

## [0.1.0-beta.3] - 2026-10-31

- Affichage du numéro de version du plugin dans l'interface de gestion.

## [0.1.0-beta.2] - 2026-10-30

- Port socket interne dédié 55103.

## [0.1.0-beta.1] - 2026-10-27

- Architecture 100 % Locale CLIP API v2 & Flux Temps Réel SSE.
- Prise en charge native complète de la gamme Hue Play & Gradient.
- Pilotage complet des Ampoules, Luminaires, Pièces & Zones.
- Espaces de Divertissement Hue Play & Boîtier Hue Play HDMI Sync Box.
- Capteurs & Interrupteurs / Variateurs.
- Widgets Personnalisés « Dark Glass » (Dashboard & Mobile).
- Renforcement de la sécurité et mise en conformité pour le Jeedom Market.
