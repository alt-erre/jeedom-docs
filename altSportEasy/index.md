# Alt Vie Sportive (SportEasy) (`altSportEasy`)

[![Version](https://img.shields.io/badge/Version-0.1.0--beta.1-10b981.svg)](CHANGELOG.md)
[![Jeedom](https://img.shields.io/badge/Jeedom-%3E%3D%204.2-0A84FF.svg)](https://www.jeedom.com)
[![Licence](https://img.shields.io/badge/Licence-Propri%C3%A9taire-amber.svg)](LICENSE)
[![Kiosk TV](https://img.shields.io/badge/Kiosk%20TV%2010--Foot-Compatible%20Niveau%202-8b5cf6.svg)](https://github.com/alt-erre/jeedom-docs)

**Alt Vie Sportive (SportEasy)** (`altSportEasy`) intègre vos plannings sportifs familiaux, les entraînements, les matchs, les heures de rendez-vous (RDV), les convocations, les annulations de dernière minute, les scores et les messages du coach issus de **SportEasy** directement dans **Jeedom** et sur votre écran **Kiosk TV 10-Foot** (`altTvDashboard`).

Conçu dans la lignée de **`Alt Vie Scolaire (Pronote)`** et **`Alt Vie Scolaire (Educartable)`**, ce plugin complète l'organisation familiale quotidienne pour ne plus jamais oublier un sac de sport la veille, une convocation en attente de réponse ou un changement d'horaire de match le week-end.

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Connexion directe multi-profils et impersonation automatique (`X-IMPERSONATED-ID`)** : gestion transparente des comptes Parents multi-enfants, Joueurs et Coachs SportEasy avec découverte et création automatique des équipements `Membre x Équipe` distincts sans manipulation manuelle complexe.
- **Distinction essentielle heure de rendez-vous coach vs coup d'envoi du match** : fini les retards aux convocations grâce à la séparation native entre l'heure de rendez-vous vestiaire/stade (`next_event_meeting_time`) et l'heure officielle du match (`next_event_start_time`).
- **Réponse interactive aux convocations en 1 clic ou télécommande TV D-Pad** : confirmation instantanée (*Présent / Absent*) directement depuis le widget Dashboard, mobile ou depuis votre canapé via le Kiosk TV 10-Foot (`altTvDashboard`) sans avoir à ouvrir l'application mobile.
- **Sobriété matérielle exemplaire pour Jeedom Luna (0 Mo de RAM au repos)** : architecture 100 % Cron sans démon résident (`hasOwnDeamon = false`), pause nocturne automatique et écriture atomique sur la mémoire flash eMMC uniquement lors du renouvellement des jetons de session.

---

## Prérequis, Compatibilités & Environnement de Test

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis compte SportEasy :**
  - Disposer d'un compte **SportEasy** (Parent, Joueur ou Coach) rattaché à une ou plusieurs équipes sportives, ou simplement du lien de calendrier partagé iCal (`.ics` / `webcal://`) de l'équipe.
  - Accès Internet HTTPS sortant vers les serveurs SportEasy.

---

## Fonctionnalités principales

- **Connexion Hybride (Compte SportEasy Multi-Enfants + Calendrier iCal `.ics`)** :
  1. **Mode Compte SportEasy (API v2.1 / v2.2 - Recommandé)** : authentification au compte Parent, Joueur ou Coach avec **découverte automatique du profil principal et de tous les profils enfants rattachés** (`X-IMPERSONATED-ID`), extraction de toutes les équipes multi-sports et extraction automatique du lien `.ics` en secours.
  2. **Mode Calendrier iCal (`.ics` / `webcal://`) autonome** : possibilité d'ajouter une équipe uniquement via son lien de calendrier partagé SportEasy sans saisir d'identifiants.
- **Granularité idéale pour la famille : 1 Équipement Jeedom = 1 couple `Membre x Équipe`** :
  - Exemple : `SportEasy - Lucas (Foot U11)`, `SportEasy - Lucas (Tennis)`, `SportEasy - Emma (Basket U15)`.
- **Suivi complet des Entraînements, Matchs & Annulations** :
  - Détection automatique d'une séance ou d'un match **aujourd'hui** (`has_event_today`) et **demain** (`has_event_tomorrow`).
  - Remontée distincte de l'**heure de début** (`next_event_start_time`) et de l'**heure de rendez-vous / convocation du coach** (`next_event_meeting_time`), du **lieu / stade** (`next_event_location`) et de l'**adversaire** (`next_event_opponent`).
  - Alerte immédiate en cas d'**annulation d'entraînement ou de match** (`canceled_today_count`, `canceled_tomorrow_count`, `canceled_summary`).
- **Réponse interactive aux Convocations (`Présent` / `Absent`)** :
  - Compteur de convocations en attente (`pending_convocations_count`).
  - Réponse en **1 clic** (`Présent` ou `Absent`) depuis le Widget Dashboard, le Widget Mobile, la télécommande Kiosk TV 10-Foot ou un scénario Jeedom (`respond_present_next`, `respond_absent_next`, `respond_attendance`).
- **Derniers Résultats, Scores & Discussions du Coach** :
  - Suivi du dernier match joué (`last_result_title`), du score (`last_result_score`) et de l'issue (`Victoire`, `Match nul`, `Défaite`).
  - Remontée des discussions d'équipe et messages du coach (`unread_messages_count`, `last_message_title`, `last_message_body`, `last_message_author`) avec accusé de lecture en 1 clic (`acknowledge_message`).
- **Widget Dark Glass v1.4 & Compatibilité Native Kiosk TV 10-Foot (`altTvDashboard`)** :
  - Widget Dashboard et Mobile **Dark Glass** décliné en **9 thèmes de couleur** (`green`, `blue`, `cyan`, `amber`, `red`, `purple`, `pink`, `teal`, `slate`) avec coloration optionnelle de la barre de titre par catégorie Jeedom (`widgetCategoryHeader`).
  - Contrat Kiosk TV 10-Foot **Niveau 2 (`getKioskWidgetData`)** : tuile synthèse familiale + modale plein écran lisible à 3 mètres avec confirmation de convocation à la télécommande D-Pad.
- **Sobriété exemplaire pour Jeedom Luna (0 Mo de RAM permanente)** :
  - Architecture **100 % Cron sans démon résident** (`hasOwnDeamon = false`), pause nocturne automatique entre `22h00` et `06h30`, écriture atomique POSIX uniquement lorsque les jetons de session évoluent.

---

## Installation & Configuration

1. Installez le plugin **Alt Vie Sportive (SportEasy)** (`altSportEasy`) et activez-le.
2. Lancez l'installation des **Dépendances** si elles ne sont pas déjà au statut `OK` (environnement virtuel Python isolé dans `resources/venv` utilisant exclusivement des bibliothèques sous licences permissives `requests` et `certifi`).
3. Rendez-vous dans **Plugins -> Organisation -> Alt Vie Sportive (SportEasy)** et cliquez sur **Assistant SportEasy** :
   - **Onglet 1 - Compte SportEasy** : saisissez l'adresse e-mail et le mot de passe de votre compte SportEasy (Parent, Joueur ou Coach). L'assistant découvre automatiquement vos équipes ainsi que celles de tous vos enfants rattachés, crée un équipement par couple `Membre x Équipe` et lance la première synchronisation.
   - **Onglet 2 - Calendrier iCal (`.ics` / `webcal://`)** : collez simplement l'URL `webcal://` ou `https://` du calendrier d'équipe SportEasy pour un suivi en lecture seule sans identifiants.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans vos scénarios Jeedom, appelez chaque commande via la syntaxe standard `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** : utilisables comme **déclencheurs** (ex. `#[Maison][SportEasy - Lucas (Foot U11)][Annulations aujourd'hui]# > 0` ou `#[Maison][SportEasy - Lucas (Foot U11)][Convocations en attente]# > 0`) et dans les conditions **`SI`**.
- **Commandes `action`** : utilisables directement dans un bloc **`ACTION`** (en 1 clic sans option pour `respond_present_next` / `respond_absent_next` / `refresh`, ou via les champs **Titre** `#title#` et **Message** `#message#` pour `respond_attendance` et `acknowledge_message`).

### Disponibilité selon les 2 Modes d'Équipement SportEasy

Chaque équipement SportEasy fonctionne selon l'un des **2 modes de connexion** configurés dans l'Assistant :
1. **Équipement `Membre × Équipe` - Mode Compte SportEasy complet (`connection_mode = account`, recommandé)** :
   - Rattache un membre précis (joueur adulte, coach ou enfant via impersonation parentale `X-IMPERSONATED-ID`) à une équipe.
   - **Active 100 % des commandes ci-dessous** : agenda, annulations, heure de RDV coach vs coup d'envoi, **statut personnel de convocation et réponses interactives (`Présent` / `Absent`)**, **résultats & scores des matchs** et **discussions / messages du coach** avec accusé de lecture.
2. **Équipement `Équipe` - Mode Calendrier iCal (`.ics` / `webcal://`, `connection_mode = ics`)** :
   - Suit l'agenda partagé d'une équipe **en lecture seule sans identifiants** (`Rôle dans l'équipe` = `Calendrier iCal`).
   - Alimente toutes les commandes d'**identité d'équipe**, de **planning Aujourd'hui / Demain / Annulations**, les **détails horaires et lieu du Prochain événement** ainsi que l'action **`Rafraîchir`**.
   - Les commandes privées nécessitant un compte authentifié (convocations personnelles et actions `respond_*`, résultats/scores d'équipe `last_result_*` et messagerie coach `threads_count` / `last_message_*` / `acknowledge_message`) sont **réservées au Mode Compte SportEasy** (signalées par `[Compte uniquement]` dans les tableaux ci-dessous).

#### 1. Identité & Statut Général (`Mode Compte` & `Mode Calendrier iCal`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Rafraîchir** | `refresh` | `action / other` | `[Compte & iCal]` Force une synchronisation immédiate de l'équipement avec SportEasy ou le flux `.ics`. |
| **Compte connecté** | `online` | `info / binary` | `[Compte & iCal]` `1` si la dernière synchronisation a réussi, `0` en cas d'erreur réseau ou de session expirée. |
| **Dernière synchronisation** | `last_sync` | `info / string` | `[Compte & iCal]` Horodatage de la dernière synchronisation réussie (`JJ/MM/AAAA HH:MM`). |
| **Nom du membre** | `member_name` | `info / string` | `[Compte & iCal]` Prénom et nom du joueur / enfant suivi (ou libellé configuré en mode `.ics`). |
| **Nom de l'équipe** | `team_name` | `info / string` | `[Compte & iCal]` Nom de l'équipe SportEasy (ex. `U11 Équipe 1`). |
| **Club** | `club_name` | `info / string` | `[Compte & iCal]` Nom du club sportif. |
| **Sport** | `sport_name` | `info / string` | `[Compte & iCal]` Discipline sportive (ex. `Football`, `Basketball`, `Tennis`). |
| **Rôle dans l'équipe** | `member_role` | `info / string` | `[Compte & iCal]` Rôle du profil (`Joueur`, `Parent`, `Coach`, ou `Calendrier iCal` en mode `.ics`). |
| **Notifications non lues** | `unread_notifications_count` | `info / numeric` | `[Compte uniquement]` Nombre de notifications SportEasy non lues sur le profil (`0` en mode `.ics`). |

#### 2. Planning Aujourd'hui, Demain & Annulations (`Mode Compte` & `Mode Calendrier iCal`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Statut du jour** | `day_status` | `info / string` | `[Compte & iCal]` Synthèse lisible de la journée ou de la prochaine échéance sportive. |
| **Séance ou match aujourd'hui** | `has_event_today` | `info / binary` | `[Compte & iCal]` `1` si au moins un entraînement ou match non annulé a lieu aujourd'hui, `0` sinon. |
| **Nombre d'événements aujourd'hui** | `events_today_count` | `info / numeric` | `[Compte & iCal]` Nombre d'événements sportifs maintenus aujourd'hui. |
| **Heure début aujourd'hui** | `first_event_today_time` | `info / string` | `[Compte & iCal]` Heure de début du premier événement sportif du jour (`HH:MM`, vide si aucun). |
| **Résumé événements du jour** | `today_events_summary` | `info / string` | `[Compte & iCal]` Résumé prêt pour TTS/notification des séances du jour (horaire, RDV, lieu) ou `Aucune séance aujourd'hui`. |
| **Séance ou match demain** | `has_event_tomorrow` | `info / binary` | `[Compte & iCal]` `1` si au moins une séance non annulée a lieu demain (condition idéale à 19h30 pour le rappel du sac de sport). |
| **Nombre d'événements demain** | `events_tomorrow_count` | `info / numeric` | `[Compte & iCal]` Nombre d'événements sportifs maintenus demain. |
| **Heure début demain** | `first_event_tomorrow_time` | `info / string` | `[Compte & iCal]` Heure de début du premier événement sportif de demain (`HH:MM`). |
| **Résumé événements de demain** | `tomorrow_events_summary` | `info / string` | `[Compte & iCal]` Résumé complet des séances ou matchs de demain (`Aucune séance demain` sinon). |
| **Annulations aujourd'hui** | `canceled_today_count` | `info / numeric` | `[Compte & iCal]` Nombre de séances ou matchs annulés aujourd'hui (déclencheur d'alerte immédiate si `> 0`). |
| **Annulations demain** | `canceled_tomorrow_count` | `info / numeric` | `[Compte & iCal]` Nombre de séances ou matchs annulés demain (déclencheur d'alerte anticipée si `> 0`). |
| **Résumé des annulations** | `canceled_summary` | `info / string` | `[Compte & iCal]` Détail des séances annulées aujourd'hui ou demain (`Aucune annulation` sinon). |
| **Planning JSON** | `events_json` | `info / string` | `[Compte & iCal]` Tableau JSON complet des événements à venir sur l'horizon configuré. |

#### 3. Prochain Événement (`Compte & iCal`) & Convocations Interactives (`Compte uniquement`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **ID prochain événement** | `next_event_id` | `info / string` | `[Compte & iCal]` Identifiant unique du prochain événement non annulé (masqué par défaut). |
| **Prochain événement** | `next_event_title` | `info / string` | `[Compte & iCal]` Intitulé du prochain entraînement, match ou tournoi (`Aucun événement` sinon). |
| **Type prochain événement** | `next_event_type` | `info / string` | `[Compte & iCal]` Catégorie de séance (`Entraînement`, `Match`, `Tournoi`...). |
| **Date prochain événement** | `next_event_date` | `info / string` | `[Compte & iCal]` Date lisible en français (ex. `Sam. 14 nov.`). |
| **Heure début prochain événement** | `next_event_start_time` | `info / string` | `[Compte & iCal]` Heure officielle de début / coup d'envoi (`HH:MM`). |
| **Heure RDV prochain événement** | `next_event_meeting_time` | `info / string` | `[Compte & iCal]` Heure de rendez-vous vestiaire/stade fixée par le coach (`HH:MM`, à privilégier pour calculer l'heure de départ du domicile). |
| **Lieu prochain événement** | `next_event_location` | `info / string` | `[Compte & iCal]` Nom et adresse du stade, gymnase ou terrain. |
| **Adversaire prochain événement** | `next_event_opponent` | `info / string` | `[Compte & iCal]` Nom de l'équipe adverse lorsqu'il s'agit d'un match. |
| **Événements à venir** | `upcoming_events_count` | `info / numeric` | `[Compte & iCal]` Nombre total d'événements programmés sur l'horizon (3 à 90 jours, 21 jours par défaut). |
| **Présence prochain événement** | `next_event_attendance` | `info / string` | `[Compte uniquement]` Statut lisible du membre (`Présent`, `À confirmer`, `Absent`, `Liste d'attente`, `Non convoqué`). |
| **Code présence prochain événement** | `next_event_attendance_code` | `info / string` | `[Compte uniquement]` Code normalisé pour conditions `SI` (`present`, `pending`, `absent`, `waitlist`, `not_selected`, `unknown`). |
| **Convocations en attente** | `pending_convocations_count` | `info / numeric` | `[Compte uniquement]` Nombre de convocations nécessitant une réponse du joueur/parent (alerte si `> 0`). |
| **Répondre Présent (Prochain)** | `respond_present_next` | `action / other` | `[Compte uniquement]` Confirme en 1 clic la **présence** du membre sur le prochain événement (`ID prochain événement`). |
| **Répondre Absent (Prochain)** | `respond_absent_next` | `action / other` | `[Compte uniquement]` Signale en 1 clic l'**absence** du membre sur le prochain événement (`ID prochain événement`). |
| **Répondre à une convocation** | `respond_attendance` | `action / message` | `[Compte uniquement]` Répond à un événement ciblé : **`#title#`** = ID SportEasy de l'événement (**laisser vide** pour cibler le prochain événement), **`#message#`** = `present` ou `absent` (accepte aussi `<event_id>:present` dans `#title#`). |

#### 4. Derniers Résultats, Scores & Discussions du Coach (`Mode Compte SportEasy uniquement`)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Dernier match joué** | `last_result_title` | `info / string` | `[Compte uniquement]` Affiche du dernier match terminé (`Aucun résultat récent` sinon). |
| **Dernier score** | `last_result_score` | `info / string` | `[Compte uniquement]` Score final enregistré (ex. `3 - 1`). |
| **Issue du dernier match** | `last_result_outcome` | `info / string` | `[Compte uniquement]` Résultat pour l'équipe (`Victoire`, `Match nul`, `Défaite` ou `Terminé`) - déclencheur idéal de scénario festif sur `== "Victoire"`. |
| **Date du dernier match** | `last_result_date` | `info / string` | `[Compte uniquement]` Date du dernier match joué. |
| **Résultats JSON** | `results_json` | `info / string` | `[Compte uniquement]` Historique JSON des derniers résultats de l'équipe. |
| **Nombre de discussions** | `threads_count` | `info / numeric` | `[Compte uniquement]` Nombre de fils de discussion d'équipe récents. |
| **Messages non lus** | `unread_messages_count` | `info / numeric` | `[Compte uniquement]` Nombre de messages ou annonces du coach non lus (déclencheur de notification si `> 0`). |
| **ID dernier message** | `last_message_id` | `info / string` | `[Compte uniquement]` Identifiant unique de la dernière discussion d'équipe (masqué par défaut). |
| **Sujet dernier message** | `last_message_title` | `info / string` | `[Compte uniquement]` Sujet du dernier fil de discussion d'équipe. |
| **Contenu dernier message** | `last_message_body` | `info / string` | `[Compte uniquement]` Texte du dernier message publié par le coach ou un coéquipier. |
| **Auteur dernier message** | `last_message_author` | `info / string` | `[Compte uniquement]` Nom de l'auteur du dernier message. |
| **Date dernier message** | `last_message_date` | `info / string` | `[Compte uniquement]` Date et heure du dernier message. |
| **Messages JSON** | `messages_json` | `info / string` | `[Compte uniquement]` Tableau JSON des discussions récentes de l'équipe. |
| **Marquer discussion comme lue** | `acknowledge_message` | `action / message` | `[Compte uniquement]` Envoie l'accusé de lecture (`ack`) sur une discussion : **`#message#`** (ou **`#title#`**) = ID du fil de discussion (**laisser vide** pour acquitter automatiquement `ID dernier message`). |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Rappel de Préparation du Sac de Sport la Veille
- **Déclencheur** : 19h30 la veille d'un match ou d'un entraînement confirmé.
- **Action & Synergie** : Annonce vocale à 19h30 la veille d'une convocation et affichage de l'affiche de match sur l'écran familial.
- **Plugins complémentaires associés** :
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) & [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) : rappel vocal pour les enfants.
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : affichage de la convocation sur TV.

### 2. Alerte Annulation Match & Décalage du Chauffage Véhicule
- **Déclencheur** : Notification d'annulation ou terrain impraticable.
- **Action & Synergie** : Notification SMS immédiate aux parents en cas de terrain fermé et annulation du préchauffage de la Tesla.
- **Plugins complémentaires associés** :
  - [Alt Téléphonie, MMS & Portail GSM](https://alt-erre.github.io/jeedom-docs/altCellular/) : envoi de SMS d'alerte immédiat.
  - [Alt Électromobilité & Charge (Tesla)](https://alt-erre.github.io/jeedom-docs/altTesla/) : arrêt du préchauffage habitacle.

### 3. Célébration d'une Victoire aux Couleurs du Club
- **Déclencheur** : Saisie du score et victoire de l'équipe.
- **Action & Synergie** : Illumination festive du salon aux couleurs de l'équipe et jingle de fanfare sur les enceintes après un match gagné.
- **Plugins complémentaires associés** :
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) & [Alt Éclairages & Effets LED (Twinkly)](https://alt-erre.github.io/jeedom-docs/altTwinkly/) : illumination festive personnalisée.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux Conditions Générales d'Utilisation du Jeedom Market (Art. 3.5, 4.3, 4.4 et 4.8) et au Règlement Général sur la Protection des Données (RGPD) :

- **Traitement 100 % local sur votre box Jeedom** :
  - Vos identifiants, cookies de session et liens iCal SportEasy sont stockés exclusivement en local sur votre box Jeedom dans le répertoire `plugins/altSportEasy/data/profiles/` avec des permissions système strictes `0600` (lecture/écriture réservée à l'utilisateur système du serveur web) et protégés contre tout accès HTTP direct par un fichier `.htaccess` (`Require all denied`).
  - Aucune donnée personnelle, sportive ou familiale ne transite par un serveur tiers : la box Jeedom communique directement en HTTPS (`TLS 1.2+`) avec les serveurs officiels `https://api.sporteasy.net`.
- **Protection absolue des secrets (`ps aux` et journaux)** :
  - Les identifiants et jetons ne sont jamais passés en argument de ligne de commande (`ps aux`) ni écrits en clair dans les fichiers de logs Jeedom. Les échanges entre PHP et le worker Python s'effectuent via un fichier temporaire éphémère en RAM (`/tmp/jeedom/altSportEasy/payload_*.json`) verrouillé en `0600` et supprimé immédiatement après exécution (`finally { @unlink(...); }`).
- **Sobriété matérielle & Préservation de la mémoire flash eMMC (Jeedom Luna)** :
  - Les fichiers de profils dans `data/profiles/` sont sauvegardés par **écriture atomique POSIX** (`.tmp` + `fsync` + `rename`) uniquement lorsque les cookies de session évoluent réellement.
  - Les commandes textuelles et volatiles ont l'historisation désactivée par défaut (`isHistorized = 0`) afin de préserver la base MariaDB et la mémoire eMMC.

---

## Mentions légales & Marques déposées

- **Licence** : `"Propriétaire - Tous droits réservés"` - Auteur : **Aurélien Léovant (`alt-erre`)**. L'achat du plugin sur le Jeedom Market confère un droit d'utilisation personnel et non exclusif avec **réinstallations illimitées** sur les propres équipements de l'acheteur.
- **Non-affiliation (Art. L.713-6 CPI)** : Ce plugin est développé de manière indépendante par Aurélien Léovant (`alt-erre`) et n'est ni affilié, ni sponsorisé, ni approuvé par **Jeedom SAS** ou **SportEasy SAS**. La dénomination **SportEasy** est citée uniquement à titre de référence nécessaire pour indiquer la destination et la compatibilité fonctionnelle du plugin.
