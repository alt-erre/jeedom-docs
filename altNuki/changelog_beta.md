# Changelog Beta - Alt Serrure & Accès (Nuki) (`altNuki`)

Ce document résume les fonctionnalités et améliorations publiées sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altNuki/changelog).

---

## [0.2.0-beta.1] - 2026-12-13 (Première version Beta publique)

- **Architecture hybride 100 % locale sans dépendance Cloud (Bridge HTTP + Webhook & MQTT Local)** : retour d'état instantané à la seconde (testé sur **Nuki Smart Lock 3.0 Pro**, **Nuki Bridge** et **Nuki Keypad** ; compatible Smart Lock 1.0 à 4.0 Pro / Ultra, Smart Door, Nuki Opener et Keypad 2.0 Fingerprint).
- **Pilotage complet des accès & Capteur de porte** : verrouillage, déverrouillage, ouverture du pêne (*Unlatch*), *Lock 'n' Go*, suivi de l'état magnétique d'ouverture de porte (*Door Sensor*) et alertes batteries.
- **Suivi nominatif des entrées Clavier & Empreintes + Pavé PIN virtuel** : identification de la personne ayant déverrouillé la porte (code clavier ou empreinte digitale), compteurs d'accès et pavé numérique virtuel sécurisé pour tablette murale d'entrée avec alerte anti-effraction.
- **Gestion complète de l'interphone Nuki Opener** : ouverture de gâche d'immeuble, activation du mode *Ring to Open (RTO)*, mode continu et déclencheur instantané de coup de sonnette.
- **Widgets Sécurité (9 thèmes) & Compatibilité Kiosk TV** : widgets « Dark Glass » / « Light Glass » adaptatifs par type d'équipement et intégration native *Alt Dashboard & Kiosk TV* (avec verrouillage par code PIN).
