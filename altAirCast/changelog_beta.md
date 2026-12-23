# Changelog Beta - Alt Diffusion, Sons & Multiroom (AirPlay) (`altAirCast`)

Ce document résume les fonctionnalités en cours d'ajout et les correctifs publiés sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altAirCast/changelog).

---

## [0.1.0-beta.29] - 2026-12-23

- Amélioration nette de la pertinence et de la rapidité de l'explorateur de bruitages (notamment sur les thèmes rapides en français) grâce au catalogue dédié CC0 Lots of Sounds en source principale, complété par Internet Archive et Wikimedia Commons.

## [0.1.0-beta.28] - 2026-12-23

- Correction de la pré-écoute et de l'import des bruitages en ligne : remplacement du catalogue SFXMint (désormais bloqué sans clé API) par Internet Archive et Wikimedia Commons (CC0 / Domaine Public, sans clé API), avec compatibilité audio renforcée sur Safari.

## [0.1.0-beta.27] - 2026-12-11

- Ajout d'une vérification du titre en mémoire avant la reprise automatique sur HomePod / Apple TV : recale la position si la file a été conservée, et évite de lancer un morceau aléatoire Apple Music si le HomePod a vidé sa file après le son.

## [0.1.0-beta.26] - 2026-12-10

- Ajout de la pause et reprise automatique de la lecture après un son ou une annonce vocale TTS (Webradios en cours et lecture autonome sur HomePod / Apple TV, activable par Zone).

## [0.1.0-beta.25] - 2026-12-05

- Correction d'un avertissement PHP lors de l'affichage des widgets sur certaines versions de Jeedom et amélioration de la détection de la couleur de catégorie de la barre de titre.

## [0.1.0-beta.24] - 2026-11-08

- Amélioration de la lisibilité et des contrastes du thème clair (Blanc / Light Glass) sur les widgets.

## [0.1.0-beta.23] - 2026-11-07

- Correction d'un problème d'accès à la page de configuration sous Jeedom 4.4+.

## [0.1.0-beta.22] - 2026-11-06

- Ajout de l'option de coloration de la barre de titre par catégorie et harmonisation de l'en-tête des widgets.

## [0.1.0-beta.21] - 2026-11-05

- Suppression du rectangle gris clair derrière le curseur de volume sur les widgets Dashboard & Mobile.
- Maintien continu des flux Webradio sans coupure au bout de quelques minutes.
- Accélération marquée de l'exécution des sons et bruitages sur Jeedom Luna.

## [0.1.0-beta.20] - 2026-11-05

- Fiabilisation et accélération du processus de mise à jour du plugin.

## [0.1.0-beta.19] - 2026-11-04

- Refonte du moteur de streaming Webradio temps réel sur HomePod / AirPlay.
- Mémorisation de la dernière station et fiabilisation du bouton Lecture Webradio sur les widgets Dashboard & Mobile.

## [0.1.0-beta.18] - 2026-11-04

- 6 nouvelles créations sonores originales synthétisées hors-ligne pour HomePod / AirPlay.

## [0.1.0-beta.17] - 2026-11-04

- Renforcement de la sécurité et mise en conformité pour le Jeedom Market.

## [0.1.0-beta.16] - 2026-11-04

- Correction de la pré-écoute audio directement dans le navigateur.
- Amélioration de l'affichage des icônes sous Jeedom v4.

## [0.1.0-beta.15] - 2026-11-04

- Documentation complète du parcours de première installation et de l'auto-régénération des 20 sons embarqués.

## [0.1.0-beta.14] - 2026-11-04

- Fiabilisation et accélération du processus de mise à jour du plugin.

## [0.1.0-beta.13] - 2026-11-04

- Refonte complète de l'explorateur de bruitages courts sans clé API et suppression de Freesound.

## [0.1.0-beta.12] - 2026-11-04

- Optimisation de la stabilité réseau du démon et nettoyage des journaux.

## [0.1.0-beta.11] - 2026-11-04

- Réparation de la diffusion des Webradios sur HomePod / HomePod mini et récepteurs AirPlay 1 & 2.

## [0.1.0-beta.10] - 2026-11-03

- Correction de la pré-écoute audio directement dans le navigateur.

## [0.1.0-beta.9] - 2026-11-03

- Fiabilisation et accélération du processus de mise à jour du plugin.
- Optimisation de la gestion du démon en tâche de fond.
- Affichage du numéro de version du plugin dans l'interface de gestion.

## [0.1.0-beta.8] - 2026-11-03

- Optimisation de la consommation mémoire (RAM) et processeur (CPU) sur box Jeedom.

## [0.1.0-beta.7] - 2026-11-03

- Sélection personnalisable des sons rapides affichés sur le Widget par Zone.
- Refonte complète des Widgets Dashboard & Mobile selon la Charte Graphique Dark Glass alt-erre.

## [0.1.0-beta.6] - 2026-11-02

- Correction d'une erreur lors de l'enregistrement des équipements et commandes.

## [0.1.0-beta.5] - 2026-11-02

- Ajout de la compatibilité avec l'interface grand écran Kiosk TV.

## [0.1.0-beta.4] - 2026-11-02

- Optimisation de la consommation mémoire (RAM) et processeur (CPU) sur box Jeedom.
- Mutualisation du flux HTTP Webradio multi-enceintes.
- Réutilisation des sessions ouvertes pendant le Fade-in et les changements de volume.

## [0.1.0-beta.3] - 2026-11-02

- Surcharges temporaires et programmation datée des réveils par scénario Jeedom.

## [0.1.0-beta.2] - 2026-11-02

- Moteur de Réveils programmables & Briefing Matinal par Zone.

## [0.1.0-beta.1] - 2026-11-02

- Première version Beta publique.
- Architecture par Zones / Groupes de diffusion.
- Découverte mDNS & Différenciation automatique AirPlay 1 vs AirPlay 2.
- Soundboard « Fun » & Synthétiseur de 20 sons embarqués hors-ligne.
- Explorateur intégré de Bibliothèques de Sons Libres en ligne.
- Moteur d'annonces vocales TTS avec Jingle d'introduction et amorçage anti-coupure.
- Lecteur de Webradios & Recherche mondiale Radio-Browser.
- Pont Multiroom AirPlay 2 & Apple Music.
- Ajout du plafonnement dynamique du volume maximum par mode.
- Démon Python.
