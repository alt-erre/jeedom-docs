# Politique de Numérotation de Version (`alt-erre`)

L'ensemble des 30 plugins Jeedom du catalogue **`alt-erre`** (`altAirCast`, `altAirMedia`, `altArlo`, `altBambuLab`, `altCambridgeAudio`, `altCellular`, `altDenon`, `altEducartable`, `altGovee`, `altHue`, `altIos`, `altJvcProjector`, `altNetGuard`, `altNuki`, `altPlaystation`, `altPronote`, `altRoborock`, `altSamsungTv`, `altSiemens`, `altSocial`, `altSonos`, `altSportEasy`, `altSwitch`, `altSystemGuard`, `altTesla`, `altTransit`, `altTvDashboard`, `altTwinkly`, `altTydom`, `altXbox`) suit une politique stricte de **Versionnement Sémantique ([SemVer 2.0.0](https://semver.org/lang/fr/))** adaptée aux deux canaux de distribution du **Jeedom Market** (**Beta** et **Stable**).

---

## 1. Format de version : `MAJEUR.MINEUR.CORRECTIF[-beta.N]`

Chaque version est identifiée par un numéro unique de la forme :

- **Canal Beta :** `X.Y.Z-beta.N` (ex. `0.1.0-beta.1` en pré-Market interne, `0.2.0-beta.1` à l'arrivée sur le Jeedom Market)
- **Canal Stable :** `X.Y.Z` (ex. `1.0.0`, `1.1.0`, `1.1.1`)

| Segment | Rôle | Quand l'incrémenter ? |
| :--- | :--- | :--- |
| **`MAJEUR` (`X`)** | Architecture / Rupture | `0` pendant la phase Beta initiale. Passe à `1` (`1.0.0`) lors de la première publication sur le canal **Stable** du Jeedom Market, puis s'incrémente en cas de refonte majeure ou de changement de prérequis (ex. nouvelle version minimale de Jeedom Core ou Debian). |
| **`MINEUR` (`Y`)** | Jalons & Fonctionnalités | `0.1.0-beta.N` pendant le développement et la validation matérielle interne (pré-Market). Passe au minimum à **`0.2.0-beta.1`** lors de la **première publication publique sur le canal Beta du Jeedom Market**, puis s'incrémente (`0.3.0-beta.1`, ou `1.1.0` en Stable) lors de l'ajout d'appareils supportés, nouvelles commandes Jeedom ou fonctionnalités majeures rétrocompatibles. Remet `CORRECTIF` à `0`. |
| **`CORRECTIF` (`Z`)** | Corrections & Sécurité | Correction de bug, optimisation de performance (RAM/CPU/eMMC), durcissement de sécurité ou mise à jour de documentation/traduction sur une version Stable sans ajout fonctionnel. |
| **`-beta.N`** | Pré-version (Canal Beta) | Indique une itération sur le canal **Beta**. L'indice `N` (`1`, `2`, `3`...) est incrémenté à chaque mise à jour publiée sur une même cible `X.Y.Z`. |

---

## 2. Cycle de vie d'un plugin `alt-erre`

1. **`0.1.0-beta.1` à `0.1.0-beta.N` (Développement & Validation Interne Pré-Market)** : conception de l'architecture, validation matérielle sur banc réel (Jeedom Luna 4G LoRaWAN), démon Python sobre, widgets Dark Glass / Light Glass et conformité CGU Jeedom Market.
2. **`0.2.0-beta.1` (Première Version Beta Publique sur le Jeedom Market)** : jalon obligatoire lors de l'arrivée d'un plugin sur le Jeedom Market. Le journal public `CHANGELOG_BETA.md` démarre proprement à `[0.2.0-beta.1] (Première version Beta publique)` avec une synthèse claire des fonctionnalités pour les utilisateurs, suivie des itérations `0.2.0-beta.2`, `0.2.0-beta.3`... (ou `0.3.0-beta.1` en cas d'évolution fonctionnelle majeure durant la Beta).
3. **`1.0.0` (Première Version Stable Officielle)** : publication sur le canal **Stable** (`master`) du Jeedom Market une fois la campagne Beta validée.

---

## 3. Traçabilité et séparation des Changelogs (Privé / Beta / Stable)

Dans chaque dépôt de plugin, la version courante et les notes de version sont structurées ainsi :
1. Le fichier **`VERSION`** à la racine du dépôt (contenant uniquement la chaîne de version, ex. `0.2.0-beta.1`).
2. Le champ **`"pluginVersion"`** dans **`plugin_info/info.json`**.
3. Les **3 niveaux de Changelog** :
   - **`CHANGELOG.md`** *(interne au dépôt privé `main`)* : journal technique complet réservé au suivi de développement (conserve tout l'historique `0.1.0-beta.*` et `0.2.0-beta.*`).
   - **`CHANGELOG_BETA.md`** *(publié dans `jeedom-docs/<plugin>/changelog_beta.md` et copié dans `CHANGELOG.md` sur la branche `beta`)* : résumé synthétique non technique des fonctionnalités et correctifs du canal **Beta** à compter de `0.2.0-beta.1` (`"changelog_beta"` dans `info.json`).
   - **`CHANGELOG_STABLE.md`** *(publié dans `jeedom-docs/<plugin>/changelog.md` et copié dans `CHANGELOG.md` sur la branche `master`)* : présentation générale des améliorations majeures et nouvelles fonctionnalités du canal **Stable** à compter de `1.0.0` (`"changelog"` dans `info.json`).
4. Le **tag Git** annoté correspondant (ex. `v0.2.0-beta.1`).
