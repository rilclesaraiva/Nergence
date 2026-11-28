# Changelog

## [Unreleased]
### Added
- Project structure: code base imported from Termux (GPLv3), single version source
  (`APP_VERSION` in `gradle.properties`), release signing from CI secrets, R8 without
  obfuscation, GitHub Actions workflow that builds, tests and publishes.
- First-launch setup: installs `proot-distro` and PulseAudio, installs Debian (`debian:stable-slim`) in PRoot, installs base tools in it, and makes new sessions open Debian directly.
- Debian comes with `en_US.UTF-8` as locale, plus `alsa-utils`, `openssh-client`, `fastfetch`, `tmux`, `zip`, `unzip`, `iproute2`, `dnsutils` and `python3`.
- Updating the APK over an existing install now applies new setup steps (versioned setup), without clearing data.
- Audio from Debian to the device through a local PulseAudio server.
- Original launcher icon (adaptive, with monochrome layer) and TV banner.
- README, privacy policy, terms and licenses pages.
### Changed
- The APK now contains only the arm64-v8a build (about a quarter of the size). 32-bit ARM and x86 devices are not supported.
- Welcome message is empty on a fresh install (creates `~/.hushlogin`); it no longer shows Termux links.
- App name is now "Nergence" (package stays `com.termux`).
- Debug builds no longer use the upstream test keystore.
