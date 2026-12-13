# Changelog Beta - Alt Audit Ressources, Disque & Santé Plugins (`altSystemGuard`)

Ce document résume les fonctionnalités et améliorations publiées sur le **canal Beta** du plugin.
Pour les versions majeures du canal Stable, consultez le [Changelog Stable](https://alt-erre.github.io/jeedom-docs/altSystemGuard/changelog).

---

## [0.2.0-beta.1] - 2026-12-13 (Première version Beta publique)

- **Centre d'audit temps réel des ressources matérielles, de l'usure disque et de la santé des plugins** : démon ultra-sobre en bibliothèque standard Python (aucune dépendance externe à installer, **zéro écriture ni usure eMMC générée par l'outil d'audit**), développé et validé sur **Jeedom Luna 4G LoRaWAN** et compatible Luna, Atlas, Smart, Raspberry Pi, Mini-PC, VM et Docker.
- **Diagnostic matériel de la mémoire flash eMMC & Disque** : lecture automatique des registres d'usure **JEDEC eMMC 5.0/5.1** sur les box équipées (Luna, Atlas, Smart), volume total écrit par jour et classement en direct des plugins générant le plus d'écritures disque (démon, logs, requêtes MariaDB).
- **Podiums RAM réelle (`PSS`), CPU, Swap, `tmpfs` & Température SoC** : mesure exacte de l'empreinte mémoire de chaque démon Python/Node.js, charge processeur, latence `iowait`, saturation mémoire vive `/tmp/jeedom` et santé MariaDB/Apache.
- **Remédiations automatiques en 1 clic** : passage des plugins trop verbeux (logs en mode *Debug*) au niveau normal, purge des journaux volumineux, désactivation des historisations textuelles inutiles et redémarrage propre d'un démon en anomalie.
- **Double modélisation (Hub Global + Plugins Épinglés), Widgets 9 thèmes & Kiosk TV** : score de santé `/100`, épinglage individuel de n'importe quel plugin à surveiller, widgets « Dark Glass » / « Light Glass » et intégration *Alt Dashboard & Kiosk TV*.
