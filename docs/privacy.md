# Privacy policy

Last updated: 2026-11-28

**Controller:** rilclesaraiva (independent maintainer). **Contact:** saraivarilcle@gmail.com

## What Nergence does with data

Nergence is an installer script (`install.sh`) that runs inside Termux. This is what it does, based on its code:

- **No analytics, ads or tracking** are included, and the maintainer receives no data from it.
- **Downloads:** the script runs `pkg` to download packages from the Termux package repositories (`proot-distro`, `pulseaudio` and updates), and `proot-distro` to download a Debian image from Docker Hub. Inside Debian, `apt` downloads packages from the Debian repositories. Those servers can see your IP address. If you run the installer with `curl` from GitHub, GitHub sees your request too.
- **Files:** everything is installed on your device. The script writes scripts in Termux's `bin` folder, a block in `~/.bashrc` and state files in `~/.nergence`.
- **Audio:** a PulseAudio server runs on your device and accepts connections only from `127.0.0.1`, so Debian can play sound. Other apps on the same device could connect to it and play sound too.
- **Permissions:** the script asks for none. It uses what Termux already has.

## Retention and deletion

Data lives on your device. Remove the Debian with `proot-distro remove debian`, delete `~/.nergence`, and delete the `nergence` block from `~/.bashrc`.

## Your rights

Under the LGPD (Brazil) and GDPR (EU), you may ask about, correct or delete personal data. Since the maintainer receives none from the script, requests can only concern messages you send by email or issues you open on GitHub. Contact: saraivarilcle@gmail.com.

## Changes

Any change in what the script downloads or collects updates this page and its date in the same release.
