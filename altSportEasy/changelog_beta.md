# Changelog Beta - Alt Vie Sportive (SportEasy) (`altSportEasy`)

Ce document résume les fonctionnalités et améliorations publiées sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altSportEasy/changelog).

---

## [0.2.0-beta.1] - 2026-12-13 (Première version Beta publique)

- **Suivi complet des entraînements, matchs, tournois et convocations SportEasy** : architecture légère sans démon résident (**0 Mo de RAM permanente** et pause nocturne automatique préservant la box Jeedom).
- **Double mode de connexion au choix** : liaison complète via **Compte SportEasy** (Parent, Joueur ou Coach avec découverte automatique de tous les enfants et équipes rattachés) ou suivi en lecture seule via un simple lien **Calendrier iCal (`.ics` / `webcal://`)**.
- **Gestion interactive des convocations & Alertes d'annulation** : compteurs d'événements du jour et du lendemain (horaire de début, heure de rendez-vous, stade/gymnase, adversaire), détection des séances annulées de dernière minute et réponse *Présent* / *Absent* en 1 clic depuis le widget ou un scénario.
- **Derniers scores, résultats & Messages du coach** : remontée automatique du dernier score de l'équipe (*Victoire*, *Match nul*, *Défaite*) et des communications de l'entraîneur.
- **Widgets Vie Sportive (9 thèmes) & Compatibilité Kiosk TV** : tuiles « Dark Glass » / « Light Glass » haute lisibilité et affichage familial sur *Alt Dashboard & Kiosk TV*.
