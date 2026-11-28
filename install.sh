#!/usr/bin/env bash
# Nergence installer for Termux.
# Installs a Debian in PRoot with audio, and opens it when a Termux session starts.
#
#   curl -fsSL https://raw.githubusercontent.com/rilclesaraiva/Nergence/main/install.sh | bash
#
# Run it again at any time to update. Source and license (GPL-3.0):
# https://github.com/rilclesaraiva/Nergence
NERGENCE_VERSION="0.1.0"

set -u

PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"
HOME="${HOME:-/data/data/com.termux/files/home}"

if ! command -v pkg >/dev/null 2>&1 && [ -z "${NERGENCE_TEST:-}" ]; then
    echo "Nergence must be run inside Termux (https://f-droid.org/packages/com.termux/)." >&2
    exit 1
fi

BIN="$PREFIX/bin"
mkdir -p "$BIN" "$HOME"

echo "[Nergence] Installing scripts (version $NERGENCE_VERSION)"

# --- nergence-setup: installs and configures Debian; versioned and idempotent ---
printf '#!%s/bin/bash\n' "$PREFIX" > "$BIN/nergence-setup"
cat >> "$BIN/nergence-setup" <<'NERGENCE_SETUP'
# Nergence setup: installs a Debian in PRoot and configures it.
# Versioned and safe to run again: it does nothing when ~/.nergence/setup-version
# is already at SETUP_VERSION, and otherwise runs only what is missing.
#
# History: 1 = Debian + base tools; 2 = en_US locale and more tools.
SETUP_VERSION=2

STATE="$HOME/.nergence"
mkdir -p "$STATE"

applied=0
if [ -f "$STATE/setup-version" ]; then
    applied=$(cat "$STATE/setup-version" 2>/dev/null)
elif [ -f "$STATE/setup-done" ]; then
    applied=1   # installed before setup versions existed
fi
case "$applied" in ''|*[!0-9]*) applied=0 ;; esac

[ "$applied" -ge "$SETUP_VERSION" ] && exit 0

say()  { printf '\n\033[1;36m[Nergence]\033[0m %s\n' "$*"; }
fail() { printf '\n\033[1;31m[Nergence]\033[0m %s\n' "$*"; \
         printf 'It will try again in the next session.\n'; exit 1; }

# First setup retries on network hiccups and registry rate limits. Updates try
# once, so a session opened offline is not held up.
ATTEMPTS=3
[ "$applied" -gt 0 ] && ATTEMPTS=1
retry() {
    local n=1
    until "$@"; do
        [ "$n" -ge "$ATTEMPTS" ] && return 1
        n=$((n + 1))
        say "Failed. Trying again in 10 seconds (attempt $n of $ATTEMPTS)..."
        sleep 10
    done
}

if [ "$applied" -eq 0 ]; then
    say "Setting up your environment. This happens only once."
    say "It needs internet and can take several minutes. Please keep Termux open."

    # Never ask questions: when piped from curl there is no one to answer, and a
    # config-file prompt from dpkg would stop the upgrade. Keep the current files.
    APT_OPTS=(-y -o Dpkg::Options::=--force-confold -o Dpkg::Options::=--force-confdef)

    say "1/4 Updating Termux packages"
    # Finish a package left half-configured by an interrupted earlier run.
    dpkg --configure -a --force-confold </dev/null >/dev/null 2>&1 || true
    retry pkg update -y </dev/null || fail "Could not update the package lists. Check your internet."
    retry apt-get "${APT_OPTS[@]}" full-upgrade </dev/null || fail "Could not upgrade packages."

    say "2/4 Installing proot-distro and the audio server"
    retry apt-get "${APT_OPTS[@]}" install proot-distro pulseaudio </dev/null \
        || fail "Could not install proot-distro."

    say "3/4 Installing Debian"
    if proot-distro list --quiet 2>/dev/null | grep -qx debian; then
        say "Debian is already installed."
    else
        retry proot-distro install --name debian debian:stable-slim \
            || fail "Could not install Debian."
    fi
    say "4/4 Configuring Debian"
else
    say "Updating your Debian setup (version $applied to $SETUP_VERSION)"
fi

retry proot-distro login debian -- /bin/bash -c '
    export DEBIAN_FRONTEND=noninteractive
    apt-get update &&
    apt-get install -y --no-install-recommends \
        ca-certificates curl wget git nano less sudo procps locales \
        pulseaudio-utils libpulse0 alsa-utils openssh-client fastfetch \
        tmux zip unzip iproute2 dnsutils python3 &&
    sed -i "s/^# *en_US.UTF-8 UTF-8/en_US.UTF-8 UTF-8/" /etc/locale.gen &&
    locale-gen
' || fail "Could not configure Debian."

echo "$SETUP_VERSION" > "$STATE/setup-version"
say "Done! New sessions open Debian directly."
say "Audio: play a file inside Debian with 'paplay file.wav'."
say "To open plain Termux instead: touch ~/.nergence/no-autologin"
NERGENCE_SETUP
chmod 700 "$BIN/nergence-setup"

# --- nergence-session: runs at the start of every interactive session ---
printf '#!%s/bin/bash\n' "$PREFIX" > "$BIN/nergence-session"
cat >> "$BIN/nergence-session" <<'NERGENCE_SESSION'
# Finishes or updates the setup, starts the audio server and opens Debian.
# When Debian exits, you are back in plain Termux.

PREFIX="${PREFIX:-/data/data/com.termux/files/usr}"

nergence-setup   # does nothing when the setup is up to date

[ -f "$HOME/.nergence/no-autologin" ] && exit 0
[ -d "$PREFIX/var/lib/proot-distro/containers/debian/rootfs" ] || exit 0

# Audio server for Debian (PulseAudio on the device, local connections only).
pulseaudio --check 2>/dev/null || pulseaudio --start --exit-idle-time=-1 \
    --load="module-native-protocol-tcp auth-ip-acl=127.0.0.1 auth-anonymous=1" 2>/dev/null

proot-distro login debian --shared-tmp --env LANG=en_US.UTF-8
NERGENCE_SESSION
chmod 700 "$BIN/nergence-session"

# --- ~/.bashrc hook (replaces an older block, keeps the rest of the file) ---
BASHRC="$HOME/.bashrc"
touch "$BASHRC"
sed -i '/^# >>> nergence >>>$/,/^# <<< nergence <<<$/d' "$BASHRC"
cat >> "$BASHRC" <<'NERGENCE_BASHRC'
# >>> nergence >>>
# Added by Nergence. Delete this block to turn it off.
if [ -t 1 ] && command -v nergence-session >/dev/null 2>&1; then
    nergence-session
fi
# <<< nergence <<<
NERGENCE_BASHRC

if [ -n "${NERGENCE_SKIP_SETUP:-}" ]; then
    echo "[Nergence] Scripts installed. Setup skipped."
    exit 0
fi

"$BIN/nergence-setup" </dev/null || exit 1
echo
echo "[Nergence] All set. Open a new Termux session (or run: exec bash) to enter Debian."
