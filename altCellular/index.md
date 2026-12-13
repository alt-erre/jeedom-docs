# Alt Téléphonie, MMS & Portail GSM - Plugin Jeedom (`altCellular`)

**Alt Téléphonie, MMS & Portail GSM** (`altCellular`) est un plugin Jeedom de téléphonie cellulaire 4G/GSM avancée conçu pour exploiter tout le potentiel du modem 4G interne de la **Jeedom Luna 4G** (module Quectel EC25 / EG25-G) ainsi que des modems 4G USB compatibles (Quectel, SIMCom, Huawei) :
- **Ouverture de portail et relais GSM par « Ping d'Appel » (reconnaissance CLIP sans décroché)** :
  - Pilote tout portail, barrière ou porte de garage équipé d'un récepteur GSM (ex. **RTU5024**, Somfy, Nice, Came, portail de copropriété) qui s'ouvre gratuitement par reconnaissance du numéro appelant (*Caller ID / CLIP*).
  - Surveille en temps réel l'état réseau de l'appel (`AT+CLCC`) : le démon attend que la sonnerie soit **effectivement active côté portail (`stat=3 Alerting`)** pendant la durée configurée (ex. `3,0 s`) ou que le relais GSM du portail rejette lui-même l'appel après reconnaissance CLIP (`Confirmé CLIP`), puis coupe immédiatement la ligne (**0 seconde facturée**, avec sécurité anti-facturation coupant en `< 100 ms` en cas de décroché inattendu).
- **Appels vocaux d'alerte avec synthèse vocale hors-ligne (TTS) & Serveur Vocal Interactif (DTMF)** :
  - Fait sonner votre smartphone en cas d'alerte critique (intrusion, incendie, fuite d'eau) afin de franchir les modes *« Ne pas déranger »*.
  - Génère localement et hors-ligne (sans dépendre d'Internet) un message vocal en français via **PicoTTS (`pico2wave`)** ou **eSpeak-NG**, et l'injecte directement dans l'appel dès que vous décrochez.
  - Décode en temps réel les touches pressées sur le clavier de votre téléphone (**DTMF `0–9`, `*`, `#`** via `AT+QTONEDET`) avec validation optionnelle d'un **Code PIN DTMF** pour acquitter une alarme ou ouvrir un accès à distance.
- **Envoi de MMS Photos (Captures de caméras)** :
  - Compresse et assainit automatiquement vos captures de caméras (`Pillow` ≤ 250 Ko) et les expédie par MMS via un double moteur : **encapsulation binaire OMA MMS (`M-Send.req`)** avec profils MMSC pré-configurés (**Orange / Sosh**, **Free Mobile**, **SFR / RED**, **Bouygues Telecom / B&You**) et **pile matérielle Quectel (`AT+QMMS*`)**.
- **Cohabitation transparente avec le plugin `SMS` officiel et `ModemManager` (Jeedom Luna 4G)** :
  - Détecte automatiquement les ports AT libres du modem Quectel (`/dev/ttyUSB2` / `/dev/ttyUSB3`).
  - Intègre l'envoi et la réception de **SMS sécurisés en mode PDU hexadécimal (`AT+CMGF=0`)**, avec une option dédiée permettant de **désactiver la partie SMS** pour laisser le plugin `SMS` officiel gérer vos SMS en parallèle sans aucun conflit.

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Cohabitation transparente avec le plugin SMS officiel** : partage harmonieux des ports du modem 4G sans verrouillage exclusif ni conflit d'accès matériel.
- **Ouverture de portail par « Ping d'Appel » gratuit (reconnaissance CLIP sans décroché)** : déclenchement fiable de tout automatisme GSM sans frais opérateur (0 seconde facturée grâce à la détection de sonnerie active et coupure sous 100 ms).
- **Appels vocaux d'alerte avec synthèse vocale hors-ligne (TTS)** : appel téléphonique prioritaire capable de franchir le mode silencieux avec synthèse vocale locale autonome en cas d'urgence.
- **Menu interactif DTMF par touches téléphoniques** : acquittement d'alarme ou pilotage d'accès à distance directement depuis le clavier de votre smartphone pendant l'appel d'alerte.
- **Expédition de photos MMS en secours de coupure Internet** : compression locale et envoi de captures caméras sans aucune dépendance au réseau fibre/ADSL.
- **Architecture Zero-Trust anti-injection** : encodage PDU binaire pur (`AT+CMGF=0`), assainissement strict des arguments et protection anti-hors-forfait.

---

## Aperçu des Widgets (Dashboard Dark Glass)

![Vue d'ensemble des widgets Alt Téléphonie, MMS & Portail GSM : Contact 4G, Appel Vocal TTS et Envoi MMS](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altCellular/assets/altCellular_market_01_widgets_overview.png)

| Vue Principale Contact 4G | Tiroir Appel Vocal TTS & DTMF | Tiroir Envoi de Photos MMS |
| :---: | :---: | :---: |
| ![Widget principal Contact 4G Alt Téléphonie, MMS & Portail GSM](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altCellular/assets/altCellular_widget_01_contact.png) | ![Widget appel vocal TTS Alt Téléphonie, MMS & Portail GSM](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altCellular/assets/altCellular_widget_02_tts.png) | ![Widget envoi MMS photo Alt Téléphonie, MMS & Portail GSM](https://raw.githubusercontent.com/alt-erre/jeedom-docs/main/altCellular/assets/altCellular_widget_03_mms.png) |

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** Développé et testé en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (équipée du modem cellulaire interne **Quectel EC25 / EG25-G**). Compatible avec **Jeedom ≥ 4.2** sur Jeedom Luna 4G ou toute box Jeedom (Atlas, Smart, Raspberry Pi, VM/machine physique Debian 11 / 12) équipée d'un modem 4G/GSM USB compatible commandes AT.
- **Prérequis matériels & abonnement SIM :**
  - Modem 4G/GSM accessible en port série (`/dev/ttyUSB*`) avec code PIN SIM renseigné (ou désactivé).
  - Carte SIM active avec voix/SMS (et option Data/MMS activée chez l'opérateur si vous utilisez l'envoi de photos par MMS).
- **Configuration physiquement testée et validée par l'auteur :**
  - **Box & Modem :** **Jeedom Luna 4G LoRaWAN** (modem interne Quectel).
  - **Forfait mobile :** **Free Mobile (Forfait 2 €)**.
  - **Portail GSM :** **Portail équipé d'un module GSM Intratone** (ouverture par reconnaissance du numéro appelant / Ping d'appel CLIP sans décroché).
- **Autres équipements & opérateurs compatibles :**
  - **Récepteurs de portails GSM CLIP :** Intratone, RTU5024, Somfy, Nice, Came, automatismes de copropriété à reconnaissance d'appelant.
  - **Modems USB :** Quectel (EC25, EG25-G), SIMCom (SIM7600, SIM800), Huawei (mode série AT).
  - **Opérateurs préconfigurés (SMS / Voix / MMS) :** Free Mobile, Orange / Sosh, SFR / RED, Bouygues Telecom / B&You.

---

## 1. Modélisation par Équipement (Option A : Portail GSM ou Contact 4G)

Chaque équipement créé dans le plugin adopte l'un des deux rôles métier suivants :

1. **Rôle `🚪 Portail / Relais GSM (Ping d'Appel CLIP)` (`eqRole = gate`)** :
   - Commandes d'action : `Ouvrir / Impulsion Appel` (`ping_gate`), `Couper l'appel` (`hangup`), `Rafraîchir` (`refresh`).
   - Commandes d'information : `Statut Portail` (`gate_status` : *Prêt*, *Appel du portail...*, *Sonnerie portail...*, *Ouvert (Confirmé CLIP)*, *Ouvert (Sonné X.Xs)*, *Échec réseau*), `Dernière impulsion` (`last_ping_ts`), `Durée dernière sonnerie` (`last_ring_duration`), `Ouvertures aujourd'hui` (`ping_count_today`), `Appel entrant du portail` (`incoming_call_event`), `Signal 4G/GSM` (`signal_rssi`), `Opérateur` (`network_operator`).
2. **Rôle `📱 Contact Téléphonie, MMS & SMS` (`eqRole = contact`)** :
   - Commandes d'action : `Appeler (Message Vocal TTS)` (`call_tts`), `Appeler (Sonnerie simple)` (`call_ring`), `Ping d'appel (1 sonnerie)` (`call_ping`), `Raccrocher` (`hangup`), `Envoyer MMS (Photo + Texte)` (`send_mms`), `Envoyer SMS sécurisé` (`send_sms`, affichée lorsque la gestion SMS est activée), `Rafraîchir` (`refresh`).
   - Commandes d'information : `État Appel` (`call_status`), `Dernière touche DTMF` (`last_dtmf`), `Code PIN DTMF validé` (`dtmf_code_valid`), `Statut dernier MMS` (`last_mms_status`), `Dernier SMS reçu` (`last_sms_received`), `Date dernier SMS` (`last_sms_ts`), `Date dernier appel` (`last_call_ts`), `Tentatives non autorisées bloquées` (`unauthorized_attempts`), `Signal 4G/GSM` (`signal_rssi`), `Opérateur` (`network_operator`).

---

## 2. Widgets Personnalisés « Dark Glass » & Compatibilité Kiosk TV (`altTvDashboard`)

- **Widgets Dashboard & Mobile « Dark Glass » (`alt-erre` v1.2)** :
  - Supportent les **9 thèmes de couleur** (*Noir / Dark Glass*, *Blanc / Light Glass*, *Bleu Profond*, *Cyan / Turquoise*, *Vert Émeraude*, *Ambre / Or*, *Orange / Cuivré*, *Rouge / Carmin*, *Violet / Améthyste*).
  - Interface adaptative selon le rôle (*Portail GSM* avec grand bouton d'impulsion et compteurs temps réel, ou *Contact 4G* avec tiroirs rapides d'appel TTS, d'envoi MMS et de SMS).
- **Compatibilité Kiosk TV 10-Foot (`altTvDashboard`)** :
  - Implémente nativement `getKioskWidgetData()` pour déclencher l'ouverture du portail GSM ou un appel d'alerte directement depuis un téléviseur piloté à la télécommande.

---

## 3. Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans le moteur de scénarios Jeedom, chaque commande s'appelle via la syntaxe `#[Objet][Équipement][Nom de la commande]#` :
- Les commandes **`info`** servent de **déclencheurs** (ex. appel entrant d'un relais GSM, validation d'un code PIN DTMF pendant un appel vocal, ou réception d'un SMS autorisé) et de tests dans les blocs **`SI`**.
- Les commandes **`action`** s'exécutent dans les blocs **`ACTION`** sans paramètre (`action / other`) ou via les champs **`Titre` (`#title#`)** et **`Message` (`#message#`)** pour les appels vocaux TTS, l'envoi de photos MMS et les SMS sécurisés.

### 3.1. Portail / Barrière / Relais GSM à Reconnaissance CLIP sans Frais (`eqRole = gate`)

Conçu pour commander gratuitement tout portail, barrière de copropriété ou relais GSM (*Intratone*, *RTU5024*, *Somfy*, *Nice*, *Came*) par reconnaissance du numéro appelant sans décroché :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Ouvrir / Impulsion Appel** | `ping_gate` | `action / other` | Compose le numéro du portail GSM, attend la sonnerie effective côté distant (`ringDuration`, ex. `3.0 s`) ou le rejet de confirmation CLIP par le récepteur, puis raccroche immédiatement (`0 s` facturée). |
| **Couper l'appel** | `hangup` | `action / other` | Interrompt immédiatement toute communication cellulaire en cours sur le modem et remet le statut sur `Prêt`. |
| **Statut Portail** | `gate_status` | `info / string` | État détaillé en temps réel : `Prêt`, `Appel du portail...`, `Sonnerie portail...`, `Ouvert (Confirmé CLIP)`, `Ouvert (Sonné X.Xs)` ou `Échec réseau`. |
| **Dernière impulsion** | `last_ping_ts` | `info / string` | Horodatage `JJ/MM HH:MM:SS` de la dernière commande d'ouverture envoyée au portail. |
| **Durée dernière sonnerie** | `last_ring_duration` | `info / numeric` | Durée effective de sonnerie constatée sur le réseau lors de la dernière ouverture en secondes (`s`). |
| **Ouvertures aujourd'hui** | `ping_count_today` | `info / numeric` | Compteur journalier d'impulsions d'ouverture déclenchées. |
| **Appel entrant du portail** | `incoming_call_event` | `info / binary` | Passe à `1` si le module GSM du portail émet un appel entrant vers la carte SIM Jeedom (ex. retour d'état ou interphone GSM), `0` au repos. |
| **Signal 4G/GSM** | `signal_rssi` | `info / numeric` | Qualité de réception radio cellulaire du modem 4G/GSM de `0` à `100` `%`. |
| **Opérateur** | `network_operator` | `info / string` | Nom de l'opérateur mobile sur lequel le modem est enregistré (ex. *Free*, *Orange F*, *F SFR*, *Bouygues Telecom*). |
| **Rafraîchir** | `refresh` | `action / other` | Interroge le modem (`AT+CSQ` / `AT+COPS?`) pour actualiser la force du signal et l'opérateur. |

### 3.2. Contact Téléphonie Vocale TTS / DTMF, MMS Photo Caméra & SMS Sécurisé (`eqRole = contact`)

Représente un destinataire autorisé (membre du foyer, astreinte) pouvant recevoir des appels vocaux d'urgence hors-ligne, interagir au clavier téléphonique DTMF, recevoir des photos de caméras par MMS en cas de coupure Internet et échanger des SMS PDU sécurisés :

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Appeler (Message Vocal TTS)** | `call_tts` | `action / message` | Appelle le contact et énonce hors-ligne (`PicoTTS` / `eSpeak-NG`) le texte saisi dans **`#message#`** dès le décroché, tout en écoutant les touches DTMF. Optionnel : indiquez dans **`#title#`** le nombre de répétitions du message (`1` à `5`). Si `#message#` est vide, utilise le message TTS par défaut de l'équipement. |
| **Appeler (Sonnerie simple)** | `call_ring` | `action / other` | Appelle le contact en jouant le message d'alerte par défaut configuré sur l'équipement. |
| **Ping d'appel (1 sonnerie)** | `call_ping` | `action / other` | Fait sonner brièvement le smartphone du contact sans décroché puis raccroche (signal discret gratuit). |
| **Raccrocher** | `hangup` | `action / other` | Raccroche immédiatement l'appel vocal en cours et repasse `État Appel` sur `En veille`. |
| **Envoyer MMS (Photo + Texte)** | `send_mms` | `action / message` | Compresse (`≤ 250 Ko`) et expédie une photo par MMS 4G/GSM : passez le **chemin local de l'image** dans **`#title#`** (ou via une pièce jointe `files` Jeedom, ex. `/var/www/html/plugins/altArlo/data/snapshots/<deviceId>.jpg` ou `/tmp/jeedom/...`) et la **légende texte** dans **`#message#`**. Si `#title#` est vide, utilise l'image MMS par défaut de l'équipement. |
| **Envoyer SMS sécurisé** | `send_sms` | `action / message` | *(Actif lorsque l'option `enableSms` est activée)* Expédie le texte saisi dans **`#message#`** en mode PDU binaire hexadécimal (`AT+CMGF=0`). |
| **État Appel** | `call_status` | `info / string` | Statut temps réel de la ligne : `En veille`, numérotation, sonnerie, communication TTS en cours, fin d'appel. |
| **Dernière touche DTMF** | `last_dtmf` | `info / string` | Dernière touche appuyée par le correspondant sur le clavier de son téléphone pendant l'appel (`0` à `9`, `*`, `#`), idéale pour piloter un menu vocal en scénario (ex. `1` = désarmer, `2` = ouvrir le portail). |
| **Code PIN DTMF validé** | `dtmf_code_valid` | `info / binary` | Passe automatiquement à **`1`** pendant l'appel dès que le correspondant compose sur son téléphone la séquence exacte du **Code PIN DTMF** configuré sur sa fiche équipement (remis à `0` au nouvel appel). |
| **Statut dernier MMS** | `last_mms_status` | `info / string` | Résultat détaillé du dernier envoi MMS (succès MMSC / Quectel, taille envoyée ou motif d'erreur APN). |
| **Dernier SMS reçu** | `last_sms_received` | `info / string` | *(Si gestion SMS activée)* Contenu texte du dernier SMS entrant reçu depuis le numéro autorisé de ce contact. |
| **Date dernier SMS** | `last_sms_ts` | `info / string` | Horodatage du dernier SMS reçu de ce contact. |
| **Date dernier appel** | `last_call_ts` | `info / string` | Horodatage `JJ/MM HH:MM:SS` du dernier appel émis ou reçu avec ce contact. |
| **Tentatives non autorisées bloquées** | `unauthorized_attempts` | `info / numeric` | Compteur d'appels ou SMS entrants rejetés par la liste blanche Zero-Trust. |
| **Signal 4G/GSM** | `signal_rssi` | `info / numeric` | Niveau de réception cellulaire du modem (`0` à `100` `%`). |
| **Opérateur** | `network_operator` | `info / string` | Opérateur cellulaire actif sur la carte SIM. |
| **Rafraîchir** | `refresh` | `action / other` | Rafraîchit l'état radio et l'opérateur du modem 4G/GSM. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Passerelle d'Alerte SMS/MMS Indépendante d'Internet (Zero-Trust)
- **Déclencheur** : Coupure de fibre optique ou déclenchement d'alarme intrusion.
- **Action & Synergie** : Transmission immédiate d'alertes par SMS et MMS avec photo en cas de coupure de réseau ou de déclenchement d'alarme.
- **Plugins complémentaires associés** :
  - [Alt Audit Ressources, eMMC & Santé Plugins](https://alt-erre.github.io/jeedom-docs/altSystemGuard/) : surveillance de la connexion Internet.
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : signal d'intrusion Tyxal+.
  - [Alt Caméras & Sécurité (Arlo)](https://alt-erre.github.io/jeedom-docs/altArlo/) : prise de snapshot pour le MMS d'alerte.

### 2. Télécommande SMS & Ouverture de Secours
- **Déclencheur** : Réception d'un SMS sécurisé contenant un code d'authentification depuis un numéro autorisé.
- **Action & Synergie** : Déverrouillage de la serrure ou ouverture du portail sans dépendance au cloud.
- **Plugins complémentaires associés** :
  - [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) : commande de déverrouillage de porte.
  - [Alt Habitat & Domotique (Delta Dore Tydom)](https://alt-erre.github.io/jeedom-docs/altTydom/) : impulsion sur le portail motorisé.

### 3. Notification SMS Prioritaire d'Absence Scolaire
- **Déclencheur** : Signalement d'un retard, absence imprévue ou mot urgent dans le carnet scolaire.
- **Action & Synergie** : Notification directe par SMS aux parents pour un suivi immédiat sans attendre la consultation de l'application.
- **Plugins complémentaires associés** :
  - [Alt Vie Scolaire (Pronote)](https://alt-erre.github.io/jeedom-docs/altPronote/) & [Alt Vie Scolaire (Educartable)](https://alt-erre.github.io/jeedom-docs/altEducartable/) : détection d'événement scolaire critique.

---

## 4. Confidentialité, Protection des Données & Mesures de Sécurité (Architecture Zero-Trust)

Conformément aux Conditions Générales d'Utilisation du Jeedom Market :
- **Impossibilité d'injection de commandes AT, Shell ou LFI (Zero-Trust)** :
  1. **Anti-Injection AT** : Tous les numéros de téléphone sont validés par l'expression régulière stricte E.164 `^\+?[0-9]{3,15}$`. Tous les SMS sont encodés et décodés exclusivement en **mode PDU binaire hexadécimal (`AT+CMGF=0`)**, rendant mathématiquement impossible toute injection de caractères de contrôle (`\r`, `\n`, `;`, `AT+`) via le contenu d'un message.
  2. **Anti-Injection Shell OS** : La synthèse vocale TTS (`pico2wave` / `espeak-ng`) et le ré-échantillonnage audio (`sox`) sont exécutés par le démon Python avec `shell=False` sous forme de tableaux d'arguments isolés, sans jamais invoquer `/bin/sh`.
  3. **Anti-Path Traversal / LFI sur les MMS** : Les fichiers images joints aux MMS sont vérifiés par `realpath()` contre une liste blanche stricte de répertoires de captures (`/tmp/jeedom/`, dossiers `snapshots`), contrôlés par leurs **Magic Bytes** binaires (`JPEG`, `PNG`, `GIF`) et intégralement ré-encodés via `Pillow` avant expédition.
  4. **Liste blanche (Allowlist) des numéros entrants & Quotas anti-hors-forfait** : Tout appel ou SMS entrant provenant d'un numéro non rattaché à un équipement autorisé est bloqué et journalisé. Un limiteur de débit glissant (`SlidingRateLimiter`) protège le forfait contre toute boucle de scénario.
- **Protection absolue des secrets (Zéro secret dans `ps aux` - Art. 4.3 CGU)** : Le code PIN de la carte SIM et la clé API interne Jeedom ne sont **jamais** passés en argument de ligne de commande (`ps aux`) ni affichés dans les logs. Ils sont encapsulés dans `/tmp/jeedom/altCellular/daemon_config.json` verrouillé par `@chmod(..., 0600)` et supprimé à l'arrêt du démon (`@unlink`).
- **Indépendance vis-à-vis des licences Copyleft GPL/AGPL (Art. 5.2 CGU)** : N'utilise ni `gammu` ni aucune bibliothèque GPL. Le démon repose à 100 % sur une implémentation native et des bibliothèques sous licences permissives (`pyserial` BSD-3-Clause, `Pillow` MIT-CMU, `requests` Apache-2.0, `certifi` MPL-2.0) isolées dans `resources/venv`.

---

## 5. Licence & Mentions Légales

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Licence** : Propriétaire - Tous droits réservés (réinstallations illimitées sur les propres équipements de l'acheteur conformément aux CGU du Jeedom Market).
- **Non-affiliation** : Ce plugin est une création originale et indépendante. Il n'est ni affilié, ni approuvé, ni édité par Jeedom SAS ou les constructeurs tiers mentionnés. Les marques citées appartiennent à leurs propriétaires respectifs et sont mentionnées uniquement à titre de référence de compatibilité nécessaire (Art. L.713-6 CPI).
