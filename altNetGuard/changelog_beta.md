# Changelog Beta - Alt Radar & Sécurité Réseau (`altNetGuard`)

Ce document résume les fonctionnalités en cours d'ajout et les correctifs publiés sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altNetGuard/changelog).

---

## [0.1.0-beta.14] - 2026-12-24

- Compatibilité directe des notifications d'alerte avec le plugin SMS de Jeedom (adaptation automatique du texte au format GSM sans émoji, gestion des commandes sans titre, support de plusieurs commandes de notification simultanées et diagnostic détaillé du bouton « Tester l'alerte »).

## [0.1.0-beta.13] - 2026-12-05

- Correction d'un avertissement PHP lors de l'affichage des widgets sur certaines versions de Jeedom et amélioration de la détection de la couleur de catégorie de la barre de titre.

## [0.1.0-beta.12] - 2026-12-02

- Correction des couleurs et des contrastes du Panel de supervision (suppression des lignes claires illisibles sous le thème clair de Jeedom, harmonisation des badges IP/MAC, des boutons et de la barre de recherche) et ajout d'un sélecteur Mode Sombre / Mode Clair.

## [0.1.0-beta.11] - 2026-11-14

- Ajout d'un Panel Desktop dédié de supervision réseau (`Accueil → Alt Radar & Sécurité Réseau`) avec cartographie visuelle des 254 adresses IPv4 du sous-réseau (`.1` à `.254`), filtres par catégorie/état, liens directs vers les interfaces Web détectées et outils d'investigation en 1 clic.

## [0.1.0-beta.10] - 2026-11-08

- Amélioration de la lisibilité et des contrastes du thème clair (Blanc / Light Glass) sur les widgets.

## [0.1.0-beta.9] - 2026-11-07

- Bouton « Scan Approfondi » ciblé sur les éléments filtrés de l'onglet actif.
- Coexistence pacifique avec les accessoires HomeKit IP & Sobriété des scans périodiques.

## [0.1.0-beta.8] - 2026-11-07

- Correction d'un problème d'accès à la page de configuration sous Jeedom 4.4+.

## [0.1.0-beta.7] - 2026-11-07

- Sobriété Apache / , CPU & sur Jeedom Luna.

## [0.1.0-beta.6] - 2026-11-06

- Ajout de l'option de coloration de la barre de titre par catégorie et harmonisation de l'en-tête des widgets.

## [0.1.0-beta.5] - 2026-11-06

- Sobriété du scan réseau vis-à-vis des objets connectés IoT et de la Jeedom Luna.
- Enrichissement de la base OUI & du Fingerprinting IoT hors-ligne.

## [0.1.0-beta.4] - 2026-11-01

- **Création d'un équipement « Appareil Réseau Connu » **.

## [0.1.0-beta.3] - 2026-10-31

- Attribution automatique de la catégorie et du type d'équipement Jeedom.

## [0.1.0-beta.2] - 2026-10-31

- Affichage du numéro de version du plugin dans l'interface de gestion.

## [0.1.0-beta.1] - 2026-10-30

- Version initiale Beta du plugin Alt Radar & Sécurité Réseau.
