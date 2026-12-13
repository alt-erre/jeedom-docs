# Changelog Beta - Alt Habitat & Domotique (Delta Dore Tydom) (`altTydom`)

Ce document résume les fonctionnalités et améliorations publiées sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altTydom/changelog).

---

## [0.2.0-beta.9] - 2026-12-13

- **Lisibilité de la vue Liste des équipements** : correction d'une superposition d'étiquettes sur les équipements associés à un widget combiné en mode d'affichage Liste.
- **Identification du profil matériel des modules** : affichage automatique du profil technique et du protocole radio (`X3D` / `Zigbee`, variateur vs micromodule Marche/Arrêt, menuiserie DVI K-Line / Bel'M, thermostat Chaudière/PAC vs Fil Pilote, DFR Tyxal+, sonde extérieure...) dans la liste des équipements, complété par un champ mémo optionnel pour noter la référence exacte d'un module.

## [0.2.0-beta.8] - 2026-12-13

- **Documentation complète des commandes de scénarios par type d'équipement** : ajout dans la documentation en ligne d'un guide détaillé de toutes les commandes d'information (déclencheurs / conditions) et d'action utilisables dans les scénarios Jeedom pour chaque famille d'équipement Delta Dore (volets/BSO, ouvrants, éclairages, chauffage, alarme Tyxal+, compteurs d'énergie, scénarios Tydom et widgets combinés).
- **Fiche pratique « Utilisation » sur le Jeedom Market** : ajout du récapitulatif factuel des matériels testés, prérequis réseau et conseils de mise en route directement sur la page Market du plugin.
## [0.2.0-beta.7] - 2026-12-10

- **Correctif final fraîcheur température (plugin officiel Thermostat)** : propage désormais également la mise à jour vers les écouteurs Jeedom et la date de valeur lors du rafraîchissement léger toutes les 45 minutes, même lorsque la température n'a pas varié d'un dixième de degré.

## [0.2.0-beta.6] - 2026-12-10

- **Correctif fraîcheur température (plugin officiel Thermostat)** : garantit désormais la mise à jour effective de la date de collecte Jeedom lorsque la température d'une pièce reste parfaitement stable pendant plus de 2 heures, éliminant les fausses alertes « 120 minutes ».

## [0.2.0-beta.5] - 2026-12-07

- **Compatibilité améliorée avec le plugin officiel Thermostat** : maintien automatique de la date de relevé des sondes et thermostats dont la température reste stable plus de 2 heures (lecture légère du cache mémoire de la box Tydom toutes les 45 minutes, sans solliciter la radio ni les piles, tout en continuant à signaler toute perte réelle de sonde).

## [0.2.0-beta.4] - 2026-12-05

- Correction d'un avertissement PHP lors de l'affichage des widgets sur certaines versions de Jeedom et amélioration de la détection de la couleur de catégorie de la barre de titre.

## [0.2.0-beta.3] - 2026-12-01

- **Masquage au choix par composant associé dans les Widgets Combinés** : vous pouvez désormais cocher individuellement quels équipements associés doivent être masqués sur le Dashboard Jeedom et dans le Dashboard Tydom (par exemple masquer les contacts de vantaux K-Line tout en gardant visibles le Thermostat ou l'Éclairage associé). Les Thermostats et Éclairages précédemment masqués par l'ancienne option globale sont automatiquement réaffichés lors de la mise à jour.

## [0.2.0-beta.2] - 2026-12-01

- Correctif immédiat d'une erreur de chargement du plugin apparue sur la mise à jour `0.2.0-beta.1`.

## [0.2.0-beta.1] - 2026-12-01 (Première version Beta publique)

- **Démon 100 % local ultra-léger (`< 15 Mo` de RAM)** : connexion directe en temps réel (WebSocket TLS local, port 443) aux passerelles **Tydom 1.0, Tydom 2.0, Tydom Home, Tydom Pro et Tywell** sans dépendance Cloud au quotidien (mode distant Delta Dore également pris en charge) et assistant intégré de récupération automatique des identifiants.
- **Dashboard global de supervision dédié (`Accueil -> Alt Habitat & Domotique`)** : vue panoramique à 6 cartes KPI interactives (*Ouvrants & Accès*, *Volets & BSO*, *Climat & Chauffage*, *Alarme Tyxal+ & DAAF*, *Éclairages & Prises*, *Énergie & Solaire*), filtrage instantané par famille ou par pièce, 3 modes d'affichage (*Synthèse*, *Widgets*, *Tableau*) et thèmes **Mode Sombre / Mode Clair** haute lisibilité.
- **Widgets « Dark Glass » & « Light Glass » avec fusion Volet + Ouvrant K-Line** : regroupement sur une même tuile d'un volet roulant ou BSO avec ses capteurs d'ouverture de menuiserie K-Line (DVI) et **verrouillage anti-collision automatique** empêchant la descente du volet lorsqu'un vantail est ouvert ; affichage épuré dédié aux ouvrants et serrures Bel'M non motorisés ainsi qu'aux télécommandes.
- **Éclairages, variateurs TYXIA & compatibilité vocale HomeKit / Siri** : gestion native de la mémoire matérielle de dernier niveau des variateurs Delta Dore, allumage direct à faible intensité sans passage par 100 %, commandes groupées fiabilisées dans les pièces multi-interrupteurs et **plafond dynamique de luminosité par mode** (`Max 10 %` à `Max 100 %`).
- **Chauffage multi-zones, Chaudière / PAC, Fil Pilote & Sondes** : pilotage complet des thermostats Tybox / Tywell (consigne par pas de `0,5 °C`, modes *Confort*, *Éco*, *Hors-Gel*, *Auto*, *Stop*) et reconnaissance automatique des sondes de température intérieures et extérieures.
- **Alarme Tyxal+ (8 zones), DAAF & Suivi énergétique Tywatt / Linky** : mise en/hors service globale ou par zone sécurisée par code PIN, journal d'événements traduit en français, supervision des détecteurs de fumée DAAF et remontée des index énergétiques par poste (*Total*, *Chauffage*, *ECS*, *Prises*, *Solaire*).
- **Assistant de migration automatique en 1 clic** : reprise transparente d'une installation Tydom existante avec transfert automatique des équipements dans vos Scénarios, Virtuels, Vues, Designs et Résumés de pièces, fusion des historiques de courbes et conservation des expositions vocales sans aucun élément orphelin.
