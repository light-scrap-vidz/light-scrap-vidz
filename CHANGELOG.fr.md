# Journal des modifications

Les changements notables de LightScrapVidz sont listés ici, du plus récent au plus ancien.
La version anglaise est dans [CHANGELOG.md](CHANGELOG.md) — gardez les deux synchronisées.

Le format suit [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/) et le projet utilise le [versionnage sémantique](https://semver.org/lang/fr/).

## [Unreleased]

## [1.0.5] - 2026-12-26

### Corrigé

- L’application macOS est désormais signée en entier : macOS risque moins de la bloquer.

## [1.0.4] - 2026-12-14

### Modifié

- Mise à jour des bibliothèques de l’application, dont celle qui sécurise ses connexions réseau.

## [1.0.3] - 2026-12-01

### Corrigé

- Installateur Linux : quand un autre paquet possède `/usr/bin/ffmpeg`, `install.sh` s'arrête désormais en le nommant, au lieu de laisser `apt` échouer au milieu de l'installation.

## [1.0.2] - 2026-11-02

### Modifié

- La barre de mise à jour est identique dans toutes les applications : même hauteur, mêmes libellés, mêmes boutons dans le même ordre.

## [1.0.1] - 2026-11-02

### Modifié

- Dépendances mises à jour vers leurs dernières versions compatibles.
- L'anneau de focus clavier est supprimé partout (boutons, champs, menus, curseurs, cases à cocher).

## [1.0.0] - 2026-10-30

### Ajouté

- Première version stable. Le README liste tout ce que fait LightScrapVidz.
