# Changelog Beta - Alt Téléphonie, MMS & Portail GSM (`altCellular`)

Ce document résume les fonctionnalités et améliorations publiées sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altCellular/changelog).

---

## [0.2.0-beta.1] - 2026-12-13 (Première version Beta publique)

- **Passerelle cellulaire 4G / GSM 100 % locale sur modem série** : exploitation directe du modem interne de la **Jeedom Luna 4G** (testé avec forfait Free Mobile 2 EUR et portail GSM **Intratone**) ou d'un modem USB 4G/GSM compatible sur toute box Jeedom, sans passer par aucun service Cloud.
- **Ouverture de Portail GSM sans frais par Ping CLIP** : déclenchement d'ouverture par reconnaissance du numéro appelant avec raccrochage automatique avant décroché, journal d'accès et filtrage des appelants autorisés.
- **Appels vocaux interactifs TTS & Codes clavier DTMF** : appels téléphoniques d'urgence avec lecture d'un message vocal synthétisé en français et acquittement interactif par touches du téléphone (`1`, `2`, code PIN).
- **Expédition et réception de MMS Photo & SMS** : compression automatique des captures de caméras et envoi par MMS cellulaire (même en cas de coupure totale de fibre/Internet) avec profils opérateurs préconfigurés (*Free*, *Orange/Sosh*, *SFR/RED*, *Bouygues/B&You*).
- **Widgets dédiés Portail GSM & Contact 4G (9 thèmes) & Kiosk TV** : double modélisation d'équipements, widgets « Dark Glass » / « Light Glass » et compatibilité native *Alt Dashboard & Kiosk TV*.
