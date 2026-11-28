# Changelog

## [Unreleased]
### Added
- `install.sh`: one command for the official Termux. It installs `proot-distro` and PulseAudio, installs Debian (`debian:stable-slim`) in PRoot, sets `en_US.UTF-8` and installs common tools, and makes new Termux sessions open Debian directly.
- Audio from Debian to the device through a local PulseAudio server.
- Versioned setup: running the installer again applies only the steps still missing, keeping your files.
- README, privacy policy, terms and licenses pages. CI that checks the script with ShellCheck and tests the install in a fake Termux prefix.
### Fixed
- The first setup stopped at a `dpkg` question about `openssl.cnf` when run through `curl | bash`. Package steps now never ask, keep your current config files, and finish packages left half-configured by an earlier run.
### Removed
- The experimental Android app (a Termux fork). Nergence now runs on the official Termux. The code stays in the Git history.
