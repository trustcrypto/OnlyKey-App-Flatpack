# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [v6.0.0]

### Changed

- OnlyKey v6.0.0, now a Vite build on NWJS 0.104.1
- Runtime 26.08 with the node22 extension and Electron2 base app (zypak)
- Upstream now has a `package-lock.json` and we no longer need the
  npm-installer fork, so all the patches are gone
- Built from OnlyKey-App master (3cb2633) instead of the v6.0.0 tag, for the
  Post-Quantum Vault rename and the Flatpak aware updater. The in-app update
  check is off in the sandbox and "Open at login" runs `flatpak run`
- Wayland socket with X11 as fallback, the launcher passes
  `--ozone-platform=wayland` on a Wayland session
- Dropped `--socket=system-bus` and `--socket=pulseaudio`
- Launcher writes the show request to a temp dir when `~/.config` isn't writable

### Fixed

- Guided setup said the key was set up to store 24 accounts after skipping the
  second profile (`setup-account-count.patch`)

### Added

- Metainfo, screenshot and 16/48/128 icons

## [v5.5.0+2]

## Fixed

- [ssh: Could not resolve hostname file: Temporary failure in name resolution](https://github.com/Ian2020/io.onlykey.OnlyKey-App/issues/4)
  The May 2024 update to `org.freedesktop.Sdk.Extension.node18` saw npm upgraded
  from v9 to v10 exposing a problem with our `generated-sources.json`. This
  required a fix to `flatpak-node-generator` in my open PR, here's the
  [commit](https://github.com/flatpak/flatpak-builder-tools/pull/382/commits/9009cbbab5869caf0c911319cc222e5ff38f192e).
- Courtesy of [JamesOsborn-SE](https://github.com/JamesOsborn-SE) the
  app.desktop launcher now specifies the correct version, which refers to the
  desktop spec rather than app itself.

## Changed

- Swap order of the generated-sources. They overwrite each others' patches and we
  more likely to want to see those of OnlyKey-App, so they should come last.
- No longer need to include/download NWJS when we run `flatpak-node-generator`
  as we already have fixed the way it installs itself offline.

## [v5.5.0+1]

### Added

- First release
- OnlyKey v5.5.0

[unreleased]: https://github.com/trustcrypto/OnlyKey-App-Flatpack/compare/v6.0.0...HEAD
[v6.0.0]: https://github.com/trustcrypto/OnlyKey-App-Flatpack/releases/tag/v6.0.0
[v5.5.0+1]: https://github.com/Ian2020/io.onlykey.OnlyKey-App/releases/tag/v5.5.0%2B1
[v5.5.0+2]: https://github.com/Ian2020/io.onlykey.OnlyKey-App/releases/tag/v5.5.0%2B2
