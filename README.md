# Nergence

Termux and an X11 desktop in one Android app, with a Debian that installs and sets itself up on first launch.

> **Status: early development.** The Debian installer and the audio bridge are written but still being tested on real devices. X11 is planned, not done.

## Features

- Terminal and package environment from Termux (official bootstrap and repositories).
- First launch installs and configures a Debian inside PRoot automatically (internet required), and new sessions open Debian directly. To open plain Termux instead, run `touch ~/.nergence/no-autologin`.
- Planned: Termux:X11 integrated in the same app.
- Audio from inside Debian plays on the device through a local PulseAudio server (for example `paplay file.wav`).

## Privacy and permissions

The app declares the same permissions as Termux (storage, network, foreground service, boot, and others used by its terminal features). It has no analytics, ads or tracking SDKs. Details in the [privacy policy](https://rilclesaraiva.github.io/Nergence/privacy).

## 🤖 Built with AI ("vibe coding")

In the spirit of transparency: **Nergence is developed with heavy use of AI.**
Most of the code is written by [Claude](https://claude.ai) (Anthropic) under the
direction of the human maintainer, a workflow often called *vibe coding*.
We take care that it doesn't turn into AI slop:

- **The maintainer decides, the AI executes.** Every feature starts from a real
  need, and every build is tested on real devices before the next round.
- **Written rules the AI has to follow.** [`CLAUDE.md`](CLAUDE.md) sets the
  architecture, privacy limits and process, and is updated with every decision.
- **Tests and automated builds.** Every change goes through GitHub Actions,
  and a failing test means no build.
- **No release without approval.** Nothing is published without the
  maintainer's explicit approval.
- **Honest changelogs.** [`CHANGELOG.md`](CHANGELOG.md) says what changed,
  including what is still broken.

If AI-assisted code is a concern for you, now you know, and you are welcome to
read every line. Found something careless? Please [open an issue](../../issues).

## Installation

Download the APK from the [Releases](../../releases) page. There is no Play Store build. Only 64-bit ARM devices (arm64-v8a) are supported.

Nergence keeps Termux's package name (`com.termux`) so the official packages keep working. Because of that, **it cannot be installed next to the official Termux**: uninstall Termux first (back up your data).

## License

[GPL-3.0](LICENSE). Based on Termux, see [NOTICE.md](NOTICE.md).

## Legal

[Privacy policy](https://rilclesaraiva.github.io/Nergence/privacy) · [Terms](https://rilclesaraiva.github.io/Nergence/terms) · [Licenses](https://rilclesaraiva.github.io/Nergence/licenses)

## ☕ Support the project

Nergence is free and maintained independently. If it's useful to you, you can
support its development with a coffee:

[![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-support-FFDD00?logo=buymeacoffee&logoColor=black)](https://buymeacoffee.com/saraivarilcle)

**Contact:** [saraivarilcle@gmail.com](mailto:saraivarilcle@gmail.com)
