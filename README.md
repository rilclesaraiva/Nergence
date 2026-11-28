# Nergence

One command turns [Termux](https://termux.dev) into a ready-to-use Debian with audio, on Android without root.

> **Status: early development.** Tested on one arm64 device so far.

## Install

1. Install Termux from [F-Droid](https://f-droid.org/packages/com.termux/) or its [GitHub releases](https://github.com/termux/termux-app/releases) (not the Play Store version).
2. In Termux, run:

```sh
curl -fsSL https://raw.githubusercontent.com/rilclesaraiva/Nergence/main/install.sh | bash
```

It needs internet and takes several minutes. When it ends, open a new Termux session (or run `exec bash`) and you are inside Debian.

Run the same command again to update. Your files are kept.

## What you get

- A Debian (stable) installed with [proot-distro](https://github.com/termux/proot-distro), with `en_US.UTF-8` and common tools: `git`, `curl`, `wget`, `nano`, `sudo`, `tmux`, `python3`, `zip`, `unzip`, `ssh`, `fastfetch`, `ip`, `dig` and more.
- Audio from inside Debian on the device, through a local PulseAudio server (for example `paplay file.wav`).
- New Termux sessions open Debian directly. To open plain Termux instead: `touch ~/.nergence/no-autologin`. To turn it off for good, delete the `nergence` block from `~/.bashrc`.

Requires Termux with the official packages. Other architectures than arm64 should work through proot-distro but are untested.

## Privacy

Nergence has no analytics, ads or tracking. The installer downloads packages from the Termux repositories and the Debian image from Docker Hub. Details in the [privacy policy](https://rilclesaraiva.github.io/Nergence/privacy).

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

## License

[GPL-3.0](LICENSE). See [NOTICE.md](NOTICE.md).

## Legal

[Privacy policy](https://rilclesaraiva.github.io/Nergence/privacy) · [Terms](https://rilclesaraiva.github.io/Nergence/terms) · [Licenses](https://rilclesaraiva.github.io/Nergence/licenses)

## ☕ Support the project

Nergence is free and maintained independently. If it's useful to you, you can
support its development with a coffee:

[![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-support-FFDD00?logo=buymeacoffee&logoColor=black)](https://buymeacoffee.com/saraivarilcle)

**Contact:** [saraivarilcle@gmail.com](mailto:saraivarilcle@gmail.com)
