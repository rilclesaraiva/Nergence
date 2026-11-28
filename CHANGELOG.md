# Changelog

## [Unreleased]
### Added
- Project structure: code base imported from Termux (GPLv3), single version source
  (`APP_VERSION` in `gradle.properties`), release signing from CI secrets, R8 without
  obfuscation, GitHub Actions workflow that builds, tests and publishes.
- First-launch setup: installs `proot-distro` and PulseAudio, installs Debian (`debian:stable-slim`) in PRoot, installs base tools in it, and makes new sessions open Debian directly.
- Debian comes with `en_US.UTF-8` as locale, plus `alsa-utils`, `openssh-client` and `fastfetch`.
- Audio from Debian to the device through a local PulseAudio server.
- Original launcher icon (adaptive, with monochrome layer) and TV banner.
- README, privacy policy, terms and licenses pages.
### Changed
- Welcome message is empty on a fresh install (creates `~/.hushlogin`); it no longer shows Termux links.
- App name is now "Nergence" (package stays `com.termux`).
- Debug builds no longer use the upstream test keystore.
