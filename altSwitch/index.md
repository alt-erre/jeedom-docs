# Plugin Jeedom - Alt Contrôle Parental (Nintendo Switch) (`altSwitch`)

**Auteur :** Aurélien Léovant (`alt-erre`)  
**Licence :** Propriétaire - Tous droits réservés  
**Catégorie :** Multimédia / Jeux Vidéo & Contrôle Parental  

---

## Présentation

Le plugin **Alt Contrôle Parental (Nintendo Switch)** (`altSwitch`) permet d'intégrer et de piloter le **Contrôle Parental officiel Nintendo Switch** directement dans **Jeedom** pour l'ensemble de la gamme de consoles **Nintendo Switch** :
- **Nintendo Switch** *(V1 & V2)*
- **Nintendo Switch Lite**
- **Nintendo Switch OLED**
- **Nintendo Switch 2**

Grâce à son **Assistant d'Appairage OAuth2 PKCE officiel**, le plugin découvre automatiquement toutes les consoles associées à votre compte parent Nintendo, remonte en temps quasi-réel le **temps joué aujourd'hui**, le **temps restant**, les **jeux lancés (avec leurs jaquettes officielles)** et la **répartition par profil de joueur**, et vous permet d'**agir instantanément depuis Jeedom ou vos scénarios** (ajout de temps bonus `+15 / +30 / +60 min`, mode illimité pour la journée, verrouillage immédiat de la console, activation de la suspension forcée du logiciel, modification de l'heure du coucher ou du code PIN).

### 🌟 Atouts Exclusifs & Architecture Différenciante

- **Pilotage officiel et universel Nintendo Switch (Switch, Lite, OLED et Switch 2)** : authentification moderne et sécurisée par OAuth2 PKCE sans stockage de mot de passe, avec découverte automatique de tout le parc familial de consoles.
- **Détail en direct par profil de joueur et jeu avec jaquette officielle** : identification instantanée du joueur actif, du titre lancé et affichage haute définition de la jaquette officielle du jeu.
- **Attribution instantanée de temps bonus et verrouillage immédiat 0 min** : ajout de temps en un clic (`+15 / +30 / +60 min` ou illimité) et verrouillage immédiat avec suspension logicielle forcée depuis Jeedom ou vos scénarios.
- **Résilience absolue des quotas (Niveau 1)** : compteurs journaliers cumulatifs persistés en base atomique pour garantir que le temps déjà joué ne soit jamais réinitialisé à zéro en cas de reboot ou de coupure de courant.

---

## Prérequis, Compatibilités & Matériels Testés

- **Plateforme Jeedom de référence :** La majorité des tests et développements ont été réalisés en conditions réelles sur une box officielle **Jeedom Luna 4G LoRaWAN** (ARM64, 2 Go de RAM, mémoire eMMC). Compatible avec **Jeedom ≥ 4.2** (Luna, Atlas, Smart, Raspberry Pi, VM et Docker sous Debian 11 / 12, Python ≥ 3.9).
- **Prérequis compte Nintendo :**
  - Disposer d'un **compte Nintendo Parent** sur lequel l'application officielle *Contrôle parental Nintendo Switch* est configurée et associée à votre ou vos consoles.
- **Matériels physiquement testés et validés par l'auteur :**
  - **Nintendo Switch 1 (1re génération)**
  - **Nintendo Switch OLED**
  - **Nintendo Switch Lite**
  - **Nintendo Switch 2**

---

## Fonctionnalités Clés

1. **Suivi du Temps d'Écran & des Quotas Journaliers** :
   - `Temps joué aujourd'hui` (en minutes et formaté `1h 15m`) et `Temps restant aujourd'hui` (en minutes et formaté).
   - `Limite quotidienne active` (en minutes ou `Illimité`) et `Temps bonus accordé aujourd'hui`.
   - Statut synthétique temps réel : *Prête à jouer*, *Temps disponible*, *Bientôt écoulé (≤ 15 min)*, *Temps écoulé (Suspendue / Alarme)*, *Heure du coucher*, *Console verrouillée (0 min)*, *Temps libre (Sans limite)*.

2. **Pilotage Instantané & Temps Bonus (Scénarios & Dashboard)** :
   - **Boutons de temps bonus** : `Bonus +15 min`, `Bonus +30 min`, `Bonus +60 min`, `Ajouter temps bonus (slider)` et **`Mode illimité aujourd'hui`**.
   - **Verrouillage immédiat** : commande `Verrouiller aujourd'hui (0 min)` qui passe la limite du jour à `0 min` et active la suspension automatique du logiciel (idéal pour l'heure des devoirs ou du repas).
   - **Curseur de quota journalier** : commande `Définir limite quotidienne (min)` de `0` à `360 min` par pas de 15 minutes.
   - **Mode de fin du temps imparti** : commandes `Activer suspension forcée` (met la console en pause avec demande de code PIN lorsque le temps est écoulé) et `Désactiver suspension forcée (Alarme seule)`.
   - **Heure du coucher (*Bedtime Alarm*)** : commandes `Définir heure du coucher (HH:MM)` (ex. `20:30`), `Désactiver heure du coucher` et info numérique `Heure du coucher (HHMM)` (`2030`) pour vos scénarios Jeedom.
   - **Code PIN Parental de la console** : lecture masquée/révélable au clic dans le widget et commande `Modifier code PIN console` (`4` à `8` chiffres).

3. **Suivi des Jeux Lancés & des Profils de Joueurs** :
   - Remontée du **jeu principal joué aujourd'hui**, de sa **jaquette officielle** et du temps passé par titre.
   - Détail du **temps de jeu par profil d'utilisateur (Mii / pseudo)** créé sur la console.
   - Statistiques mensuelles (`Jours joués ce mois-ci`, `Temps joué ce mois-ci`).

4. **Widget Personnalisé « Dark Glass » (`alt-erre`) Dashboard & Mobile** :
   - Architecture unifiée **Dark Glass** supportant **9 thèmes de couleur** (*Noir / Dark Glass*, *Blanc / Light Glass*, *Bleu Profond*, *Cyan / Turquoise*, *Vert Émeraude*, *Ambre / Or*, *Orange / Cuivré*, *Rouge / Carmin*, *Violet / Améthyste*).
   - Vignette `58×58 px` affichant dynamiquement la **jaquette du jeu joué aujourd'hui** (ou le badge du modèle *SWITCH*, *OLED*, *LITE*, *SWITCH 2*), jauge de progression colorée et **4 onglets interactifs** (*Contrôles*, *Jeux*, *Profils*, *PIN / Infos*).

5. **Synergie native avec `Alt Vie Scolaire (Pronote)` (`altPronote`)** :
   - Associez `altPronote` et `altSwitch` dans un scénario Jeedom pour conditionner automatiquement l'accès à la console Nintendo Switch / Switch 2 à la réalisation des devoirs scolaires !

---

## Appairage Rapide OAuth2 PKCE Nintendo (3 étapes)

1. Dans Jeedom (*Plugins → Multimédia → Alt Contrôle Parental (Nintendo Switch)*), cliquez sur **Assistant Compte Nintendo**.
2. Cliquez sur **« 1. Générer & Ouvrir la page de connexion Nintendo »** et connectez-vous sur `accounts.nintendo.com` avec votre **compte Nintendo Parent** (celui lié à l'application mobile *Contrôle parental Nintendo Switch*).
3. Sur la page Nintendo *« Associer un compte »*, récupérez l'adresse du bouton rouge **« Sélectionner »** (`npf54789befb391a838://auth#session_token_code=...`) :
   - **Sur Ordinateur (Mac / PC)** : **Clic droit** sur le bouton rouge **« Sélectionner »** → **« Copier l'adresse du lien »**, puis collez-le dans Jeedom.
   - **Sur iPad / iPhone (iOS / iPadOS)** : Safari bloquant le menu *Copier* sur les liens d'applications (`npf...://`), maintenez votre doigt sur le bouton rouge **« Sélectionner »** et **faites-le glisser légèrement (Glisser-Déposer)** jusqu'à ce qu'il se détache sous votre doigt. Fermez la fenêtre Nintendo avec un second doigt (bouton `X`) et **lâchez directement le bouton dans le champ de l'Étape 2 de Jeedom** (ou glissez-le dans la barre d'adresse de Safari).
   - **Sur Android (Chrome)** : **Appui long** sur le bouton rouge **« Sélectionner »** → **« Copier l'adresse du lien »**.
4. Cliquez sur **« 2. Valider & Découvrir mes Consoles Switch / Switch 2 »** : toutes vos consoles (**Switch, Switch Lite, Switch OLED, Switch 2**) sont automatiquement créées et synchronisées dans Jeedom !

---

## Commandes Utilisables dans les Scénarios (par Type d'Équipement)

Dans les scénarios Jeedom, chaque commande s'appelle via la syntaxe `#[Objet][Équipement][Nom de la commande]#` :
- Les commandes **`info`** s'utilisent en **déclencheurs** d'événements ou dans des conditions **`SI`** (ex. `#[Salon][Nintendo Switch][Temps restant aujourd'hui]# <= 10` ou `#[Salon][Nintendo Switch][Code statut]# == 'limit_reached'`).
- Les commandes **`action`** s'exécutent dans les blocs **`ACTION`** : sans argument pour `action / other`, avec une valeur numérique (`#slider#`) pour `action / slider`, ou via le champ **Message** (`#message#`, avec repli sur `#title#`) pour `action / message`.

### Équipement : Console Nintendo Switch (Contrôle Parental - `Switch`, `Switch Lite`, `Switch OLED` & `Switch 2`)

Chaque console associée au compte parent Nintendo expose l'ensemble des commandes suivantes, créées automatiquement par `postSave()` :

#### 1. Commandes d'Information - Identité Console & Statut

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Statut connexion Cloud** | `online` | `info / binary` | `1` si la communication avec le service officiel Nintendo Switch Parental Controls (Moon API) est active, `0` en cas d'erreur réseau ou d'expiration de jeton. |
| **Statut contrôle parental** | `status_label` | `info / string` | Libellé synthétique en français : `Prête à jouer`, `Prête à jouer (Sans limite)`, `Temps disponible`, `Temps libre (Sans limite)`, `Bientôt écoulé (X min)`, `Temps écoulé (Suspendue)`, `Temps écoulé (Alarme)`, `Heure du coucher`, `Console verrouillée (0 min)`. |
| **Code statut** | `status_code` | `info / string` | Code technique stable pour les conditions `SI` : `idle`, `playing_ok`, `unlimited`, `warning`, `limit_reached`, `bedtime`, `locked` *(non visible par défaut)*. |
| **Modèle de console** | `console_model` | `info / string` | Modèle détecté ou sélectionné (`Switch`, `Switch Lite`, `Switch OLED`, `Switch 2`). |
| **Génération console** | `console_generation` | `info / string` | Génération matérielle (`Gen 1` ou `Gen 2 (Switch 2)`). |
| **Numéro de série** | `serial_number` | `info / string` | Numéro de série matériel remonté par le compte Nintendo *(non visible par défaut)*. |
| **Version système** | `firmware_version` | `info / string` | Version du firmware système installée sur la console (ex. `19.0.1`). |
| **Dernière synchronisation** | `last_sync` | `info / string` | Horodatage de la dernière synchronisation réussie (`JJ/MM/AAAA HH:MM`). |

#### 2. Commandes d'Information - Temps Joué, Quotas Journaliers, Suspension PIN & Couvre-Feu

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Temps joué aujourd'hui** | `time_played_today` | `info / numeric` | Temps de jeu cumulé aujourd'hui sur la console en `min` (`≥ 0`). |
| **Temps joué aujourd'hui (formaté)** | `time_played_today_fmt` | `info / string` | Temps joué du jour formaté (ex. `1h 15m` ou `35 min`). |
| **Temps restant aujourd'hui** | `time_remaining_today` | `info / numeric` | Temps de jeu restant autorisé aujourd'hui en `min` (`0` si épuisé/verrouillé, `-1` si sans limite). |
| **Temps restant aujourd'hui (formaté)** | `time_remaining_today_fmt` | `info / string` | Temps restant lisible (ex. `20 min`, `0 min`, `Illimité`). |
| **Limite quotidienne active** | `daily_limit` | `info / numeric` | Quota du jour en `min` (`0` si console verrouillée, `-1` si illimité). |
| **Limite quotidienne (formatée)** | `daily_limit_fmt` | `info / string` | Quota du jour formaté (ex. `1h 30m`, `0 min`, `Illimité`). |
| **Temps bonus accordé aujourd'hui** | `extra_playing_time` | `info / numeric` | Cumul des minutes bonus accordées aujourd'hui en `min`. |
| **Suspension forcée active** | `suspend_software` | `info / binary` | `1` si l'option Nintendo *« Suspendre le logiciel »* (mise en pause forcée avec saisie du code PIN parental à l'expiration du quota) est active, `0` si seule l'alarme sonore/visuelle s'affiche à l'écran. |
| **Heure du coucher** | `bedtime_alarm` | `info / string` | Alarme d'arrêt du soir configurée au format `HH:MM` (ex. `20:30`) ou `Désactivée`. |
| **Heure du coucher (HHMM)** | `bedtime_alarm_num` | `info / numeric` | Heure du coucher convertie en entier `HHMM` comparable à `#time#` dans Jeedom (ex. `2030`, ou `-1` si désactivée). |
| **Alarme du coucher active** | `bedtime_enabled` | `info / binary` | `1` si l'alarme de couvre-feu du soir est activée sur la console, `0` sinon. |
| **Code PIN parental console** | `pin_code` | `info / string` | Code PIN parental officiel (`4` à `8` chiffres) de la console Nintendo Switch *(non visible par défaut, masqué dans le widget jusqu'au clic)*. |

#### 3. Commandes d'Information - Jeux Actifs, Profils Mii & Statistiques Mensuelles

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Jeu principal aujourd'hui** | `current_game_name` | `info / string` | Titre du jeu principal joué aujourd'hui (ex. `Mario Kart 8 Deluxe`, `The Legend of Zelda: Tears of the Kingdom`, ou `Aucun jeu lancé aujourd'hui`). |
| **Jaquette du jeu principal (URL)** | `current_game_image` | `info / string` | URL de la jaquette officielle Nintendo du jeu principal *(non visible par défaut)*. |
| **Temps sur le jeu principal aujourd'hui** | `current_game_time` | `info / numeric` | Durée passée aujourd'hui sur le jeu principal en `min`. |
| **Joueur principal aujourd'hui** | `active_player_name` | `info / string` | Pseudo / profil Mii ayant le plus joué aujourd'hui sur la console (ou `Tous les profils`). |
| **Nombre de jeux joués aujourd'hui** | `games_today_count` | `info / numeric` | Nombre de titres différents lancés aujourd'hui. |
| **Jours joués ce mois-ci** | `monthly_play_days` | `info / numeric` | Nombre de jours avec activité de jeu sur le mois en cours en `j`. |
| **Temps joué ce mois-ci** | `monthly_play_time` | `info / numeric` | Temps de jeu total cumulé sur le mois en cours en `min`. |
| **Jeux joués aujourd'hui (JSON)** | `games_today_json` | `info / string` | Tableau JSON complet des jeux de la console (titre, jaquette, temps du jour et cumul sur 30 jours) *(non visible par défaut)*. |
| **Profils joueurs aujourd'hui (JSON)** | `players_today_json` | `info / string` | Tableau JSON des profils Mii de la console (pseudo, avatar, temps joué par joueur) *(non visible par défaut)*. |

#### 4. Commandes d'Action - Pilotage des Quotas, Bonus, Suspension PIN & Couvre-Feu

| Commande Jeedom (Scénario) | Identifiant (`logicalId`) | Type / Sous-type | Usage en scénario, valeurs & paramètres |
| :--- | :--- | :---: | :--- |
| **Rafraîchir** | `refresh` | `action / other` | Force une synchronisation immédiate avec le Cloud Nintendo Switch Parental Controls. |
| **Bonus +15 min** | `add_bonus_15` | `action / other` | Ajoute immédiatement `+15 min` de temps de jeu bonus sur la console pour aujourd'hui. |
| **Bonus +30 min** | `add_bonus_30` | `action / other` | Ajoute immédiatement `+30 min` de temps de jeu bonus sur la console pour aujourd'hui. |
| **Bonus +60 min** | `add_bonus_60` | `action / other` | Ajoute immédiatement `+60 min` de temps de jeu bonus sur la console pour aujourd'hui. |
| **Ajouter temps bonus (min)** | `add_bonus_custom` | `action / slider` | Paramètre `#slider#` de `5` à `180` (`min`) : accorde une durée personnalisée de temps bonus *(non visible par défaut)*. |
| **Mode illimité aujourd'hui** | `unlock_unlimited_today` | `action / other` | Lève la limite de temps pour toute la journée en cours (équivalent au mode *Désactiver les restrictions aujourd'hui* de l'application Nintendo). |
| **Verrouiller aujourd'hui (0 min)** | `lock_console_today` | `action / other` | Abaisse le quota journalier à `0 min` et active la suspension forcée par code PIN (idéal tant que les devoirs ne sont pas validés). |
| **Définir limite quotidienne (min)** | `set_daily_limit` | `action / slider` | Paramètre `#slider#` de `0` à `360` (`min`) : fixe la durée quotidienne autorisée sur la console. |
| **Activer suspension forcée** | `suspend_software_on` | `action / other` | Active la mise en pause automatique du jeu avec verrouillage par code PIN dès que le quota quotidien ou l'heure du coucher est atteint. |
| **Désactiver suspension forcée (Alarme seule)** | `suspend_software_off` | `action / other` | Désactive l'interruption forcée du jeu (affiche uniquement l'alarme de dépassement sur l'écran de la Switch). |
| **Définir heure du coucher (HH:MM)** | `set_bedtime` | `action / message` | Paramètre `#message#` (ou `#title#`) au format `HH:MM` (ex. `20:30`, défaut `20:30`) : règle et active l'alarme du coucher Nintendo. |
| **Désactiver heure du coucher** | `disable_bedtime` | `action / other` | Désactive l'alarme d'arrêt du soir sur la console. |
| **Modifier code PIN console** | `set_pin_code` | `action / message` | Paramètre `#message#` (ou `#title#`) de `4` à `8` chiffres (ex. `1470`) : modifie à distance le code PIN parental de la Nintendo Switch *(non visible par défaut)*. |

---

## 💡 Idées de Scénarios & Synergies avec l'Écosystème `alt-erre`

Grâce à son intégration native dans Jeedom, le plugin s'associe harmonieusement avec les autres solutions de l'écosystème `alt-erre` pour enrichir votre quotidien :

### 1. Contrat « Devoirs d'Abord, Console Ensuite »
- **Déclencheur** : Tous les devoirs scolaires du jour sont validés.
- **Action & Synergie** : Déverrouillage automatique de la session de jeu de 45 minutes uniquement après validation de tous les devoirs scolaires.
- **Plugins complémentaires associés** :
  - [Alt Vie Scolaire (Educartable)](https://alt-erre.github.io/jeedom-docs/altEducartable/) & [Alt Vie Scolaire (Pronote)](https://alt-erre.github.io/jeedom-docs/altPronote/) : vérification des obligations scolaires.
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) : annonce vocale d'autorisation de jeu.

### 2. Avertissement Lumineux de Fin de Temps de Jeu
- **Déclencheur** : 10 minutes restantes avant la limite de jeu autorisée.
- **Action & Synergie** : Clignotement ambré dans la chambre à 10 minutes du couvre-feu avant suspension douce de l'application.
- **Plugins complémentaires associés** :
  - [Alt Éclairage & Ambiance (Philips Hue)](https://alt-erre.github.io/jeedom-docs/altHue/) : sablier lumineux discret.
  - [Alt Diffusion, Sons & Multiroom (AirPlay)](https://alt-erre.github.io/jeedom-docs/altAirCast/) : synthèse vocale bienveillante.

### 3. Suivi et Prolongation Bonus en 1 Clic à la Télécommande TV
- **Déclencheur** : Demande d'un temps bonus depuis le salon.
- **Action & Synergie** : Affichage de la jauge sur le kiosk du salon avec bouton bonus `+15 min` ou `+30 min` au D-Pad TV.
- **Plugins complémentaires associés** :
  - [Alt Dashboard & Kiosk TV](https://alt-erre.github.io/jeedom-docs/altTvDashboard/) : supervision et prolongation au D-Pad TV.

---

## Confidentialité, Protection des Données & Mesures de Sécurité

Conformément aux règles de confidentialité et de sécurité du Jeedom Market (Articles 3.5, 4.3 et 4.8) :

- **Authentification OAuth2 PKCE officielle sans stockage de mot de passe** : La connexion s'effectue directement sur le serveur officiel `accounts.nintendo.com`. Votre mot de passe Nintendo et vos codes de double authentification (2FA) ne transitent jamais par Jeedom.
- **Protection absolue des jetons et secrets (Art. 4.3 - Zéro secret dans `ps aux` ni dans les logs)** :
  - Le jeton `session_token` OAuth2 est stocké exclusivement en local sur votre box Jeedom dans `data/profiles/` avec des permissions système strictes **`chmod 0600`** et un fichier **`.htaccess` (`Require all denied`)** interdisant tout accès HTTP direct.
  - Les échanges entre le moteur PHP Jeedom et le worker Python isolé (`resources/venv`) passent exclusivement par un fichier JSON temporaire dans `jeedom::getTmpFolder('altSwitch')` verrouillé en `0600` et supprimé immédiatement après exécution (`@unlink`). Aucun jeton, code PIN ou clé API n'apparaît jamais dans la liste des processus (`ps aux`) ni dans les logs Jeedom.
  - Toutes les données et fichiers de profils sont intégralement supprimés lors de la suppression de l'équipement ou de la désinstallation du plugin.
- **Synchronisation groupée & Pause nocturne (23h00 – 06h00)** :
  - Lorsque plusieurs consoles Switch sont rattachées au même compte parent Nintendo, le plugin mutualise l'interrogation Cloud et suspend les requêtes automatiques la nuit (23h00 – 06h00) pour respecter les serveurs Nintendo.

---

## Auteur & Licence

- **Auteur** : Aurélien Léovant (`alt-erre`)
- **Copyright** : © 2026 Aurélien Léovant (`alt-erre`) - Création originale et indépendante (non affiliée à Jeedom SAS ni à Nintendo Co., Ltd.).
- **Licence** : Propriétaire - Tous droits réservés (voir le fichier [LICENSE](LICENSE)). Toute reproduction, redistribution ou revente du code source sans l'autorisation écrite de l'auteur est interdite.
