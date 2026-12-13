# Alt Transports & Mobilités Urbaines (`altTransit`)

Plugin Jeedom permettant de suivre en temps réel les **transports en commun urbains et régionaux** (**Métro, Tramway, TEOR / BHNS, Bus, RER, Train, Navettes fluviales, Funiculaires**) ainsi que les **stations de vélos en libre-service (`VLS` / `GBFS`)** par ville et métropole.

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Couverture universelle de +350 réseaux urbains et vélos en libre-service** : exploitation directe de l'Open Data national (`transport.data.gouv.fr`, `PRIM` Île-de-France, `GBFS` et Suisse) sans inscription obligatoire ni clé API payante pour l'immense majorité des agglomérations.
- **Découverte automatique des arrêts et stations autour du domicile** : assistant intuitif géolocalisé pour repérer immédiatement les lignes, arrêts et vélos disponibles à proximité immédiate de votre domicile.
- **Hybridation intelligente temps réel et horaires théoriques** : bascule transparente sur l'index théorique local si le bus n'a pas encore émis sa position radio, garantissant un panneau d'information jamais vide le matin.
- **Annonces vocales TTS prêtes à l'emploi et 0 Mo de RAM au repos** : génération d'un récapitulatif textuel naturel (`tts_summary`) pour vos routines matinales et architecture sans démon résident préservant la mémoire vive et l'eMMC.

---

## Prérequis, Compatibilités & Environnement de Test

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis & Réseaux validés :**
  - Accès Internet HTTPS sortant vers les portails Open Data officiels (`transport.data.gouv.fr` sans clé API pour +350 villes en France, et `transport.opendata.ch` pour la Suisse).
  - **Réseau de référence testé en conditions réelles :** **Métropole Rouen Normandie** (*Réseau Astuce* : Métro, TEOR `T1–T4`, FAST, Bus multi-exploitants TCAR/TAE/TNI + vélos libre-service *Lovélo* `GBFS`).
  - *Cas particulier Île-de-France (`PRIM` - RATP / SNCF Transilien / RER) :* nécessite une clé API personnelle gratuite à créer sur [prim.iledefrance-mobilites.fr](https://prim.iledefrance-mobilites.fr).

---

## 1. Fonctionnalités Principales

- **Couverture Nationale Sans Clé API (+350 Villes & Métropoles via `transport.data.gouv.fr`)** :
  - Interrogation directe du Point d'Accès National Open Data (Loi LOM) couvrant toutes les métropoles et agglomérations françaises en `GTFS` et `GTFS-RT` temps réel.
  - **Support complet et optimisé de la Métropole Rouen Normandie** :
    - **Réseau Astuce** : Métro (*Technopôle* / *Georges Braque* - *Boulingrin*), lignes **TEOR `T1` à `T4`**, lignes **FAST `F1` à `F9`**, **Noctambus** et l'ensemble des lignes régulières et scolaires multi-exploitants (**Transdev Rouen / TCAR**, **TAE Elbeuf** et **TNI**), avec fusion automatique des 3 flux `TripUpdates` et des `ServiceAlerts` d'info trafic.
    - **Lovélo Rouen (`GBFS`)** : disponibilité en temps réel des vélos électriques (`VAE`), vélos mécaniques et bornes d'attache libres par station.
  - **Métropoles françaises préconfigurées en 1 clic** : Rouen (*Astuce* & *Lovélo*), Caen (*Twisto*), Le Havre (*LiA*), Paris / Île-de-France (*PRIM* - Métro RATP, RER, Bus, Tram, Transilien), Bordeaux (*TBM*), Nantes (*Naolib*), Rennes (*STAR*), Lille (*Ilévia*), Marseille (*RTM*), Toulouse (*Tisséo*), Montpellier (*TaM*), Nice (*Lignes d'Azur*), Grenoble (*MTag*), Strasbourg (*CTS*), ainsi que la recherche libre sur les +350 réseaux de France et de **Suisse** (`transport.opendata.ch` : CFF, TPG Genève, TL Lausanne).
- **Assistant Interactif Ville / Métropole -> Arrêt -> Ligne & Direction** :
  - Recherche instantanée d'un arrêt ou d'une station avec affichage des **pastilles de lignes aux couleurs officielles** (`#RRGGBB`).
  - Suivi au choix d'une **ligne et direction précise** (ex. *Théâtre des Arts - Métro direction Technopôle*) ou d'un **panneau multimodal complet** regroupant toutes les lignes desservant l'arrêt.
- **Continuité Temps Réel + Horaires Théoriques** :
  - Croisement automatique entre les prédictions temps réel (`GTFS-RT` / `SIRI-Lite`) et l'index horaire local de l'arrêt : même tôt le matin avant le départ radio d'un bus, les prochains passages restent affichés avec distinction visuelle *Temps réel* vs *Horaire théorique*.
- **Annonces Vocales Domotiques (`tts_summary`)** :
  - Génération automatique d'une phrase naturelle prête à diffuser sur vos enceintes (`altSonos`, `altAirCast`, `altAirMedia`) ou par SMS/appel (`altCellular`), incluant les éventuelles perturbations en cours.
- **Widgets « Dark Glass » (`alt-erre` v1.4) & Kiosk TV (`altTvDashboard`)** :
  - Panneau voyageurs temps réel pour Dashboard et Mobile (9 thèmes de couleur, coloration optionnelle de la barre de titre selon la catégorie Jeedom `widgetCategoryHeader`).
  - Intégration native **10-Foot UI** (`getKioskWidgetData()`) dans **Alt Dashboard & Kiosk TV (`altTvDashboard`)** idéale sur un écran d'entrée ou un téléviseur *The Frame*.

---

## 2. Sobriété Matérielle (Jeedom Luna) & Cadence Intelligente

Le plugin est spécialement conçu pour préserver le processeur, les **2 Go de RAM** et la mémoire flash **eMMC** des box domotiques embarquées (**Jeedom Luna**, Atlas, Smart, Raspberry Pi) :

1. **Zéro démon résident (`0 Mo` de RAM au repos)** : fonctionnement par tâches planifiées légères (`cron`) sans processus permanent en arrière-plan.
2. **Double cadence Heures de Pointe / Hors Pointe & Pause Nocturne** :
   - **Heures de pointe** (ex. `06:45-09:15` et `16:30-19:30`) : actualisation toutes les **1 minute** pour un décompte précis avant de quitter le domicile.
   - **Journée / Heures creuses** : actualisation toutes les **15 minutes** (paramétrable).
   - **Pause nocturne** (ex. `01:15-05:15`, ajustable pour couvrir les lignes de nuit comme *Noctambus*) : suspension automatique des requêtes.
3. **Mutualisation Réseau & Indexation Locale Ciblée** :
   - Si plusieurs équipements suivent un même réseau (ex. 4 arrêts sur la Métropole Rouen Normandie), les flux temps réel `GTFS-RT` ne sont téléchargés **qu'une seule fois par cycle** et partagés en mémoire.
   - Lors de la configuration d'un arrêt, seuls les horaires de cet arrêt sont extraits dans un micro-fichier atomique (`data/stops/eq_<id>.json` < 100 Ko), puis l'archive `GTFS` complète est purgée de `/tmp/jeedom/altTransit` (plafond strict `< 2 Mo` en RAM `tmpfs`). Aucune écriture sur l'eMMC n'a lieu lors des rafraîchissements courants si l'état n'a pas changé.

---

## 3. Installation & Configuration Rapide (Exemple : Rouen - Réseau Astuce)

1. Installez et activez le plugin **Alt Transports & Mobilités Urbaines**, puis lancez l'installation des dépendances si nécessaire (le plugin dispose également d'un moteur de repli natif opérationnel immédiatement sous Python 3).
2. Ouvrez **Plugins -> Organisation -> Alt Transports & Mobilités Urbaines**, puis cliquez sur **Assistant Ville / Arrêt**.
3. **Étape 1 (Réseau)** : cliquez sur la puce rapide **Rouen - Réseau Astuce** (ou **Rouen - Lovélo (VLS)** pour une station de vélos, ou tapez le nom de toute autre ville française).
4. **Étape 2 (Arrêt)** : tapez le nom de votre station ou arrêt (ex. `Théâtre des Arts`, `Gare-Rue Verte`, `Palais de Justice`, `Hôtel de Ville de Sotteville`, `Technopôle`, `Champ de Courses`, `Elbeuf`...) et cliquez sur l'arrêt souhaité.
5. **Étape 3 (Ligne & Direction)** : choisissez soit **Panneau multimodal (toutes les lignes)**, soit une ligne et un sens précis (ex. `[M] Métro -> Direction Technopôle` ou `[T1] TEOR / BHNS -> Direction Mont-aux-Malades`), puis cliquez sur **Configurer, Indexer localement & Synchroniser**.

> **Cas particulier Île-de-France (`PRIM`) :** Créez gratuitement un compte sur [prim.iledefrance-mobilites.fr](https://prim.iledefrance-mobilites.fr) pour obtenir votre clé API personnelle gratuite et collez-la dans le champ sécurisé de l'Assistant.

---

## 4. Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans vos scénarios Jeedom, appelez chaque commande par son **nom français exact** via `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** : utilisables en **déclencheurs** (ex. `#[Entrée][Métro Théâtre des Arts][Perturbation en cours]# == 1` ou `#[Entrée][Station Lovélo Palais][Vélos électriques (VAE)]# == 0`) et dans vos conditions **`SI`** (ex. `#[Entrée][Tram T1][Prochain passage (délai)]# >= 0 ET #[Entrée][Tram T1][Prochain passage (délai)]# <= 4`).
- **Commande `action`** : `#[Objet][Équipement][Rafraîchir]#` dans un bloc **`ACTION`** pour actualiser immédiatement les passages ou les bornes disponibles juste avant une annonce vocale.

Le plugin distingue **2 types d'équipements** configurés via l'Assistant Ville / Arrêt (`equipmentMode`) :
1. **Arrêt / Ligne de Transports en Commun (`equipmentMode = stop`)** : suivi d'une ligne/direction précise ou d'un panneau multimodal complet (Métro, Tramway, TEOR / BHNS, Bus, RER, Train, Navette).
2. **Station Vélos Libre-Service (`equipmentMode = bikeshare`)** : suivi temps réel d'une station VLS / `GBFS` (*Vélib'*, *Lovélo Rouen*, *Vélo'v*, *VCub*, *STAR Vélo*, *Bicloo*...).

### Socle Commun aux 2 Types d'Équipements (Statut, Identité & Annonce Vocale TTS)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Rafraîchir** | `refresh` | `action / other` | Force l'actualisation immédiate des prochains passages, de l'info trafic ou de la disponibilité des vélos de l'équipement. |
| **En ligne** | `online` | `info / binary` | `1` si la source Open Data (`GTFS-RT`, `SIRI-Lite`, `GBFS`) répond correctement, `0` en cas d'indisponibilité réseau. |
| **Dernière actualisation** | `last_sync` | `info / string` | Heure de la dernière synchronisation appliquée (`HH:MM:SS`). |
| **Réseau / Métropole** | `network_name` | `info / string` | Nom de l'opérateur ou de la métropole (ex. `Réseau Astuce - Rouen`, `Île-de-France Mobilités`, `Lovélo Rouen`). |
| **Nom de l'arrêt / station** | `stop_name` | `info / string` | Nom officiel de l'arrêt de transport ou de la station VLS. |
| **Mode de transport** | `transport_mode` | `info / string` | Mode suivi (`Métro`, `Tramway`, `TEOR / BHNS`, `Bus`, `Train / RER`, `Vélos Libre-Service`...). |
| **Indice de ligne** | `line_badge` | `info / string` | Indice court de la ligne suivie (`M`, `T1`, `F2`, `14`, `RER A`, ou `VLS` sur une station vélo). |
| **Couleur officielle ligne** | `line_color` | `info / string` | Code couleur hexadécimal officiel `#RRGGBB` de la ligne (masqué par défaut ; idéal pour piloter la couleur d'un ruban LED ou d'une ampoule connectée). |
| **Résumé vocal (TTS)** | `tts_summary` | `info / string` | Phrase naturelle complète prête à diffuser en synthèse vocale TTS (prochains départs + alertes trafic sur un arrêt TC, ou vélos électriques/mécaniques + bornes libres sur une station VLS). |

### Type 1 - Arrêt / Ligne de Transports en Commun (Métro, Tramway, Bus, BHNS, RER, Train)

Ces commandes alimentent les horaires temps réel / théoriques des 3 prochains passages ainsi que la surveillance des perturbations réseau sur tout équipement en mode `stop` :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Prochain passage (délai)** | `next_1_min` | `info / numeric` | Temps d'attente avant le 1er départ en `min` (`0` = à l'approche / à quai, `-1` = fin de service ou aucun passage prévu). Attention : tester `>= 0` dans vos conditions `SI` avant `<= N`. |
| **Prochain passage (heure)** | `next_1_time` | `info / string` | Heure estimée du 1er passage au format `HH:MM`. |
| **Prochain passage (direction)** | `next_1_destination` | `info / string` | Terminus / direction du 1er véhicule attendu. |
| **Prochain passage (ligne)** | `next_1_line` | `info / string` | Indice de ligne du 1er véhicule (particulièrement utile sur un arrêt configuré en panneau multimodal). |
| **Temps réel actif** | `next_1_realtime` | `info / binary` | `1` si l'horaire provient d'une prédiction GPS / SAE temps réel (`GTFS-RT` / `SIRI`), `0` s'il s'agit du repli sur l'horaire théorique local. |
| **Retard estimé** | `next_1_delay_min` | `info / numeric` | Écart en `min` par rapport à l'horaire théorique (`0` = à l'heure, `> 0` = minutes de retard). |
| **Prochain passage (texte)** | `next_1_human` | `info / string` | Libellé court prêt à afficher (`À l'approche`, `4 min`, `Fin de service`). |
| **Passage 2 (délai)** | `next_2_min` | `info / numeric` | Temps d'attente avant le 2e départ en `min` (`-1` si aucun 2e passage). |
| **Passage 2 (heure)** | `next_2_time` | `info / string` | Heure estimée du 2e passage (`HH:MM`). |
| **Passage 2 (direction)** | `next_2_destination` | `info / string` | Terminus / direction du 2e passage. |
| **Passage 2 (ligne)** | `next_2_line` | `info / string` | Indice de ligne du 2e passage (masqué par défaut). |
| **Passage 3 (délai)** | `next_3_min` | `info / numeric` | Temps d'attente avant le 3e départ en `min` (`-1` si aucun 3e passage). |
| **Passage 3 (heure)** | `next_3_time` | `info / string` | Heure estimée du 3e passage (`HH:MM`). |
| **État du trafic** | `traffic_status` | `info / string` | Synthèse de circulation sur la ligne ou l'arrêt (`Normal`, `Info trafic`, `Perturbé`). |
| **Perturbation en cours** | `disruption_active` | `info / binary` | `1` lorsqu'une perturbation ou alerte `ServiceAlerts` impacte la ligne ou l'arrêt, `0` sinon (déclencheur d'alerte trafic). |
| **Nombre d'alertes trafic** | `alerts_count` | `info / numeric` | Nombre d'alertes info-trafic actives sur le périmètre suivi. |
| **Dernière alerte trafic** | `last_alert_title` | `info / string` | Intitulé officiel de la principale perturbation en cours (`Aucune perturbation signalée` sinon). |
| **Passages détaillés (JSON)** | `departures_json` | `info / string` | Tableau JSON complet des prochains passages pour scripts ou widgets avancés. |
| **Alertes détaillées (JSON)** | `alerts_json` | `info / string` | Tableau JSON complet des messages d'info trafic et perturbations. |

### Type 2 - Station Vélos Libre-Service (VLS / GBFS : Vélib', Lovélo, Vélo'v...)

Sur un équipement configuré en mode `bikeshare`, ces commandes sont automatiquement rendues visibles et alimentées en temps réel par le flux `GBFS` de la métropole :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Vélos disponibles** | `bikes_available` | `info / numeric` | Nombre total de vélos (électriques + mécaniques) immédiatement louables dans la station (alerte départ si `<= 1`). |
| **Vélos électriques (VAE)** | `ebikes_available` | `info / numeric` | Nombre de vélos à assistance électrique (`VAE`) disponibles dans la station. |
| **Vélos mécaniques** | `mechanical_bikes` | `info / numeric` | Nombre de vélos mécaniques classiques disponibles dans la station. |
| **Bornes libres** | `docks_available` | `info / numeric` | Nombre d'emplacements / diapasons libres pour reposer un vélo à l'arrivée (alerte station saturée si `== 0`). |
| **Capacité station** | `station_capacity` | `info / numeric` | Nombre total de bornes de la station VLS (masqué par défaut). |
| **Station ouverte** | `station_open` | `info / binary` | `1` si la station est ouverte à la location/restitution, `0` si elle est fermée ou hors service. |
| **État du trafic** | `traffic_status` | `info / string` | État synthétique de la station VLS (ex. `Station ouverte`, `Aucun vélo disponible`, `Station pleine`, `Station fermée`). |
| **Perturbation en cours** | `disruption_active` | `info / binary` | Passe à `1` si la station est fermée (`station_open == 0`) ou indisponible, `0` en fonctionnement normal. |

### Exemple de Scénario Domotique (Briefing Matinal TTS)

- **Déclencheur programmé** : `07:25` du lundi au vendredi (`1..5`).
- **Action** : exécuter `#[Entrée][Théâtre des Arts (M -> Technopôle)][Rafraîchir]#`, diffuser `#[Entrée][Théâtre des Arts (M -> Technopôle)][Résumé vocal (TTS)]#` sur votre enceinte `altSonos` ou `altAirCast`, et allumer un bandeau LED `altHue` en orange si `#[Entrée][Théâtre des Arts (M -> Technopôle)][Perturbation en cours]# == 1`.

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Panneau d'Affichage des Départs dans le Hall d'Entrée
- **Déclencheur** : Présence dans le hall d'entrée avant les départs matinaux.
- **Action & Synergie** : Affichage en direct du compte à rebours des prochains bus, métros ou trams sur l'écran d'entrée avec alertes retards.
- **Plugins complémentaires associés** :
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : écran d'information temps réel.

### 2. Briefing Vocal Matinal & Bascule Automobile en Cas de Grève
- **Déclencheur** : Briefing du réveil ou notification de perturbation majeure de ligne.
- **Action & Synergie** : Annonce vocale du temps restant avant le prochain tram, et préchauffage de la Tesla si la ligne est interrompue.
- **Plugins complémentaires associés** :
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) & [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) : diffusion vocale des horaires.
  - [Alt Électromobilité & Charge (Tesla)](https://alt-erre.github.io/jeedom-docs/altTesla/) : activation de la solution de mobilité de repli.

### 3. Sablier Lumineux « Prêt à Partir »
- **Déclencheur** : Arrivée imminente du transport (moins de 2 minutes).
- **Action & Synergie** : L'ampoule de l'entrée passe du vert à l'orange quand le tram arrive dans 2 minutes pour ne jamais le rater.
- **Plugins complémentaires associés** :
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : sablier lumineux de transport.

---

## 5. Confidentialité, Protection des Données & Mesures de Sécurité

- **Traitement 100 % direct entre votre box Jeedom et les portails Open Data officiels** : aucune donnée de trajet, d'arrêt favori ou d'adresse n'est transmise à un serveur tiers de l'auteur. Votre box Jeedom interroge directement `transport.data.gouv.fr`, les flux `GTFS` / `GTFS-RT` / `GBFS` des collectivités locales, `prim.iledefrance-mobilites.fr` ou `transport.opendata.ch` en HTTPS.
- **Protection stricte des clés API optionnelles** : lorsqu'un portail régional requiert une clé API personnelle gratuite (ex. portail `PRIM` Île-de-France Mobilités), celle-ci est enregistrée exclusivement dans un fichier local isolé (`plugins/altTransit/data/profiles/eq_<id>.json`) protégé par des permissions POSIX `0600` et un fichier Apache `.htaccess` (`Require all denied`).
- **Zéro secret en ligne de commande ni dans les journaux** : les échanges entre PHP et le moteur Python transitent uniquement par un fichier éphémère en RAM (`tmpfs`, permissions `0600`) immédiatement détruit après exécution. Aucune clé n'apparaît jamais dans `ps aux` ni dans les logs Jeedom.
- **Respect des licences Open Data** : les horaires, prédictions temps réel et alertes demeurent la propriété des Autorités Organisatrices de la Mobilité (AOM) et opérateurs publics respectifs, attribués automatiquement dans l'interface du widget conformément à la Licence Ouverte Etalab 2.0, l'ODbL et la Licence Mobilité.

---

## 6. Support & Licence

- **Documentation en ligne** : [https://alt-erre.github.io/jeedom-docs/altTransit/](https://alt-erre.github.io/jeedom-docs/altTransit/)
- **Changelog** : [https://alt-erre.github.io/jeedom-docs/altTransit/changelog](https://alt-erre.github.io/jeedom-docs/altTransit/changelog)
- **Tickets & Support** : [https://github.com/alt-erre/jeedom-docs/issues](https://github.com/alt-erre/jeedom-docs/issues)
- **Auteur** : Aurélien Léovant (`alt-erre`) - Licence `Propriétaire - Tous droits réservés` (réinstallations illimitées sur les équipements de l'acheteur conformément aux CGU du Jeedom Market).
