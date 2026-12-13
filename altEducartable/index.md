# Alt Vie Scolaire (Educartable) - `altEducartable`

Plugin pour **Jeedom** permettant le suivi complet de la vie scolaire **Educartable / Edumoov** en école **Maternelle** (*TPS, PS, MS, GS*) et **Élémentaire** (*CP, CE1, CE2, CM1, CM2*) : **carnet de liaison & annonces d'école**, **signature électronique des mots**, **cahier de vie & activités de classe**, **cahier de textes & devoirs à faire** (avec case à cocher interactive), et **livrets scolaires (LSU) & attestations**.

> **Mention légale :** Ce plugin est un développement indépendant et n'est ni affilié, ni approuvé, ni soutenu par **Edumoov SAS** ou la plateforme **Educartable**. Les marques citées appartiennent à leurs propriétaires respectifs et ne sont mentionnées qu'à titre de référence nécessaire pour indiquer la destination et la compatibilité du logiciel (Art. L.713-6 du Code de la propriété intellectuelle).

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Suivi dédié de la scolarité en Maternelle et Élémentaire (Educartable / Edumoov)** : couverture intégrale des 4 modules clés (carnet de liaison, cahier de vie, devoirs et livrets scolaires LSU) pour tous les enfants de la famille.
- **Signature électronique des mots en 1 clic (`acknowledge_message`)** : émargement immédiat des communications de l'école directement depuis le widget ou par scénario Jeedom.
- **Cahier de textes avec devoirs interactifs cochables (`toggle_homework`)** : suivi en temps réel des leçons à faire avec possibilité de cocher un devoir fait directement depuis l'interface domotique.
- **Cahier de vie illustré avec galerie photos et bouton « J'aime »** : consultation des activités de classe avec visionneuse Lightbox intégrée sans quitter Jeedom.
- **Livrets scolaires (LSU) & Synthèses d'acquis** : alertes lors de la publication de nouveaux bilans périodiques officiels.
- **Synchronisation respectueuse avec pause nocturne (22h00 – 06h30)** : mise en veille des requêtes la nuit pour préserver les serveurs éducatifs et optimiser les ressources de la box.

---

## Fonctionnalités principales

- **Assistant de Connexion Parent & Découverte Multi-Enfants automatique :**
  - Connexion directe via votre compte parent **Educartable / Edumoov** (`app.educartable.com` / Keycloak OAuth2).
  - Support optionnel de la double authentification **2FA / TOTP**.
  - Découverte automatique de **tous les enfants rattachés au compte parent** (Maternelle et Élémentaire) et création/mise à jour automatique d'un équipement Jeedom par enfant.
  - Renouvellement automatique des jetons OAuth2 tournants (`refresh_token` / `access_token`) dans un profil local isolé (`0600`).
- **Carnet de liaison & Annonces d'école (`messages`) :**
  - Nombre de messages non lus (`unread_messages_count`), nombre de mots à signer (`messages_to_sign_count`), nombre total de messages (`messages_count`).
  - Titre, contenu nettoyé (sans balises HTML), auteur, date, catégorie (*Information*, *Événement*, *Important*, *Rendez-vous*, *Annonce école*) et état de signature du dernier message.
  - **Visualisation directe des pièces jointes (PDF, documents, images)** avec miniatures et visionneuse plein écran (Lightbox) intégrée au widget.
  - **Signature / Accusé de réception en 1 clic (`acknowledge_message`)** directement depuis le widget Dashboard ou par scénario Jeedom.
- **Cahier de vie & Photos de classe (`activities`) :**
  - Nombre total d'activités publiées (`activities_count`) et nombre d'activités non consultées (`activities_unread_count`).
  - Titre, description, enseignant(e) auteur, date et **nombre de photos jointes** (`last_activity_photos_count`) de la dernière activité de classe.
  - **Galerie de miniatures photos et visionneuse plein écran (Lightbox)** directement dans le widget Dashboard.
  - **Action « J'aime » (`like_activity`)** directement depuis le widget Dashboard.
- **Cahier de textes & Devoirs (`tasks` / `lessons`) :**
  - Nombre de devoirs à faire (`homework_todo_count`) et faits (`homework_done_count`) sur l'horizon configuré (par défaut 14 jours).
  - Compteur dédié aux **devoirs pour demain** : total (`homework_tomorrow_count`) et restant à faire (`homework_tomorrow_todo_count`).
  - Résumé du prochain devoir (`next_homework_summary`).
  - **Cochage / Décochage interactif des devoirs (`toggle_homework`)** depuis le widget Dashboard ou via scénario.
- **Livrets scolaires (LSU) & Attestations (`notebooks`) :**
  - Nombre de livrets publiés (`notebooks_count`), nombre de livrets en attente de signature (`notebooks_to_sign_count`) et résumé du dernier livret (`last_notebook_summary`).
- **Pause nocturne intelligente (22h00 – 06h30) :**
  - Suspend automatiquement les synchronisations périodiques la nuit pour ménager les serveurs Edumoov.
- **Widget Custom « Dark Glass » (9 thèmes de couleur) :**
  - Interface moderne à 4 onglets interactifs (*Carnet*, *Vie*, *Devoirs*, *Livrets*), compatible avec les 9 thèmes de la charte graphique `alt-erre` (*Bleu*, *Cyan*, *Vert Émeraude*, *Jaune Ambre*, *Orange*, *Rouge Rubis*, *Violet Améthyste*, *Noir Carbone*, *Blanc Nacre*).

---

## Prérequis, Compatibilités & Environnement de Test

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12).
- **Prérequis compte & système :**
  - Disposer d'un **compte Parent Educartable / Edumoov** actif (`app.educartable.com`) rattaché à une ou plusieurs classes utilisatrices d'Educartable (Maternelle *TPS à GS* et Élémentaire *CP à CM2*).
  - **Python 3** (`>= 3.9`) avec `python3-venv` et accès Internet HTTPS sortant vers les serveurs Edumoov / Educartable.
- **Dépendances Python** installées automatiquement dans un environnement virtuel isolé (`resources/venv`) sous licences permissives :
  - `requests` (Licence **Apache-2.0**)
  - `certifi` (Licence **MPL-2.0**)
  - *(Le worker dispose également d'un mode de repli natif `urllib.request` de la bibliothèque standard Python).*

---

## Guide de démarrage rapide

1. Installez et activez le plugin **Alt Vie Scolaire (Educartable)** dans Jeedom.
2. Lancez l'installation des dépendances si nécessaire.
3. Rendez-vous dans **Plugins → Organisation → Alt Vie Scolaire (Educartable)** puis cliquez sur **Assistant Connexion**.
4. Saisissez l'adresse e-mail et le mot de passe de votre compte parent **Educartable / Edumoov** puis cliquez sur **Se connecter & synchroniser les enfants**.
5. Le plugin crée automatiquement un équipement pour chacun de vos enfants et synchronise immédiatement leur carnet de liaison, leur cahier de vie, leurs devoirs et leurs livrets scolaires.

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans vos scénarios Jeedom, appelez chaque commande via la syntaxe standard `#[Objet][Équipement][Nom de la commande]#` :
- **Commandes `info`** : utilisables comme **déclencheurs** (ex. `#[Maison][Emma][Messages carnet à signer]# > 0` ou `#[Maison][Léo][Devoirs pour demain (À faire)]#`) et dans les conditions **`SI`**.
- **Commandes `action`** : utilisables dans les blocs **`ACTION`** (sans paramètre pour `other`, ou via les champs **Titre** `#title#` et **Message** `#message#` pour les actions interactives de sous-type `message`).

### Équipement Élève Educartable (École Maternelle & École Élémentaire)

L'assistant de connexion Parent crée automatiquement **un équipement Jeedom par enfant** disposant de l'ensemble des 41 commandes ci-dessous, dont l'usage s'adapte naturellement au cycle scolaire (`#[Objet][Élève][Niveau]#`) :
- **Profil École Maternelle (*TPS, PS, MS, GS*)** : alimente principalement au quotidien le **Carnet de liaison** (mots de l'école et émargement parental `Signer / Marquer message lu`), le **Cahier de vie & Photos de classe** (activités illustrées et réaction `Aimer une activité (Cahier de vie)`) ainsi que les **Carnets de suivi des apprentissages / Synthèses d'acquis** (`Livrets scolaires *`). Les commandes du **Cahier de textes / Devoirs** existent sur l'équipement mais leurs compteurs restent à `0` (`Aucun devoir à venir`) tant que la classe n'utilise pas le module devoirs.
- **Profil École Élémentaire (*CP, CE1, CE2, CM1, CM2*)** : exploite l'intégralité des **4 modules simultanément** : **Carnet de liaison**, **Cahier de vie**, **Cahier de textes & Devoirs interactifs** (`Devoirs à faire`, `Devoirs pour demain (À faire)`, `Prochain devoir`, `Basculer état devoir`) et **Livrets Scolaires Uniques (LSU) & Attestations** (`Livrets scolaires à signer`, `Dernier livret scolaire`).

#### 1. Identité de l'Élève, Synchronisation & Notifications

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Rafraîchir** | `refresh` | `action / other` | Force une synchronisation immédiate du dossier scolaire de l'enfant avec Educartable / Edumoov. |
| **En ligne** | `online` | `info / binary` | État de la dernière synchronisation (`1` = connecté, `0` = erreur d'authentification ou panne réseau persistante). |
| **Dernière synchronisation** | `last_sync` | `info / string` | Date et heure de la dernière mise à jour réussie. |
| **Nom de l'élève** | `student_name` | `info / string` | Prénom et nom de l'enfant rattaché à l'équipement. |
| **Niveau** | `grade_name` | `info / string` | Niveau scolaire de l'enfant (ex. `Moyenne Section (MS)`, `Grande Section (GS)`, `CP`, `CM2`). |
| **Classe** | `class_name` | `info / string` | Nom de la classe attribuée dans l'école. |
| **Enseignant(e)** | `teacher_name` | `info / string` | Nom de l'enseignant(e) ou des enseignants de la classe. |
| **Notifications non lues** | `unread_notifications_count` | `info / numeric` | Nombre de notifications Educartable non lues sur le compte parent (historisé par défaut). |

#### 2. Carnet de Liaison & Annonces d'École (Maternelle & Élémentaire)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Messages carnet total** | `messages_count` | `info / numeric` | Nombre total de mots présents dans le carnet de liaison. |
| **Messages carnet non lus** | `unread_messages_count` | `info / numeric` | Nombre de mots du carnet non encore lus / émargés (historisé par défaut). |
| **Messages carnet à signer** | `messages_to_sign_count` | `info / numeric` | Nombre de mots en attente de signature parentale électronique (déclencheur d'alerte lumineuse ou push si `> 0`). |
| **Dernier message ID** | `last_message_id` | `info / string` | Identifiant unique du dernier mot du carnet (masqué par défaut ; déclencheur sans doublon ou paramètre pour `acknowledge_message`). |
| **Dernier message titre** | `last_message_title` | `info / string` | Titre du dernier mot publié dans le carnet de liaison. |
| **Dernier message contenu** | `last_message_body` | `info / string` | Texte nettoyé (sans balises HTML) du dernier mot du carnet. |
| **Dernier message auteur** | `last_message_author` | `info / string` | Enseignant(e) ou direction auteur du dernier mot. |
| **Dernier message date** | `last_message_date` | `info / string` | Date de publication du dernier mot. |
| **Dernier message catégorie** | `last_message_category` | `info / string` | Catégorie du mot (*Information*, *Événement*, *Important*, *Rendez-vous*, *Annonce école*...). |
| **Dernier message signé** | `last_message_signed` | `info / binary` | `1` si le dernier mot est déjà signé par la famille, `0` s'il reste à signer. |
| **Messages carnet (JSON)** | `messages_json` | `info / string` | Tableau JSON complet des messages récents et de leurs pièces jointes. |
| **Signer / Marquer message lu** | `acknowledge_message` | `action / message` | Émarge un mot du carnet : **`#title#`** = ID du message (**laisser vide** pour cibler automatiquement le dernier mot `Dernier message ID`), **`#message#`** = `sign` (par défaut si vide : signe électroniquement le mot) ou `read` (marque uniquement comme lu). |

#### 3. Cahier de Vie & Photos de Classe (Maternelle & Élémentaire)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Activités cahier de vie total** | `activities_count` | `info / numeric` | Nombre total d'activités publiées dans le cahier de vie (historisé par défaut). |
| **Activités cahier de vie non lues** | `activities_unread_count` | `info / numeric` | Nombre de nouvelles publications du cahier de vie non encore consultées (déclencheur de notification si `> 0`). |
| **Dernière activité ID** | `last_activity_id` | `info / string` | Identifiant unique de la dernière activité publiée (masqué par défaut ; déclencheur exact de nouvelle publication). |
| **Dernière activité titre** | `last_activity_title` | `info / string` | Titre de la dernière activité de classe. |
| **Dernière activité contenu** | `last_activity_body` | `info / string` | Récit textuel de la dernière activité du cahier de vie. |
| **Dernière activité auteur** | `last_activity_author` | `info / string` | Nom de l'enseignant(e) auteur de la publication. |
| **Dernière activité date** | `last_activity_date` | `info / string` | Date de l'activité de classe. |
| **Dernière activité nombre de photos** | `last_activity_photos_count` | `info / numeric` | Nombre de photographies jointes à la dernière activité du cahier de vie. |
| **Activités cahier de vie (JSON)** | `activities_json` | `info / string` | Tableau JSON détaillé des activités et miniatures photos du cahier de vie. |
| **Aimer une activité (Cahier de vie)** | `like_activity` | `action / message` | Envoie un « J'aime » et marque l'activité comme consultée : **`#title#`** (ou **`#message#`**) = ID de l'activité (**laisser vide** pour cibler automatiquement la dernière activité `Dernière activité ID`). |

#### 4. Cahier de Textes & Devoirs Interactifs (Élémentaire CP à CM2)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Devoirs à faire** | `homework_todo_count` | `info / numeric` | Nombre total de leçons/devoirs restant à faire sur l'horizon configuré (déblocage temps d'écran quand `== 0`). |
| **Devoirs faits** | `homework_done_count` | `info / numeric` | Nombre de devoirs déjà cochés comme terminés. |
| **Devoirs pour demain (Total)** | `homework_tomorrow_count` | `info / numeric` | Nombre total de devoirs donnés pour le lendemain (faits + à faire). |
| **Devoirs pour demain (À faire)** | `homework_tomorrow_todo_count` | `info / numeric` | Nombre de devoirs restant à faire pour demain (idéal pour un rappel vocal au goûter si `> 0`). |
| **Prochain devoir** | `next_homework_summary` | `info / string` | Résumé du prochain devoir non fait (matière, date et énoncé) ou `Aucun devoir à venir`. |
| **Devoirs (JSON)** | `homeworks_json` | `info / string` | Liste JSON complète des devoirs sur l'horizon (incluant les identifiants `id` pour `toggle_homework`). |
| **Basculer état devoir** | `toggle_homework` | `action / message` | Coche ou décoche un devoir sur Educartable : **`#title#`** = ID du devoir (`homework_id` ou `task_id:recipient_id`), **`#message#`** = `1` (par défaut si vide : *Fait*) ou `0` (`false`, `non`, `todo` : *À faire*). |

#### 5. Livrets Scolaires (LSU), Bilans Périodiques & Attestations (Maternelle & Élémentaire)

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :--- | :--- |
| **Livrets scolaires publiés** | `notebooks_count` | `info / numeric` | Nombre total de livrets scolaires (LSU en élémentaire, synthèses d'acquis en maternelle) et attestations publiés. |
| **Livrets scolaires à signer** | `notebooks_to_sign_count` | `info / numeric` | Nombre de livrets officiels en attente de visa / signature parentale (alerte si `> 0`). |
| **Dernier livret scolaire** | `last_notebook_summary` | `info / string` | Intitulé, période et statut de signature du dernier livret publié (`Aucun livret publié` sinon). |
| **Livrets scolaires (JSON)** | `notebooks_json` | `info / string` | Tableau JSON complet des livrets scolaires et attestations disponibles. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Briefing du Soir & Devoirs à Faire sur Écran Familial
- **Déclencheur** : Retour de l'école (16h30 ou déverrouillage de porte).
- **Action & Synergie** : Synthèse vocale au goûter des leçons du lendemain et affichage de la liste sur le tableau de bord du salon.
- **Plugins complémentaires associés** :
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : affichage de la fiche devoirs sur TV.
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) & [Alt Multiroom Audio (Sonos)](https://alt-erre.github.io/jeedom-docs/altSonos/) : rappel vocal pour les enfants.
  - [Alt Serrure & Accès (Nuki)](https://alt-erre.github.io/jeedom-docs/altNuki/) : déclencheur au retour de l'école.

### 2. Règle « Devoirs Terminés = Temps d'Écran Débloqué »
- **Déclencheur** : Tous les devoirs du cahier de texte sont cochés comme terminés.
- **Action & Synergie** : Déblocage automatique de la Nintendo Switch dès que tous les devoirs sont cochés comme réalisés.
- **Plugins complémentaires associés** :
  - [Alt Contrôle Parental (Nintendo Switch)](https://alt-erre.github.io/jeedom-docs/altSwitch/) : déverrouillage de la session de jeu.
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : transition d'ambiance bureau vers détente.

### 3. Témoin Lumineux pour Mot Enseignant Non Signé
- **Déclencheur** : Publication d'un nouveau mot par l'enseignant non encore signé.
- **Action & Synergie** : Allumage discret d'une veilleuse ambrée jusqu'à signature du cahier de liaison.
- **Plugins complémentaires associés** :
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : indicateur visuel discret.
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : badge d'alerte persistant.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux bonnes pratiques de sécurité et au RGPD (les données scolaires d'enfants mineurs constituant des données personnelles sensibles) :

1. **Traitement 100 % local entre votre box Jeedom et les serveurs Edumoov / Educartable :**
   - Vos identifiants et les données scolaires de vos enfants transitent exclusivement en HTTPS/TLS entre votre installation Jeedom et les serveurs officiels d'Edumoov (`accounts.edumoov.com` et `www.edumoov.com`). Aucun serveur tiers n'est impliqué.
2. **Zéro secret en ligne de commande (`ps aux`) :**
   - Aucun mot de passe, code 2FA/TOTP ni jeton OAuth2 (`access_token` / `refresh_token`) n'est jamais passé en argument de ligne de commande lors de l'appel au worker Python. Toutes les données d'échange transitent par un fichier temporaire dans `jeedom::getTmpFolder('altEducartable')` créé avec les permissions `0600` et supprimé immédiatement après exécution (`@unlink`).
3. **Isolation et verrouillage des profils (`0600` & `.htaccess`) :**
   - Les profils de session (`data/profiles/eq_<id>.json`) sont stockés avec des permissions système strictes `0600` (lecture/écriture réservée à l'utilisateur système du serveur web) et protégés contre tout accès HTTP direct par des fichiers `.htaccess` (`Require all denied`).
   - La suppression d'un équipement dans Jeedom entraîne la suppression immédiate de son fichier de profil local (`preRemove()`).

---

## Licence & Support

- **Auteur :** Aurélien Léovant (`alt-erre`)
- **Licence :** Propriétaire - Tous droits réservés (avec réinstallations illimitées sur les propres équipements de l'acheteur conformément aux CGU du Jeedom Market).
- **Documentation & Support :** [https://github.com/alt-erre/jeedom-docs](https://github.com/alt-erre/jeedom-docs)
