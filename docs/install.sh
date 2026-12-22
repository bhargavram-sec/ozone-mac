#!/usr/bin/env bash
set -euo pipefail

VERSION="1.0.0"
DMG_URL="https://github.com/bhargavram-sec/ozone-mac/releases/download/v${VERSION}/Ozone-${VERSION}.dmg"
TMP_DMG="$(mktemp /tmp/Ozone-XXXXXX.dmg)"
MOUNT_DIR="$(mktemp -d /tmp/OzoneMount-XXXXXX)"

cleanup() {
  hdiutil detach "$MOUNT_DIR" -quiet 2>/dev/null || true
  rm -rf "$TMP_DMG" "$MOUNT_DIR"
}
trap cleanup EXIT

echo "==> Downloading Ozone v${VERSION}..."
curl -fL "$DMG_URL" -o "$TMP_DMG"

echo "==> Mounting disk image..."
hdiutil attach "$TMP_DMG" -mountpoint "$MOUNT_DIR" -nobrowse -quiet

echo "==> Installing Ozone.app to /Applications..."
killall Ozone 2>/dev/null || true
rm -rf /Applications/Ozone.app
cp -R "$MOUNT_DIR/Ozone.app" /Applications/Ozone.app
xattr -cr /Applications/Ozone.app 2>/dev/null || true

echo "==> Launching Ozone..."
open /Applications/Ozone.app

echo ""
echo "✓ Ozone v${VERSION} installed to /Applications/Ozone.app!"
echo "  Look for the concentric ring (◎) icon in your menu bar,"
echo "  and enable Ozone in System Settings -> Privacy & Security -> Accessibility."
