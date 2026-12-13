# Plugin Jeedom - Alt Ciné Projector (JVC D-ILA) (`altJvcProjector`)

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés  
**Catégorie :** Multimédia / Home-Cinéma  

---

## Présentation

Le plugin **Alt JVC Projector (`altJvcProjector`)** permet de piloter et superviser **100 % en local** (sans aucun cloud) les vidéoprojecteurs Home-Cinéma **JVC D-ILA**, avec une prise en charge complète du vaisseau amiral **JVC DLA-NZ9 (RS4100)** ainsi que de l'ensemble des gammes Laser BLU-Escent et Lampe NSH :

- **Série NZ Laser BLU-Escent 8K e-shiftX / e-shift :** **JVC DLA-NZ9** (`RS4100`), **DLA-NZ8** (`RS3100`), **DLA-NZ7** (`RS2100`)
- **Série NZ Gen3 Laser BLU-Escent (2024+) :** **DLA-NZ900** (`RS4200`), **DLA-NZ800** (`RS3200`), **DLA-NZ700** (`RS2200`), **DLA-NZ500** (`RS1200`)
- **Série NP / N / NX 4K Natif :** **DLA-NP5** (`RS1100`), **DLA-NX9** (`RS3000`), **DLA-N7** (`RS2000`), **DLA-N5** (`RS1000`)
- **Série Z1 & Série X :** **DLA-Z1** (`RS4500`), **DLA-X5000 / X7000 / X9000 / X5900 / X7900 / X9900**

---

## Aperçu du Widget Dashboard & Page Jeedom Market

![Présentation du plugin Alt Ciné Projector (JVC D-ILA) - Widget Dark Glass, Contrôle PJTalk & Garde-fous Matériels](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altJvcProjector/assets/altJvcProjector_market_01_widget_overview.png)

*Widget Dashboard Dark Glass (état Veille avec verrouillage automatique des commandes indisponibles) :*

![Widget Dashboard Alt Ciné Projector (JVC DLA-NZ9)](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altJvcProjector/assets/altJvcProjector_widget_01_dashboard.png)

---
### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Authentification native chiffrée SHA-256 PJTalk (100 % local)** : prise en charge native du handshake chiffré SHA-256 (`password` + `JVCKWPJ`) introduit sur les séries Laser **DLA-NZ9 / NZ8 / NZ7 / NP5 / NZ900 / NZ800** (ainsi que NX/N/X), fonctionnant intégralement en réseau local sans dépendance externe.
- **Verrouillage de session TCP unique anti-collision** : gestion intelligente d'une file d'attente unifiée (`asyncio.Lock` en mode Démon ou gestion de session stricte en PHP direct) éliminant tout risque de collision TCP sur le port `20554`, garantissant la stabilité du contrôleur réseau monocouche JVC.
- **Télémétrie HDMI 2.1 48G/8K & Frame Adapt HDR approfondi** : diagnostic précis du débit de liaison FRL (jusqu'à 48 Gbps), compression DSC 8K, statut 8K60/4K120, format HDR dynamique (Frame Adapt HDR image par image ou scène par scène, HDR10+, Filmmaker Mode) et Theater Optimizer.
- **Rappel direct des 10 mémoires d'objectif motorisées (Lens Memory)** : bascule instantanée entre ratios d'aspect (16:9, 2.35:1 Cinémascope) avec temporisation d'attente étendue (30 s) adaptée à la cinématique mécanique des optiques tout verre JVC 65 mm et 100 mm.
- **Contrôle fin de la puissance Laser de 0 à 100 % (101 paliers)** : réglage micrométrique du laser (`PMCV`), couplé au contrôle dynamique et aux algorithmes Gen3 (Deep Black, Highlight Color, Smoother).
- **Protection thermique active & cycle de refroidissement sécurisé** : surveillance en continu des états de veille, préchauffage et refroidissement thermique (`PW0` / `PW1`), empêchant toute extinction brutale avant achèvement du cycle de sécurité laser/matrice.

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis réseau & projecteur :**
  - Vidéoprojecteur JVC connecté en Ethernet RJ45 au même réseau local (LAN) que Jeedom (port TCP `20554` PJTalk).
  - Mot de passe réseau JVC (`Network Password` sur les séries DLA-NZ / NP5) renseigné dans la configuration de l'équipement. *Note : le contrôleur réseau JVC n'acceptant qu'une seule connexion TCP simultanée, n'interrogez pas le port `20554` avec un second automate en même temps.*
- **Matériel physiquement testé et validé par l'auteur :**
  - **Vidéoprojecteur Home-Cinéma JVC D-ILA série DLA-NZ (Laser BLU-Escent)**.
- **Autres modèles compatibles (protocole officiel JVC PJTalk TCP `20554`) :**
  - Séries **DLA-NZ** (`DLA-NZ9`, `DLA-NZ8`, `DLA-NZ7`, `DLA-NZ900`, `DLA-NZ800`, `DLA-NZ700`, `DLA-NZ500`), **DLA-NP5**, série **DLA-N / NX** (`NX9`, `N7`, `N5`), **DLA-Z1** et série **DLA-X** (`X5000` à `X9900`).

---

## Fonctionnalités principales (série JVC DLA-NZ)

1. **Protocole officiel JVC External Control TCP/IP (Port `20554`) :**
   - Handshake complet `PJ_OK` &rarr; `PJREQ` &rarr; `PJACK`.
   - Support natif de l'authentification **SHA-256 (`password` + `JVCKWPJ`)** introduite sur les **DLA-NZ9 / NZ8 / NZ7 / NP5 / NZ900 / NZ800**, avec bascule automatique sur l'authentification 16 octets ou sans mot de passe pour les générations précédentes.
   - Regroupement intelligent des lectures sur **une seule session TCP** afin de respecter la contrainte matérielle JVC (une seule connexion TCP simultanée autorisée).
2. **Double mode de fonctionnement au choix :**
   - **Mode Socket TCP Direct (par défaut, sans dépendance Python) :** Jeedom interroge et commande directement le vidéoprojecteur en PHP.
   - **Mode Démon Python Temps Réel :** Maintient une file d'attente asynchrone (`asyncio.Lock`) garantissant zéro collision TCP entre le rafraîchissement périodique et les ordres de scénarios.
3. **Contrôle complet du JVC DLA-NZ9 (Intégration intégrale du protocole PJTalk) :**
   - **Alimentation :** Allumer (`PW1`), Éteindre (`PW0`), retour d'état précis (`Veille`, `Préchauffage`, `Allumé`, `Refroidissement`, `Erreur`, `Hors ligne`) et lecture de la **Version Firmware** (`IFSV`).
   - **Entrées & Diagnostic HDMI 2.1 (48 Gbps / 8K) :** Bascule `HDMI 1` / `HDMI 2`, détection du signal actif, lecture de la **Résolution & Fréquence source** (jusqu'à **8K 60Hz** et **4K 120Hz**), **Débit de liaison HDMI 2.1 (`IFLR` : FRL 40 / 32 / 24 / 18 / 9 Gbps)**, **Compression DSC 8K (`IFDS`)**, **Format HDR** (`SDR`, `HDR10`, `HDR10+`, `HLG`), **Profondeur couleur** (`8/10/12-bit`), **Espace colorimétrique** (`RGB`, `YCbCr 4:4:4 / 4:2:2 / 4:2:0`), **Colorimétrie** (`BT.2020`, `DCI-P3`, `BT.709`), ainsi que le pilotage de la **Plage dynamique HDMI (`ISIL` : Auto / Standard 16-235 / Enhanced 0-255 / Super White)**, de l'**Espace HDMI forcé (`ISHS`)**, du **Mode 2D/3D (`IS3D`)** et de l'**ALLM (`ISAL`)**.
   - **Laser BLU-Escent & Contrôle Fin 0-100 % :** Compteur d'heures Laser (`IFLT`), réglage de la **Puissance Laser** (`Bas / Moyen / Haut`), du **Contrôle Fin de Puissance Laser de `0 %` à `100 %` (`PMCV`, 101 paliers)**, du **Contrôle Dynamique Laser** (`Off`, `Mode 1`, `Mode 2`, `Mode 3`) et des traitements Gen3 (**Deep Black `PMBK`**, **Highlight Color `PMBE`**, **Smoother `PMST`**).
   - **Optique motorisée 100 mm, Iris, Masquage & Trigger 12V :** Rappel direct des **10 Mémoires d'Installation (Lens Memory 1 à 10)** (`INML` avec délai étendu 30s), **Iris / Ouverture d'objectif intelligente (`PMDI` : Off / Auto 1 / Auto 2)** et **Ouverture manuelle de `-15` à `0` (`PMAA`)**, **Masquage d'écran (`ISMA` : Off / On / Custom)**, **Sortie Trigger 12V (`FUTR` : Off / Power / Anamorphic / Inst 1..10)**, **Minuterie d'arrêt (`FUOT`)**, **Modes Anamorphiques (`Off`, `A`, `B`, `C`, `D`)**, **Ratio d'aspect (`Zoom`, `Auto`, `Native`)**, **Hide (Masquage image)**.
   - **Traitement d'image, Frame Adapt HDR, Theater Optimizer & Calibration :** Sélection du **Mode Image** (`Frame Adapt HDR 1/2/3`, `Filmmaker Mode`, `Cinema`, `Film`, `Natural`, `HDR10`, `HDR10+`, `HLG`, `Pana PQ`, `User 1..6`), **Forçage du Type de Contenu (`PMCT` : Auto / SDR / HDR10 / HDR10+ / HLG)**, **Bascule automatique du Mode Image par signal (`ISS2` SDR 2D, `ISS3` SDR 3D, `ISHD` HDR10, `ISHL` HLG, `ISFS` Filmmaker Auto)**, **Profil Couleur** (`DCI-P3`, `BT.2020 Wide/Normal`, `BT.709`, `Cinema`, `Film 1/2`, `Custom 1..6`), **Température de Couleur (`PMCL` : `5500K` à `9300K`, `HDR10`, `HLG`, `Custom 1/2` et modes **Lampe Xenon 1 / Xenon 2** exclusifs aux DLA-NZ9/NZ8)**, **Correction de température (`PMCC`)**, **Table Gamma (`PMGT` : `Normal`, `A/B/C/D`, `2.4`, `2.6`, `Cinema 1/2`, `Film 1/2`, `ST.2084`, `HLG`, `Custom 1..3`)**, **CMS 6 Axes (`PMCB`)**, **Sliders d'image (`Luminosité`, `Contraste`, `Couleur`, `Teinte`, `Netteté MPC`, `Réduction de bruit`)**, **8K e-shiftX** (`On`/`Off`), **Theater Optimizer** (`On`/`Off`, **Niveau `PMNL`** et **Recalcul immédiat `PMNP`**), **Niveau HDR Frame Adapt** (`Auto`, `Auto Wide`, `-2` à `+2`), **Traitement Frame Adapt** (`Image par image` / `Scène par scène`), **Clear Motion Drive (`CMD`)**, **Motion Enhance**, **Mode Faible Latence (`Low Latency` 4K120)**.
   - **Télécommande OSD intégrée :** Navigation complète (`Menu`, `Haut`, `Bas`, `Gauche`, `Droite`, `OK`, `Retour`, `Info`, `Input`, `HDMI 1/2`, `Lens Control`, `Lens Aperture`, `Anamorphic`, `Setting Memory`, `Mode 1..10`, `Gamma Settings`, `MPC`, `CMD`, `Menu Avancé`).

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Toutes les commandes du vidéoprojecteur **JVC D-ILA** s'appellent dans les scénarios Jeedom via `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** (`info / binary`, `info / numeric`, `info / string`) : utilisables comme **déclencheurs** ou dans les conditions **`SI` / `TANT QUE`**. Pour chaque réglage à liste, une commande `... (Code)` retourne la valeur brute PJTalk et la commande principale retourne le **libellé lisible**.
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** (`action / other` sans paramètre, `action / slider` via `#slider#`, `action / select` via `#select#`, `action / message` via `#message#`).

### Vidéoprojecteur Home-Cinéma JVC D-ILA (Séries DLA-NZ Laser BLU-Escent, NP5, NX/N, Z1 & Série X)

#### 1. Alimentation, Cycle Thermique, Coupure Secteur Sécurisée & Informations Matérielles

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **En ligne** | `online` | `info / binary` | `1` = contrôleur réseau JVC joignable sur le port TCP `20554`, `0` = hors ligne. |
| **État Alimentation** | `power_state` | `info / binary` | `1` = projecteur allumé ou en préchauffage, `0` = en veille ou en refroidissement. |
| **Statut détaillé** | `status` | `info / string` | État thermique exact : `Veille`, `Préchauffage`, `Allumé`, `Refroidissement`, `Erreur` ou `Hors ligne`. |
| **Code Alimentation** | `power_code` | `info / string` | Code PJTalk `PW` brut : `0` (Veille), `1` (Allumé), `2` (Refroidissement), `3` (Préchauffage), `4` (Erreur). |
| **Coupure secteur autorisée (Refroidi)** | `safe_power_cut` | `info / binary` | `1` uniquement lorsque le projecteur est en veille complète (`PW = 0`) **et** refroidi depuis au moins `90 s` (idéal pour piloter une prise commandée sans risque thermique). |
| **Allumer** | `power_on` | `action / other` | Démarre le projecteur (`PW1`, protégé contre tout rallumage pendant le refroidissement). |
| **Éteindre (Veille)** | `power_off` | `action / other` | Lance la mise en veille et le cycle de refroidissement (`PW0`, bloqué pendant le préchauffage). |
| **Rafraîchir** | `refresh` | `action / other` | Interroge immédiatement tous les registres PJTalk sur une session TCP unique. |
| **Modèle détecté** | `model_hw` | `info / string` | Modèle matériel identifié via `MD` (ex. `DLA-NZ9 / RS4100 (B5A1)`). |
| **Adresse MAC** | `mac_address` | `info / string` | Adresse MAC Ethernet du projecteur (`LSMA`). |
| **Version Firmware** | `firmware_version` | `info / string` | Version logicielle interne du projecteur (`IFSV`, ex. `v3.01`). |

#### 2. Entrées HDMI & Télémétrie HDMI 2.1 (48 Gbps / 8K60 / 4K120)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Entrée active** / **Nom Entrée active** | `input` / `input_label` | `info / string` | Code (`hdmi1`, `hdmi2`) et libellé (`HDMI 1`, `HDMI 2`) de l'entrée sélectionnée. |
| **Entrée HDMI 1** / **Entrée HDMI 2** | `input_hdmi1` / `input_hdmi2` | `action / other` | Commute directement sur l'entrée `HDMI 1` (`IP6`) ou `HDMI 2` (`IP7`). |
| **Signal Vidéo Actif** | `signal` | `info / binary` | `1` = flux HDMI verrouillé et actif, `0` = aucun signal vidéo. |
| **Résolution Source** | `source_resolution` | `info / string` | Résolution et fréquence entrantes (`IFIS`, ex. `4K UHD (3840x2160) 24Hz`, `4K UHD (3840x2160) 120Hz`, `8K UHD (7680x4320) 60Hz`). |
| **Format HDR** | `hdr_format` | `info / string` | Métadonnées HDR détectées (`SDR`, `HDR10`, `SMPTE ST 2084`, `HLG`, `HDR10+`, `Aucun`). |
| **Profondeur Couleur** | `color_depth` | `info / string` | Quantification couleur du signal (`8-bit`, `10-bit`, `12-bit`). |
| **Espace Colorimétrique** / **Colorimétrie** | `color_space` / `colorimetry` | `info / string` | Sous-échantillonnage (`RGB`, `YCbCr 4:4:4`, `4:2:2`, `4:2:0`) et gamut (`BT.709`, `DCI-P3`, `BT.2020`). |
| **Débit Lien HDMI 2.1 (Link Rate)** | `hdmi_link_rate` | `info / string` | Bande passante FRL/TMDS active (`9 Gbps`, `18 Gbps`, `24 Gbps`, `32 Gbps`, `40 Gbps`). |
| **Compression DSC 8K** | `dsc_mode` | `info / binary` | `1` = flux compressé DSC actif (sources 8K60), `0` = flux non compressé. |
| **Plage Dynamique HDMI** *(+ Code)* | `hdmi_input_level_label` / `hdmi_input_level` | `info / string` | Niveau d'entrée HDMI (`Auto`, `Standard (16-235)`, `Enhanced (0-255)`, `Super White (16-255)`). |
| **Régler Plage Dynamique HDMI** | `set_hdmi_input_level` | `action / select` | Règle le niveau HDMI (`#select#` : `3` = *Auto*, `0` = *Standard 16-235*, `1` = *Enhanced 0-255*, `2` = *Super White*). |
| **Forçage Espace Couleur HDMI** *(+ Code)* | `hdmi_color_space_mode_label` / `hdmi_color_space_mode` | `info / string` | Mode d'espace couleur d'entrée (`Auto`, `YCbCr (4:4:4)`, `YCbCr (4:2:2)`, `RGB`). |
| **Forcer Espace Couleur HDMI** | `set_hdmi_color_space_mode` | `action / select` | Force l'espace HDMI (`#select#` : `0` = *Auto*, `1` = *YCbCr 4:4:4*, `2` = *YCbCr 4:2:2*, `3` = *RGB*). |
| **Mode 2D / 3D HDMI** *(+ Code)* | `hdmi_2d_3d_label` / `hdmi_2d_3d` | `info / string` | Format stéréoscopique (`2D`, `Auto`, `Side-by-Side (Côte à côte)`, `Top-and-Bottom (Dessus-Dessous)`). |
| **Choisir Mode 2D / 3D HDMI** | `set_hdmi_2d_3d` | `action / select` | Sélectionne le décodage 2D/3D (`#select#` : `0` = *2D*, `1` = *Auto*, `3` = *Side-by-Side*, `4` = *Top-and-Bottom*). |
| **Mode ALLM Automatique** | `allm_mode` | `info / binary` | `1` = bascule Auto Low Latency Mode HDMI 2.1 activée, `0` = désactivée. |
| **Activer ALLM Automatique** / **Désactiver ALLM Automatique** | `allm_on` / `allm_off` | `action / other` | Active ou désactive l'ALLM sur l'entrée HDMI active (`ISAL`). |

#### 3. Modes d'Image, Profil Couleur (Filtre DCI-P3) & Calibration Avancée

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Mode Image** *(+ Code)* | `picture_mode_label` / `picture_mode` | `info / string` | Mode image actif (`Frame Adapt HDR`, `Frame Adapt HDR 2/3`, `Filmmaker Mode`, `Cinema`, `Film`, `Natural`, `HDR10`, `HDR10+`, `HLG`, `Pana PQ`, `THX`, `Vivid`, `Animation`, `User 1..6`). |
| **Choisir Mode Image** | `set_picture_mode` | `action / select` | Applique un mode d'image (`#select#` : `0B` = *Frame Adapt HDR*, `18` = *Frame Adapt HDR 2*, `19` = *Frame Adapt HDR 3*, `17` = *Filmmaker Mode*, `01` = *Cinema*, `00` = *Film*, `03` = *Natural*, `04` = *HDR10*, `15` = *HDR10+*, `14` = *HLG*, `16` = *Pana PQ*, `0C`..`11` = *User 1..6*). |
| **Type de Contenu (SDR/HDR)** *(+ Code)* | `content_type_label` / `content_type` | `info / string` | Type de signal appliqué (`Auto`, `SDR`, `HDR10`, `HDR10+`, `HLG`). |
| **Forcer Type de Contenu** | `set_content_type` | `action / select` | Force le traitement dynamique (`#select#` : `0` = *Auto*, `1` = *SDR*, `3` = *HDR10*, `2` = *HDR10+*, `4` = *HLG*). |
| **Mode Image Auto SDR 2D / SDR 3D / HDR10 / HLG** *(+ Codes)* | `auto_pic_sdr_label`, `auto_pic_sdr3d_label`, `auto_pic_hdr10_label`, `auto_pic_hlg_label` | `info / string` | Modes d'image associés automatiquement à chaque nature de signal entrant (`ISS2`, `ISS3`, `ISHD`, `ISHL`). |
| **Choisir Mode Image Auto SDR 2D / SDR 3D / HDR10 / HLG** | `set_auto_pic_sdr`, `set_auto_pic_sdr3d`, `set_auto_pic_hdr10`, `set_auto_pic_hlg` | `action / select` | Définit via `#select#` le mode d'image sélectionné automatiquement à la détection d'un flux SDR 2D, SDR 3D, HDR10 ou HLG. |
| **Détection Auto Filmmaker Mode** | `filmmaker_auto` | `info / binary` | `1` = bascule automatique Filmmaker active (`ISFS`), `0` = inactive. |
| **Activer Détection Auto Filmmaker** / **Désactiver Détection Auto Filmmaker** | `filmmaker_auto_on` / `filmmaker_auto_off` | `action / other` | Active ou désactive la détection automatique du flag *Filmmaker Mode*. |
| **Profil Couleur (Filtre DCI-P3)** *(+ Code)* | `color_profile_label` / `color_profile` | `info / string` | Profil colorimétrique actif (`BT.709`, `BT.2020 (Wide)`, `BT.2020 (Normal)`, `DCI-P3`, `Cinema`, `Film 1/2`, `Auto`, `Off`, `Custom 1..6`). |
| **Choisir Profil Couleur** | `set_color_profile` | `action / select` | Engage ou retire le filtre optique motorisé Cinéma (`#select#` : `21` = *DCI-P3*, `0B` = *BT.2020 (Wide)*, `24` = *BT.2020 (Normal)*, `03` = *BT.709*, `04` = *Cinema*, `26` = *Auto*, `00` = *Off*, protégé par garde-fou mécanique 12 s). |
| **Température Couleur / Xenon** *(+ Code)* | `color_temp_label` / `color_temp` | `info / string` | Point blanc ou émulation Xénon (`6500K`, `5500K`, `7500K`, `9300K`, `High Bright`, `HDR10`, `HLG`, `HDR10+`, `Xenon 1`, `Xenon 2`, `Custom 1/2`). |
| **Choisir Température Couleur** | `set_color_temp` | `action / select` | Sélectionne la température de couleur (`#select#` : `02` = *6500K*, `00` = *5500K*, `0C` = *HDR10*, `0D`/`0E` = *Xenon 1/2* sur DLA-NZ9/NZ8). |
| **Correction Température Couleur** *(+ Code)* / **Choisir Correction Température Couleur** | `color_temp_correction_label` / `set_color_temp_correction` | `info / string` & `action / select` | Lecture et réglage de la correction de température (`PMCC`, `#select#` : `6500K`, `5500K`, `7500K`, `9300K`, `High Bright`, `Xenon 1/2`). |
| **Table Gamma** *(+ Code)* / **Choisir Table Gamma** | `gamma_table_label` / `set_gamma_table` | `info / string` & `action / select` | Courbe Gamma active et sélection (`#select#` : `0` = *Normal 2.2*, `1` = *Gamma A 2.4*, `2` = *Gamma B 2.6*, `3` = *Gamma C Cinema 1*, `7` = *Gamma D Cinema 2*, `A`/`B` = *Film 1/2*, `4`..`6` = *Custom 1..3*). |
| **CMS 6 Axes (Color Management)** | `color_management` | `info / binary` | `1` = gestion des couleurs CMS 6 axes active, `0` = désactivée. |
| **Activer CMS 6 Axes** / **Désactiver CMS 6 Axes** | `color_management_on` / `color_management_off` | `action / other` | Active ou désactive le CMS 6 axes (`PMCB`). |
| **Luminosité / Contraste / Saturation Couleur / Teinte** | `brightness`, `contrast`, `color_saturation`, `tint` | `info / numeric` | Valeurs signées actuelles (`-50` à `50`). |
| **Régler Luminosité / Contraste / Saturation Couleur / Teinte** | `set_brightness`, `set_contrast`, `set_color_saturation`, `set_tint` | `action / slider` | Ajuste finement l'image via `#slider#` de `-50` à `50` (`PMBR`, `PMCN`, `PMCO`, `PMTI`). |
| **Netteté MPC (Enhance)** / **Réduction de Bruit (NR)** | `sharpness` / `noise_reduction` | `info / numeric` | Niveaux actuels de netteté MPC et de réduction de bruit (`0` à `10`). |
| **Régler Netteté MPC** / **Régler Réduction de Bruit** | `set_sharpness` / `set_noise_reduction` | `action / slider` | Ajuste la netteté (`PMEN`) ou le réducteur de bruit (`PMNR`) via `#slider#` de `0` à `10`. |

#### 4. Puissance Laser BLU-Escent / Lampe NSH, Contrôle Fin (0-100 %) & Traitements Gen3

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Heures Laser / Lampe** | `light_time` | `info / numeric` | Compteur horaire cumulé de la source lumineuse en heures (`h`, registre `IFLT`). |
| **Puissance Laser / Lampe** *(+ Code)* | `light_power_label` / `light_power` | `info / string` | Palier de puissance actif (`Bas (Low)`, `Moyen (Mid)`, `Haut (High)`). |
| **Régler Puissance Laser / Lampe** | `set_light_power` | `action / select` | Sélectionne le palier de puissance (`#select#` : `0` = *Bas (Low)*, `2` = *Moyen (Mid)*, `1` = *Haut (High)*). |
| **Puissance Laser Fine (0-100%)** | `laser_power_fine` | `info / numeric` | Niveau micrométrique du laser BLU-Escent (`0` à `100 %`, modèles Laser séries DLA-NZ / Z1). |
| **Régler Puissance Laser Fine** | `set_laser_power_fine` | `action / slider` | Ajuste la puissance du laser sur 101 paliers (`#slider#` de `0` à `100 %`, registre `PMCV`). |
| **Contrôle Dynamique Laser** *(+ Code)* | `dynamic_ctrl_label` / `dynamic_ctrl` | `info / string` | Mode de gradation dynamique du laser (`Off`, `Mode 1 (Low)`, `Mode 2 (High)`, `Mode 3 (Balanced)`). |
| **Régler Contrôle Dynamique Laser** | `set_dynamic_ctrl` | `action / select` | Sélectionne l'asservissement dynamique du laser (`#select#` : `0` = *Off*, `1` = *Mode 1*, `2` = *Mode 2*, `3` = *Mode 3*). |
| **Deep Black (Noir Profond)** | `deep_black` | `info / binary` | `1` = extension des noirs Laser Gen3 active (`PMBK`), `0` = inactive. |
| **Activer Deep Black** / **Désactiver Deep Black** | `deep_black_on` / `deep_black_off` | `action / other` | Active ou désactive l'algorithme *Deep Black* (séries DLA-NZ900 / NZ800 / NZ700 / NZ500). |
| **Highlight Color** *(+ Code)* / **Régler Highlight Color** | `highlight_color_label` / `set_highlight_color` | `info / string` & `action / select` | Contrôle d'éclat des hautes lumières Gen3 (`PMBE`, `#select#` : `0` = *Bas*, `1` = *Moyen*, `2` = *Haut*). |
| **Smoother (Lissage Dégradés)** | `smoother` | `info / binary` | `1` = réduction du banding couleur active (`PMST`), `0` = inactive. |
| **Activer Smoother** / **Désactiver Smoother** | `smoother_on` / `smoother_off` | `action / other` | Active ou désactive le lissage des dégradés. |

#### 5. Optique Motorisée (*Lens Memory* 1 à 10), Iris, Anamorphique, Masquage & Trigger 12V

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Mode Installation (Lens Memory)** *(+ Code)* | `installation_mode_label` / `installation_mode` | `info / string` | Mémoire d'objectif active (`Mode 1` à `Mode 10`, ou `Mode 1` à `Mode 5` sur N5/NZ500/NZ700). |
| **Rappeler Mode Installation** | `set_installation_mode` | `action / select` | Rappelle une mémoire motorisée de Zoom / Focus / Lens Shift / Masque (ex. bascule `16:9` ↔ `2.35:1 Cinémascope` via `#select#` : `0` = *Mode 1* à `9` = *Mode 10*, avec garde-fou mécanique automatique de 35 s). |
| **Iris / Ouverture Objectif Auto** *(+ Code)* | `lens_aperture_mode_label` / `lens_aperture_mode` | `info / string` | Mode de diaphragme d'objectif (`Manuel (Off)`, `Auto 1`, `Auto 2`). |
| **Régler Iris / Ouverture Objectif Auto** | `set_lens_aperture_mode` | `action / select` | Règle le mode d'iris dynamique (`#select#` : `0` = *Manuel (Off)*, `1` = *Auto 1*, `2` = *Auto 2*). |
| **Ouverture Objectif Manuelle (-15 à 0)** | `lens_aperture` | `info / numeric` | Position du diaphragme optique (`-15` fermé pour un noir maximal à `0` pleine ouverture). |
| **Régler Ouverture Objectif Manuelle** | `set_lens_aperture` | `action / slider` | Positionne l'ouverture d'objectif (`#slider#` de `-15` à `0`, registre `PMAA`). |
| **Mode Anamorphique** *(+ Code)* / **Choisir Mode Anamorphique** | `anamorphic_label` / `set_anamorphic` | `info / string` & `action / select` | Étirement optique pour lentille anamorphique (`#select#` : `0` = *Off*, `1` = *Mode A*, `2` = *Mode B*, `3` = *Mode C*, `4` = *Mode D*). |
| **Ratio Aspect** *(+ Code)* / **Choisir Ratio Aspect** | `aspect_label` / `set_aspect` | `info / string` & `action / select` | Cadrage matriciel (`#select#` : `2` = *Zoom*, `3` = *Auto*, `4` = *Native*). |
| **Masquage Bords Image (Mask)** *(+ Code)* | `mask_mode_label` / `mask_mode` | `info / string` | État du rognage périphérique (`Off`, `On`, `Custom 1 (2.5%)`, `Custom 3`). |
| **Choisir Masquage Bords Image** / **Activer / Désactiver Masquage Bords** | `set_mask_mode` / `mask_on` / `mask_off` | `action / select` & `action / other` | Configure le masque d'écran (`#select#` : `2` = *Off*, `1` = *On*, `0` = *Custom 1*, `3` = *Custom 3*) ou bascule directe On/Off. |
| **Sortie Trigger 12V** *(+ Code)* / **Configurer Sortie Trigger 12V** | `trigger_mode_label` / `set_trigger_mode` | `info / string` & `action / select` | Asservissement de la sortie jack Trigger 12V (`#select#` : `0` = *Off*, `1` = *Power*, `2` = *Anamorphic*, `3`..`C` = *Mode Installation 1..10*). |
| **Minuterie Extinction (Off Timer)** *(+ Code)* / **Régler Minuterie Extinction** | `off_timer_label` / `set_off_timer` | `info / string` & `action / select` | Arrêt programmé d'inactivité (`#select#` : `0` = *Off*, `1` = *1 heure* à `4` = *4 heures*). |
| **Masquage Image (Hide)** / **Masquer / Afficher Image** | `hide` / `hide_on` / `hide_off` | `info / binary` & `action / other` | Coupe temporairement le flux lumineux à l'écran (`1` = image masquée, `0` = affichée). |
| **Mode Éco** / **Activer / Désactiver Mode Éco** | `eco_mode` / `eco_on` / `eco_off` | `info / binary` & `action / other` | État et pilotage du mode économie d'énergie (`FUEM`). |

#### 6. Frame Adapt HDR, Theater Optimizer, 8K e-shiftX, CMD, Low Latency & Télécommande OSD

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Niveau HDR Frame Adapt** *(+ Code)* / **Régler Niveau HDR Frame Adapt** | `hdr_level_label` / `set_hdr_level` | `info / string` & `action / select` | Cible de tone-mapping HDR (`#select#` : `0` = *Auto (Normal)*, `6` = *Auto (Wide)*, `1` = *-2*, `2` = *-1*, `3` = *0*, `4` = *+1*, `5` = *+2*). |
| **Traitement Frame Adapt HDR** *(+ Code)* / **Régler Traitement Frame Adapt HDR** | `hdr_processing_label` / `set_hdr_processing` | `info / string` & `action / select` | Cadence d'analyse HDR (`#select#` : `2` = *Frame by Frame (Image par image)*, `3` = *Scene by Scene (Scène par scène)*, `1` = *Static*, `0` = *HDR10+*). |
| **Theater Optimizer** / **Activer / Désactiver Theater Optimizer** | `theater_optimizer` / `theater_optimizer_on` / `theater_optimizer_off` | `info / binary` & `action / other` | Adaptation tonale HDR selon la diagonale/gain de toile et l'usure laser (`PMNM`). |
| **Niveau Theater Optimizer** *(+ Code)* / **Régler Niveau Theater Optimizer** | `theater_optimizer_level_label` / `set_theater_optimizer_level` | `info / string` & `action / select` | Ajustement fin du Theater Optimizer (`#select#` : `0` = *Auto (Normal)*, `6` = *Auto (Wide)*, `1` = *-2 (Low)*, `2` = *-1 (Mid)*, `3` = *0 (High)*, `4` = *+1*, `5` = *+2*). |
| **Recalculer Theater Optimizer (Start)** | `theater_optimizer_start` | `action / other` | Force le recalcul immédiat de l'optimisation optique/toile (`PMNP1`). |
| **8K e-shiftX / e-shift** / **Activer / Désactiver 8K e-shiftX** | `eshift` / `eshift_on` / `eshift_off` | `info / binary` & `action / other` | Wobulation 4 directions 8K e-shiftX (DLA-NZ9/NZ8/NZ900/NZ800) ou 2 directions 8K e-shift (NZ7/NX9). |
| **Mode Graphique MPC** *(+ Code)* / **Choisir Mode Graphique MPC** | `graphic_mode_label` / `set_graphic_mode` | `info / string` & `action / select` | Traitement haute résolution MPC (`#select#` : `0` = *Standard*, `1` = *High-Res 1*, `2` = *High-Res 2*, `F` = *Off*). |
| **Mode Faible Latence (Low Latency)** / **Activer / Désactiver Low Latency** | `low_latency` / `low_latency_on` / `low_latency_off` | `info / binary` & `action / other` | Mode Gaming 4K120 / faible retard d'affichage (`PMLL`, à activer automatiquement sur source console/PC). |
| **Clear Motion Drive (CMD)** *(+ Code)* / **Régler Clear Motion Drive** | `cmd_mode_label` / `set_cmd_mode` | `info / string` & `action / select` | Interpolation d'images CMD (`#select#` : `0` = *Off*, `3` = *Bas (Low)*, `4` = *Haut (High)*, `5` = *Inverse Telecine*). |
| **Motion Enhance** *(+ Code)* / **Régler Motion Enhance** | `motion_enhance_label` / `set_motion_enhance` | `info / string` & `action / select` | Optimisation de mouvement des matrices D-ILA (`#select#` : `0` = *Off*, `1` = *Bas (Low)*, `2` = *Haut (High)*). |
| **Touches Télécommande OSD (`Touche ...`)** | `rc_menu`, `rc_ok`, `rc_back`, `rc_up`, `rc_down`, `rc_left`, `rc_right`, `rc_info`, `rc_hide`, `rc_input`, `rc_hdmi1`, `rc_hdmi2`, `rc_lens_control`, `rc_setting_memory`, `rc_picture_mode`, `rc_color_profile`, `rc_gamma_settings`, `rc_cmd`, `rc_mpc`, `rc_advanced_menu`, `rc_lens_aperture`, `rc_anamorphic`, `rc_mode_1`..`rc_mode_10` | `action / other` | Émulation directe sur IP des touches de la télécommande infrarouge JVC (`RC73xx`) pour piloter les menus OSD à l'écran. |
| **Commande JVC Brute (Code;Valeur)** | `raw_command` | `action / message` | Envoi expert d'une commande PJTalk d'écriture au format `CODE;VALEUR` dans `#message#` (ex. `PMPM;0B`). |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Lancement Grand Spectacle Salle Obscure
- **Déclencheur** : Lancement d'un film ou appui sur « Cinéma » sur la télécommande.
- **Action & Synergie** : Allumage de la matrice laser D-ILA, descente de l'écran motorisé, mémoire de zoom d'objectif 16:9 ou Cinemascope et configuration audio Auro-3D.
- **Plugins complémentaires associés** :
  - [Alt AVR Control (Denon / Marantz)](https://alt-erre.github.io/jeedom-docs/altDenon/) : commutation audio-vidéo et décodage multicanal.
  - [Alt Air Média](https://alt-erre.github.io/jeedom-docs/altAirMedia/) : lecteur multimédia 4K.
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : commande de l'écran et des volets occultants.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : extinction progressive des spots de salle.

### 2. Entracte & Pause Confort Automatique
- **Déclencheur** : Mise en pause de la lecture vidéo.
- **Action & Synergie** : Relèvement doux des lumières à 15 % et passage du laser en mode éco sur mise en pause du film.
- **Plugins complémentaires associés** :
  - [Alt Air Média](https://alt-erre.github.io/jeedom-docs/altAirMedia/) : détection de mise en pause de lecture.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : balisage de sécurité lumineux.
  - [Alt Café & Home Connect (Siemens)](https://alt-erre.github.io/jeedom-docs/altSiemens/) : préparation de boisson chaude à l'entracte.

### 3. Fin de Séance & Refroidissement Thermique Protégé
- **Déclencheur** : Fin de projection ou extinction de la séance.
- **Action & Synergie** : Extinction du laser avec surveillance du cycle de refroidissement thermique avant coupure générale.
- **Plugins complémentaires associés** :
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : relevage de l'écran motorisé.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : retour à l'éclairage de pièce.

---

## Sécurité Matérielle & Préconisations d'Usage (Préservation Optique 100 mm, Filtre DCI-P3 & Laser BLU-Escent)

Ce plugin a été conçu pour respecter l'intégrité matérielle des vidéoprojecteurs Home-Cinéma **JVC D-ILA** (dont les **DLA-NZ9 / NZ8 / NZ900 / NZ800**) :

1. **Protocole officiel certifié par JVC (`PJTalk` TCP `20554`) & Supervision 100 % passive** :
   - Le plugin utilise exclusivement le jeu de commandes public documenté par **JVCKENWOOD** (*D-ILA Projector External Control Specification*), identique à celui utilisé par les automates **Crestron, Control4, Savant et RTI**.
   - Il n'accède **jamais** au menu d'usine (*Service Menu*) ni aux tables internes d'étalonnage (*Autocal*) et n'effectue aucune écriture dans l'EEPROM de calibration.
   - Les lectures d'état périodiques (`Polling` / `Cron` / `Démon`) s'effectuent uniquement en **lecture RAM** (`?\x89\x01...`), sans solliciter aucune pièce mécanique ni user la mémoire flash interne du projecteur.
2. **Les 3 garde-fous matériels automatiques intégrés (et bonnes pratiques scénarios)** :
   - **Garde-fou n°1 - Optique motorisée 100 mm (`Lens Memory 1 à 10` / `INML`)** :
     - *Protection automatique* : le plugin ignore tout appel redondant vers la mémoire d'objectif déjà active, impose un délai mécanique incompressible de **`35 secondes`** entre deux déplacements d'objectif et bloque automatiquement toute boucle de scénario (**max 4 rappels sur 10 minutes**) afin de préserver les moteurs pas-à-pas de *Zoom, Focus et Lens Shift*.
   - **Garde-fou n°2 - Filtre optique Cinéma DCI-P3 (`Profil Couleur` / `PMPR`)** :
     - *Protection automatique* : le plugin ignore tout appel redondant vers le profil couleur déjà actif, impose un délai de **`12 secondes`** entre deux changements et coupe toute boucle accidentelle (**max 5 bascules sur 5 minutes**) pour ménager le filtre dichroïque motorisé.
   - **Garde-fou n°3 - Cycles d'allumage / extinction & Refroidissement (`PW1` / `PW0` & `safe_power_cut`)** :
     - *Protection automatique* : le plugin bloque tout rallumage pendant la phase de `Refroidissement` (`PW=2`), interdit toute extinction pendant le `Préchauffage` (`PW=3`), applique un délai anti-cyclage thermique de **`45 à 60 secondes`** entre allumage et extinction, et met à disposition la commande binaire **`Coupure secteur autorisée (Refroidi)` (`safe_power_cut`)** qui ne passe à `1` qu'une fois le projecteur en veille complète et refroidi depuis au moins **`90 secondes`**.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 4.3 et 4.8) :

- **Fonctionnement 100 % local (Zéro Cloud)** : Toutes les communications s'effectuent directement sur votre réseau local (LAN) entre votre box Jeedom et votre vidéoprojecteur JVC sur le port TCP `20554`. Aucune information ne transite par Internet ni par un serveur tiers.
- **Avis de confidentialité et protection du mot de passe réseau JVC** :
  - Si votre vidéoprojecteur (ex. série DLA-NZ / NP5) requiert un code/mot de passe de contrôle réseau (`Network Password`), celui-ci est utilisé exclusivement pour générer le condensat d'authentification locale (`SHA-256(password + "JVCKWPJ")` ou `PJREQ`) lors du handshake TCP avec le projecteur.
  - Ce mot de passe est conservé uniquement en local dans la configuration Jeedom de l'équipement et, lorsque le démon Python est actif, dans un fichier temporaire sécurisé (`chmod 0600`, accessible au seul processus système Jeedom et supprimé à l'arrêt du démon). Il est définitivement effacé lors de la suppression de l'équipement.
- **Mesures de sécurité réseau recommandées** :
  - Le démon Python écoute uniquement sur `127.0.0.1` (port `55091` par défaut) et vérifie la clé API interne Jeedom à chaque commande.
  - Il est recommandé d'activer un mot de passe réseau dans le menu *Réseau* du vidéoprojecteur JVC et de ne jamais exposer le port TCP `20554` sur Internet.

---

## Auteur & Licence

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Copyright** : © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à JVCKENWOOD Corporation).
- **Licence** : Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.

