# Changelog Beta - Alt Contrôle Parental (Nintendo Switch) (`altSwitch`)

Ce document résume les fonctionnalités et améliorations publiées sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altSwitch/changelog).

---

## [0.2.0-beta.1] - 2026-12-13 (Première version Beta publique)

- **Contrôle parental complet pour consoles Nintendo Switch** : supervision centralisée sans démon résident (**0 Mo de RAM permanente**), testé physiquement sur **Nintendo Switch (1re génération)**, **Switch OLED**, **Switch Lite** et **Nintendo Switch 2**.
- **Quotas journaliers par jour, Bonus de temps & Suspension automatique par code PIN** : suivi du temps joué aujourd'hui et du temps restant, ajout de bonus rapides (`+15 min`, `+30 min`, `+1 h` ou curseur libre), verrouillage immédiat (`0 min`) et activation/levée de la suspension logicielle forcée à l'expiration du temps autorisé.
- **Alarme d'heure du coucher, Jeu actif & Profils joueurs** : réglage à distance du couvre-feu du soir, affichage du jeu en cours avec sa jaquette officielle, détail du temps par profil Mii et consultation/modification du code PIN parental de la console.
- **Continuité des compteurs & Sobriété eMMC** : sauvegarde sécurisée des quotas et bonus accordés en journée tout en maintenant les états volatils en mémoire vive.
- **Assistant d'appairage Nintendo en 3 étapes, Widgets 9 thèmes & Kiosk TV** : liaison OAuth2 officielle guidée, widgets « Dark Glass » / « Light Glass » avec jauge de temps et pilotage depuis *Alt Dashboard & Kiosk TV*.
