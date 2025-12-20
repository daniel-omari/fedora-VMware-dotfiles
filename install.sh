#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🔊 Fedora VMware PipeWire audio installer"

# --- VMware detection ---
if ! systemd-detect-virt | grep -qi vmware; then
  echo "❌ Not running under VMware. Exiting safely."
  exit 0
fi

echo "✅ VMware detected"

# --- Paths ---
SRC_PW="$SCRIPT_DIR/pipewire/pipewire.conf.d/99-vmware.conf"
SRC_WP="$SCRIPT_DIR/wireplumber/wireplumber.conf.d/50-vmware-alsa.conf"

DST_PW="$HOME/.config/pipewire/pipewire.conf.d"
DST_WP="$HOME/.config/wireplumber/wireplumber.conf.d"

# --- Create directories ---
mkdir -p "$DST_PW"
mkdir -p "$DST_WP"

# --- Install configs ---
echo "📁 Installing PipeWire override"
cp "$SRC_PW" "$DST_PW/"

echo "📁 Installing WirePlumber override"
cp "$SRC_WP" "$DST_WP/"

# --- Restart audio ---
echo "🔄 Restarting PipeWire services"
systemctl --user restart pipewire pipewire-pulse wireplumber

echo "🎉 Done! VMware audio fix applied."
echo "ℹ️ If audio was playing, restart the app or re-login."
