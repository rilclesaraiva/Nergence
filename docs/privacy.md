# Privacy policy

Last updated: 2026-11-28

**Controller:** rilclesaraiva (independent maintainer). **Contact:** saraivarilcle@gmail.com

## What the app does with data

Nergence is a terminal and Linux environment that runs on your device. This is what the code does, based on an inventory of the project:

- **No analytics, ads or tracking SDKs** are included.
- **Files and commands** you create or run stay on your device, in the app's own storage and in the folders you give it access to.
- **Network access** is used when you or your programs use it: for example `pkg install` downloads packages from the Termux package repositories, and anything you run in the terminal can reach the internet. The servers you contact can see your IP address.
- **First-launch setup:** on the first launch the app runs a setup in the terminal that downloads packages from the Termux package repositories (`proot-distro`, `pulseaudio` and updates) and a Debian image from Docker Hub (via `proot-distro`). Those servers can see your IP address. The Debian image and the packages are installed on your device.
- **Audio:** a PulseAudio server runs on your device and accepts connections only from `127.0.0.1`, so Debian can play sound. Other apps on the same device could connect to it and play sound too.
- **Permissions** declared by the app (same as Termux): network, storage (including all-files access when you grant it), foreground service, wake lock, vibrate, boot start, battery-optimization exemption, draw over other apps, install packages, usage stats and others used by terminal features. Sensitive ones are only active when you grant them in Android settings.
- The maintainer does not receive any data from the app.

## Retention and deletion

Data lives on your device. Uninstalling the app or clearing its storage deletes it.

## Your rights

Under the LGPD (Brazil) and GDPR (EU), you may ask about, correct or delete personal data. Since the maintainer receives none from the app, requests can only concern messages you send by email or issues you open on GitHub. Contact: saraivarilcle@gmail.com.

## Changes

Any change in what the app collects updates this page and its date in the same release.
