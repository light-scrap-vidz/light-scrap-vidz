# Changelog

All notable changes to LightScrapVidz are listed here, newest first.
The French version is in [CHANGELOG.fr.md](CHANGELOG.fr.md) — keep both in step.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.0.5] - 2026-12-26

### Fixed

- The macOS app is now signed as a whole, so macOS is less likely to block it.

## [1.0.4] - 2026-12-14

### Changed

- Updated the libraries the app is built with, including the one that secures its network connections.

## [1.0.3] - 2026-12-01

### Fixed

- Linux installer: when another package owns `/usr/bin/ffmpeg`, `install.sh` now stops and names that package, instead of letting `apt` fail halfway through the installation.

## [1.0.2] - 2026-11-02

### Changed

- The update bar looks the same in every app: same height, same wording, same order of buttons.

## [1.0.1] - 2026-11-02

### Changed

- Dependencies updated to their latest compatible versions.
- The keyboard focus ring is gone everywhere (buttons, fields, menus, sliders, checkboxes).

## [1.0.0] - 2026-10-30

### Added

- First stable release. The README lists everything LightScrapVidz does.
