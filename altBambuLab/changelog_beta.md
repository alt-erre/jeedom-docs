# Changelog Beta - Alt Print 3D (Bambu Lab) (`altBambuLab`)

Ce document résume les fonctionnalités et améliorations publiées sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altBambuLab/changelog).

---

## [0.2.0-beta.1] - 2026-12-13 (Première version Beta publique)

- **Pilotage et supervision 100 % locaux en temps réel (MQTT TLS, Caméra & FTPS)** : connexion directe aux imprimantes 3D **Bambu Lab** (testé sur **P1S avec AMS 4 bobines** ; compatible P1P, A1, A1 Mini, X1C et X1E) sans dépendance Cloud au quotidien.
- **Suivi complet d'impression & Caméra intégrée** : état en direct, progression en `%`, temps restant, couches courante/totale, températures et consignes (buse, plateau, chambre), pilotage des 4 ventilateurs, profils de vitesse (*Silencieux*, *Standard*, *Sport*, *Ludicrous*), éclairage LED, capture vidéo instantanée, timelapse, saut d'objet défectueux (*Skip Object*) et lancement de fichiers `.3mf` depuis la carte MicroSD.
- **Gestion complète du module multi-filaments AMS (4 bobines)** : taux d'humidité (`1` à `5`), température interne, bobine active, type de matériau, couleur `#Hex` et niveau restant sur les 4 emplacements + bobine externe.
- **Diagnostic HMS traduit en français & Compteurs cumulatifs** : traduction claire des alertes matérielles Bambu Lab et suivi des heures d'impression et mètres/grammes de filament consommés.
- **Widgets « Dark Glass » / « Light Glass » (9 thèmes) & Compatibilité Kiosk TV** : tuiles Dashboard et Mobile adaptatives avec coloration optionnelle par catégorie et intégration native avec *Alt Dashboard & Kiosk TV*.
