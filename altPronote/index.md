# Plugin Jeedom - Alt Vie Scolaire (Pronote) (`altPronote`)

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés  
**Catégorie :** Organisation / Vie Scolaire, Emploi du Temps & Cahier de Textes  

---

## Présentation

Le plugin **Alt Vie Scolaire (Pronote)** (`altPronote`) permet d'intégrer le suivi complet de la scolarité **PRONOTE** (collèges, lycées et établissements d'enseignement supérieur) directement dans **Jeedom**, aussi bien pour les **comptes Élève** que pour les **comptes Parent (mono ou multi-enfants)**.

Grâce à son **Assistant d'Appairage par QR Code Mobile**, le plugin est **compatible avec 100 % des établissements et portails académiques (ÉduConnect, MonBureauNumérique, Île-de-France, e-lyco, ENT régionaux, double authentification 2FA)** : une fois le QR Code généré dans PRONOTE avec un code PIN temporaire à 4 chiffres, Jeedom négocie un **jeton mobile rotatif (`token_login`)** qui se renouvelle automatiquement et de manière chiffrée à chaque synchronisation.

---
### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Appairage universel en 1 clic par QR Code Mobile à jeton rotatif** : scan ou copier-coller de capture d'écran du QR Code mobile PRONOTE avec code PIN à 4 chiffres, compatible avec **100 % des ENT et portails académiques (ÉduConnect, ENT régionaux, 2FA)** sans jamais stocker d'identifiants de connexion sensibles.
- **Gestion Parent multi-enfants & Élève** : bascule transparente et centralisation de la scolarité de tous vos enfants au sein d'une interface unifiée.
- **Cahier de textes interactif avec synchronisation bidirectionnelle** : devoirs cochables directement depuis le widget Jeedom avec mise à jour immédiate et synchrone sur les serveurs PRONOTE de l'établissement.
- **Calcul automatique du réveil matinal dynamique** : détection en temps réel des cours annulés ou reportés et recalcul immédiat de l'heure du premier cours (`HHMM`), prêt à être injecté dans les scénarios de réveil domotique (`time_op`).
- **Suivi pédagogique complet** : notes avec coefficients, moyennes générale et de classe, retards, absences, punitions, menus de cantine et actualités.
- **Protection de la mémoire flash eMMC sur Jeedom Luna** : stockage des emplois du temps et devoirs en mémoire vive `tmpfs`, évitant toute écriture répétitive sur le disque flash.

---

## Prérequis, Compatibilités & Environnement de Test

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis compte PRONOTE :**
  - Disposer d'un accès **PRONOTE Élève ou Parent** actif (collège, lycée ou enseignement supérieur).
  - Générer une seule fois un **QR Code d'application mobile** depuis l'interface Web PRONOTE ou l'application mobile PRONOTE (ce qui permet de fonctionner avec **tous les ENT et ÉduConnect** sans saisir d'identifiants académiques dans Jeedom).

---

## Fonctionnalités Clés

1. **Emploi du Temps Temps Réel & Réveil Intelligent Domotique** :
   - Récupération automatique des cours d'**aujourd'hui**, de **demain** et du **prochain jour de cours effectif** (horaires, matière, professeur, salle de classe, code couleur).
   - **Commandes dédiées aux scénarios de réveil Jeedom** :
     - `Heure 1er cours aujourd'hui` (`08:00`) et `Heure 1er cours aujourd'hui (HHMM)` (`800` - directement utilisable avec `time_op(#[Objet][Élève][Heure 1er cours aujourd'hui (HHMM)]#, -60)` dans un scénario Jeedom).
     - `Heure fin des cours aujourd'hui` / `(HHMM)` et `Heure 1er cours demain` / `(HHMM)` + `Heure fin des cours demain`.
   - **Détection automatique des cours annulés et professeurs absents** :
     - Recalcule automatiquement l'heure réelle du premier et du dernier cours de la journée lorsqu'un cours en début ou en fin de journée est annulé.
     - Commandes `Cours annulés aujourd'hui`, `Cours annulés demain` et `Résumé des cours annulés` pour déclencher des notifications instantanées.

2. **Cahier de Textes & Devoirs Interactifs** :
   - Liste des devoirs à faire sur un horizon configurable (`7`, `14`, `21` ou `30` jours).
   - Compteurs dédiés : `Devoirs restants à faire`, `Devoirs faits`, `Devoirs non faits pour demain`, `Total devoirs pour demain` et `Prochain devoir à faire`.
   - **Cochage / Décochage interactif depuis le Widget Jeedom** : cliquez directement sur la case à cocher d'un devoir dans le widget Dashboard pour le marquer comme *Fait* ou *Non fait* sur PRONOTE.

3. **Notes, Moyennes & Évaluations par Compétences** :
   - **Moyenne générale de l'élève** (`/20`) et **moyenne générale de la classe** (`/20`) sur la période en cours (*Trimestre* ou *Semestre*).
   - **Détection de nouvelle note** : commandes `Dernière note reçue` (ex. `16,5/20 en Mathématiques (Coef. 2)`), `Matière dernière note`, `Valeur dernière note` et `Date dernière note` pour envoyer une notification dès la publication d'une note.
   - Détail complet des **moyennes par matière** et des **évaluations par compétences**.

4. **Vie Scolaire, Assiduité, Menus de Cantine & Informations** :
   - Suivi des **absences** (`Nombre d'absences`, `Absences non justifiées`, `Dernière absence`), des **retards** (`Nombre de retards`, `Dernier retard`) et des **punitions / observations** (`Nombre de punitions`, `Dernière punition`).
   - **Menus de la cantine** du jour (`Menu cantine aujourd'hui`) et du lendemain (`Menu cantine demain`).
   - **Informations & Sondages** de l'établissement (`Informations non lues`, `Dernière information établissement`).

5. **Widget Personnalisé « Dark Glass » (`alt-erre`) Dashboard & Mobile** :
   - Architecture unifiée **Dark Glass** supportant **9 thèmes de couleur** (*Noir / Dark Glass*, *Blanc / Light Glass*, *Bleu Profond*, *Cyan / Turquoise*, *Vert Émeraude*, *Ambre / Or*, *Orange / Cuivré*, *Rouge / Carmin*, *Violet / Améthyste*).
   - Carte d'état supérieure avec statut temps réel de la journée (*En cours*, *Avant les cours*, *Intercours*, *Journée terminée*, *Repos*), salle actuelle/prochaine et horaire du premier cours du lendemain.
   - Bandeau de 4 compteurs rapides et **5 onglets interactifs** (*Aujourd'hui*, *Demain*, *Devoirs*, *Notes*, *Vie / Menu*).

---

## Appairage Rapide par QR Code Mobile PRONOTE

1. Connectez-vous à votre espace PRONOTE habituel (Web ou application mobile) avec votre compte **Élève** ou **Parent**.
2. Cliquez sur l'icône **QR Code** en haut à droite (ou dans *Mon compte → Générer un QR Code*) et définissez un **code PIN temporaire à 4 chiffres** (ex. `1234`).
3. Dans Jeedom (*Plugins → Organisation → Alt Vie Scolaire (Pronote)*), cliquez sur **Assistant QR Code & Compte**.
4. **Faites une capture d'écran du QR Code PRONOTE** et collez-la directement avec **`Cmd+V` / `Ctrl+V`** dans l'assistant (ou sélectionnez le fichier image `.png`/`.jpg`), saisissez le code PIN à 4 chiffres et cliquez sur **Appairer le QR Code & Synchroniser l'élève**.
   > **Note importante (iPhone / Android) :** Ne scannez pas le QR Code avec l'appareil photo de votre téléphone pour cliquer sur *« Ouvrir dans Safari »* : l'appareil photo n'ouvre que l'URL Web sans le jeton JSON interne et redirige vers la page SAML2 d'ÉduConnect (`educonnect.education.gouv.fr/idp/profile/SAML2/POST/SSO`). Utilisez directement une capture d'écran de l'image du QR Code dans Jeedom.
5. Vous pouvez à tout moment exporter une sauvegarde `.json` de votre profil de jeton depuis la fiche de l'équipement.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans vos scénarios Jeedom, appelez chaque commande via la syntaxe standard `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** : utilisables comme **déclencheurs** d'événements (ex. changement de `Nombre de notes`, `Cours annulés aujourd'hui` ou `Devoirs restants à faire`) ou dans des conditions **`SI`** / blocs **`A`** (ex. `time_op(#[Maison][Lucas][Heure 1er cours aujourd'hui (HHMM)]#, -60)`).
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** (sans argument pour `other`, ou via les champs **Titre** `#title#` et **Message** `#message#` pour le sous-type `message`).

> *Note : Certaines commandes techniques ou JSON (`isVisible = 0` par défaut sur la tuile) restent intégralement accessibles dans le sélecteur de commandes des scénarios Jeedom.*

### Équipement Élève PRONOTE (Collège, Lycée & Enseignement Supérieur)

Que l'appairage QR Code soit effectué avec un **compte Élève** ou un **compte Parent (mono ou multi-enfants)**, chaque équipement Jeedom représente **un élève suivi** et expose les 55 commandes ci-dessous.

#### 1. Actions & Synchronisation

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Rafraîchir** | `refresh` | `action / other` | Force une synchronisation immédiate de l'élève avec le serveur PRONOTE de l'établissement (utile par ex. à `06:45` juste avant le calcul du réveil matinal). |
| **Cocher / Décocher devoir** | `toggle_homework` | `action / message` | Coche ou décoche un devoir du cahier de textes sur PRONOTE : **`#title#`** = identifiant PRONOTE du devoir (`id` présent dans `Devoirs à venir (JSON)`), **`#message#`** = `1` pour marquer *Fait* (par défaut si omis) ou `0` pour *Non fait*. |

#### 2. Identité de l'Élève & Statut de Connexion

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Statut connexion** | `online` | `info / binary` | `1` si la dernière synchronisation PRONOTE a réussi, `0` en cas d'erreur réseau ou de jeton à réappairer. |
| **Nom de l'élève** | `student_name` | `info / string` | Prénom et nom de l'élève suivi (ou de l'enfant sélectionné sur un compte Parent). |
| **Classe** | `class_name` | `info / string` | Classe de l'élève (ex. `4ème B`, `1ère Générale 2`). |
| **Établissement** | `establishment` | `info / string` | Nom de l'établissement scolaire rattaché. |
| **Période active** | `period_name` | `info / string` | Période d'évaluation en cours (ex. `Trimestre 2`, `Semestre 1`). |
| **Dernière synchronisation** | `last_sync` | `info / string` | Date et heure de la dernière synchronisation réussie (`JJ/MM/AAAA HH:MM`). |

#### 3. Emploi du Temps (Jour & Lendemain), Réveil Dynamique & Cours Annulés

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Statut de la journée** | `day_status` | `info / string` | État lisible de la journée scolaire (*Avant les cours*, *En cours*, *Intercours*, *Journée terminée*, *Pas de cours*). |
| **Code statut journée** | `day_status_code` | `info / string` | Code technique stable pour conditions `SI` (`before_school`, `in_lesson`, `break`, `after_school`, `no_school`). |
| **Cours actuel ou prochain** | `current_or_next_lesson` | `info / string` | Matière du cours actuellement suivi ou du prochain cours de la journée (`Aucun cours` une fois la journée finie). |
| **Salle actuelle ou prochaine** | `current_or_next_room` | `info / string` | Salle de classe du cours actuel ou prochain. |
| **Horaire cours actuel ou prochain** | `current_or_next_time` | `info / string` | Horaire du cours actuel ou prochain (`HH:MM` ou plage horaire). |
| **Heure 1er cours aujourd'hui** | `first_lesson_today` | `info / string` | Heure réelle du 1er cours maintenu aujourd'hui (`HH:MM` ou `Aucun`), recalculée automatiquement si le cours de 1ère heure est annulé. |
| **Heure 1er cours aujourd'hui (HHMM)** | `first_lesson_today_num` | `info / numeric` | Horaire entier `HHMM` du 1er cours maintenu du jour (ex. `800` pour 08h00, `900` si le cours de 8h est annulé, `-1` sans cours) - directement compatible avec `time_op(..., -60)` dans un bloc `A`. |
| **Heure fin des cours aujourd'hui** | `last_lesson_today` | `info / string` | Heure réelle de fin du dernier cours maintenu aujourd'hui (`HH:MM` ou `Aucun`). |
| **Heure fin des cours aujourd'hui (HHMM)** | `last_lesson_today_num` | `info / numeric` | Horaire entier `HHMM` de sortie des cours aujourd'hui (ex. `1630`, ou `-1` sans cours) - utile pour anticiper le chauffage ou le goûter. |
| **Heure 1er cours demain** | `first_lesson_tomorrow` | `info / string` | Heure réelle du 1er cours maintenu demain (`HH:MM` ou `Aucun`). |
| **Heure 1er cours demain (HHMM)** | `first_lesson_tomorrow_num` | `info / numeric` | Horaire entier `HHMM` du 1er cours maintenu demain (`-1` si repos demain) - idéal le soir à 20h30 pour programmer le réveil du lendemain. |
| **Heure fin des cours demain** | `last_lesson_tomorrow` | `info / string` | Heure réelle de fin des cours demain (`HH:MM` ou `Aucun`). |
| **Heure fin des cours demain (HHMM)** | `last_lesson_tomorrow_num` | `info / numeric` | Horaire entier `HHMM` de fin des cours demain (`-1` si repos demain). |
| **Cours annulés aujourd'hui** | `canceled_today_count` | `info / numeric` | Nombre de cours annulés / professeurs absents aujourd'hui (déclencheur d'alerte si `> 0`). |
| **Cours annulés demain** | `canceled_tomorrow_count` | `info / numeric` | Nombre de cours annulés / professeurs absents demain (déclencheur d'alerte dès la veille si `> 0`). |
| **Résumé des cours annulés** | `canceled_summary` | `info / string` | Texte détaillant les cours annulés (jour, horaire, matière et statut) prêt pour notification push/TTS (`Aucun cours annulé` sinon). |
| **Emploi du temps aujourd'hui (JSON)** | `timetable_today_json` | `info / string` | Liste JSON complète des cours du jour (`start`, `end`, `subject`, `teacher`, `classroom`, `canceled`, `status`). |
| **Emploi du temps demain (JSON)** | `timetable_tomorrow_json` | `info / string` | Liste JSON complète des cours du prochain jour. |

#### 4. Cahier de Textes & Devoirs à Faire

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Devoirs restants à faire** | `homework_todo_count` | `info / numeric` | Nombre total de devoirs non cochés sur l'horizon configuré (ex. condition `== 0` pour autoriser le temps de jeu console). |
| **Devoirs faits** | `homework_done_count` | `info / numeric` | Nombre de devoirs marqués comme terminés sur l'horizon configuré. |
| **Devoirs non faits pour demain** | `homework_tomorrow_todo_count` | `info / numeric` | Nombre de devoirs restant à faire spécifiquement pour le lendemain (idéal en rappel vocal à 18h00 si `> 0`). |
| **Total devoirs pour demain** | `homework_tomorrow_count` | `info / numeric` | Nombre total de devoirs prévus pour le lendemain (faits + non faits). |
| **Prochain devoir à faire** | `next_homework_summary` | `info / string` | Résumé lisible du prochain devoir non fait (matière, échéance et consigne) ou `Aucun devoir à faire`. |
| **Devoirs à venir (JSON)** | `homework_json` | `info / string` | Tableau JSON complet des devoirs (`id`, `date`, `subject`, `description`, `done`). |

#### 5. Notes, Moyennes & Évaluations par Compétences

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Moyenne générale élève** | `overall_average` | `info / numeric` | Moyenne générale actuelle de l'élève sur la période active (unité `/20`). |
| **Moyenne générale classe** | `class_average` | `info / numeric` | Moyenne générale du groupe/classe sur la période active (unité `/20`). |
| **Nombre de notes** | `grades_count` | `info / numeric` | Nombre de notes publiées sur la période (déclencheur fiable d'arrivée d'une nouvelle note). |
| **Dernière note reçue** | `last_grade_formatted` | `info / string` | Libellé complet prêt à notifier (ex. `16,5/20 en Mathématiques (Coef. 2)` ou `Aucune note`). |
| **Matière dernière note** | `last_grade_subject` | `info / string` | Intitulé de la matière de la dernière note publiée. |
| **Valeur dernière note** | `last_grade_value` | `info / string` | Valeur brute de la dernière note obtenue (ex. `16,5` ou `Absent`). |
| **Date dernière note** | `last_grade_date` | `info / string` | Date de l'évaluation associée à la dernière note. |
| **Nombre d'évaluations compétences** | `evaluations_count` | `info / numeric` | Nombre d'évaluations par compétences enregistrées sur la période. |
| **Dernière évaluation compétences** | `last_evaluation_summary` | `info / string` | Synthèse de la dernière évaluation par compétences (`Aucune évaluation` sinon). |
| **Moyennes par matière (JSON)** | `averages_json` | `info / string` | Tableau JSON des moyennes élève et classe matière par matière. |
| **Dernières notes (JSON)** | `grades_json` | `info / string` | Tableau JSON des dernières notes détaillées (`subject`, `grade`, `out_of`, `coefficient`, `comment`, `date`). |

#### 6. Vie Scolaire (Absences, Retards, Punitions), Menus de Cantine & Informations / Sondages

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Nombre d'absences** | `absences_count` | `info / numeric` | Nombre total d'absences enregistrées sur la période active. |
| **Absences non justifiées** | `unjustified_absences_count` | `info / numeric` | Nombre d'absences restant à justifier auprès de la vie scolaire (alerte parentale si `> 0`). |
| **Dernière absence** | `last_absence_summary` | `info / string` | Résumé de la dernière absence (dates, durée, justification et motif) ou `Aucune absence`. |
| **Nombre de retards** | `delays_count` | `info / numeric` | Nombre total de retards enregistrés sur la période active. |
| **Dernier retard** | `last_delay_summary` | `info / string` | Détail du dernier retard (date, créneau et motif) ou `Aucun retard`. |
| **Nombre de punitions** | `punishments_count` | `info / numeric` | Nombre de punitions / retenues enregistrées sur la période (déclencheur d'alerte parentale). |
| **Dernière punition** | `last_punishment_summary` | `info / string` | Motif et nature de la dernière punition (`Aucune punition` sinon). |
| **Menu cantine aujourd'hui** | `menu_today` | `info / string` | Menu complet de la demi-pension du jour (`Non communiqué` si non renseigné par l'établissement). |
| **Menu cantine demain** | `menu_tomorrow` | `info / string` | Menu complet de la demi-pension du lendemain. |
| **Informations non lues** | `informations_unread_count` | `info / numeric` | Nombre d'informations, communications ou sondages établissement non lus (`> 0`). |
| **Dernière information établissement** | `last_information_title` | `info / string` | Sujet de la dernière information ou du dernier sondage publié par l'établissement (`Aucune information` sinon). |
| **Vie scolaire détaillée (JSON)** | `school_life_json` | `info / string` | Charge utile JSON complète de la vie scolaire (absences, retards, punitions, menus, informations). |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Réveil Intelligent Adapté à l'Emploi du Temps du Jour
- **Déclencheur** : Détection d'un premier cours annulé le matin.
- **Action & Synergie** : Décalage automatique de l'heure du réveil matinal en cas de premier cours annulé ou d'absence d'enseignant.
- **Plugins complémentaires associés** :
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) : ajustement automatique du réveil matinal.
  - [Alt Café & Home Connect (Siemens)](https://alt-erre.github.io/jeedom-docs/altSiemens/) : décalage du préchauffage café.
  - [Alt Transports & Mobilités Urbaines](https://alt-erre.github.io/jeedom-docs/altTransit/) : calcul du bus adapté au nouvel horaire.

### 2. Récompense & Déblocage Console sur Réussite Scolaire
- **Déclencheur** : Remontée d'une très bonne note (supérieure à 16/20).
- **Action & Synergie** : Attribution de 30 minutes de temps de jeu sur la PlayStation ou la Xbox lors de la publication d'une très bonne note.
- **Plugins complémentaires associés** :
  - [Alt Contrôle Parental (PlayStation)](https://alt-erre.github.io/jeedom-docs/altPlaystation/) & [Alt Contrôle Parental (Xbox)](https://alt-erre.github.io/jeedom-docs/altXbox/) : crédit de temps de jeu bonus.
  - [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) : jingle sonore festif de félicitations.

### 3. Tableau d'Affichage Scolaire Familial sur Téléviseur Kiosk
- **Déclencheur** : Consultation du kiosk du salon au retour de l'école.
- **Action & Synergie** : Consultation centralisée des devoirs, notes et menus de cantine depuis le salon.
- **Plugins complémentaires associés** :
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : vue scolaire dédiée 10-Foot UI.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 3.5, 4.3 et 4.8) :

- **Communication directe entre votre box Jeedom et le serveur PRONOTE de votre établissement** : Toutes les requêtes s'effectuent directement en HTTPS chiffré (AES/RSA selon le protocole PRONOTE) entre votre installation Jeedom et le serveur PRONOTE de l'établissement scolaire, sans jamais transiter par un serveur tiers.
- **Protection absolue des jetons et secrets (Art. 4.3 - Zéro secret dans `ps aux` ni dans les logs)** :
  - Le code PIN temporaire à 4 chiffres du QR Code n'est utilisé qu'une seule fois lors de l'appairage initial et n'est jamais stocké.
  - Le jeton mobile rotatif (`token`) généré par PRONOTE ainsi que tout mot de passe éventuel sont stockés exclusivement en local dans `data/profiles/eq_<id>.json` avec des permissions système strictes **`chmod 0600`** et un fichier **`.htaccess` (`Require all denied`)** interdisant tout accès HTTP direct.
  - Les échanges entre le moteur PHP Jeedom et le worker Python isolé (`resources/venv`) passent exclusivement par un fichier JSON temporaire dans `jeedom::getTmpFolder('altPronote')` verrouillé en `0600` et supprimé immédiatement après lecture (`@unlink`). Aucun jeton, mot de passe ou clé API n'apparaît jamais dans la liste des processus (`ps aux`) ni dans les journaux d'événements Jeedom.
  - Toutes les données et fichiers de profils sont intégralement supprimés lors de la suppression de l'équipement ou de la désinstallation du plugin.
- **Prévention des blocages d'adresse IP (Rate-Limiting Index Éducation)** :
  - Le plugin utilise une planification Cron raisonnée (30 minutes par défaut) assortie d'une **pause nocturne automatique (22h00 – 06h00)** afin de ne pas solliciter inutilement les serveurs scolaires la nuit et d'éviter tout bannissement temporaire d'adresse IP.

---

## Auteur & Licence

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Copyright** : © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Index Éducation SAS / PRONOTE).
- **Licence** : Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.
