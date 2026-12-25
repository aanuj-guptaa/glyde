#!/bin/sh
# Installs (or updates) Glyde in /Applications.
#   curl -fsSL https://aanuj-guptaa.github.io/glyde/i | sh
# Source and downloads: https://github.com/aanuj-guptaa/glyde
set -e

URL="https://github.com/aanuj-guptaa/glyde/releases/latest/download/Glyde.dmg"

if [ "$(uname -m)" != "arm64" ]; then
  echo "Glyde needs a Mac with Apple silicon (M1 or newer). Intel Macs are planned for later."
  exit 1
fi
if [ "$(sw_vers -productVersion | cut -d. -f1)" -lt 14 ]; then
  echo "Glyde needs macOS 14 Sonoma or later."
  exit 1
fi

DEST="/Applications"
[ -w "$DEST" ] || { DEST="$HOME/Applications"; mkdir -p "$DEST"; }

TMP="$(mktemp -d)"
cleanup() { hdiutil detach -quiet "$TMP/mnt" 2>/dev/null || true; rm -rf "$TMP"; }
trap cleanup EXIT

echo "Downloading Glyde…"
curl -fL --progress-bar -o "$TMP/Glyde.dmg" "$URL"
hdiutil attach -nobrowse -quiet -mountpoint "$TMP/mnt" "$TMP/Glyde.dmg"

pkill -x Glyde 2>/dev/null && sleep 1 || true
rm -rf "$DEST/Glyde.app"
ditto "$TMP/mnt/Glyde.app" "$DEST/Glyde.app"
xattr -cr "$DEST/Glyde.app" 2>/dev/null || true

echo "Installed Glyde in $DEST."
echo "Opening it now. Allow Accessibility when it asks (after an update, switch Glyde off and on again there)."
open "$DEST/Glyde.app"
