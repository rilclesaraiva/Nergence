# Changelog

## [Unreleased]
### Added
- Project structure: code base imported from Termux (GPLv3), single version source
  (`APP_VERSION` in `gradle.properties`), release signing from CI secrets, R8 without
  obfuscation, GitHub Actions workflow that builds, tests and publishes.
- Original launcher icon (adaptive, with monochrome layer) and TV banner.
- README, privacy policy, terms and licenses pages.
### Changed
- Welcome message is empty on a fresh install (creates `~/.hushlogin`); it no longer shows Termux links.
- App name is now "Nergence" (package stays `com.termux`).
- Debug builds no longer use the upstream test keystore.
