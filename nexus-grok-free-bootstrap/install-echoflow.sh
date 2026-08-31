#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail

APK="$HOME/storage/downloads/EchoFlow-5.2.1.apk"
URL="https://github.com/adityavardhansharma/EchoFlow/releases/download/v5.2.1/EchoFlow-5.2.1.apk"
EXPECTED="614f09ac33c7a52186135cc7f0733d9262b1cde3b079b707ed49e0ff0d98ec97"

echo "=== NEXUS GROK-LIKE FREE BOOTSTRAP ==="

if ! command -v curl >/dev/null 2>&1; then
  echo "[1/4] Installing curl..."
  pkg install -y curl
fi

if [ ! -d "$HOME/storage/downloads" ]; then
  echo "[1/4] Requesting shared-storage access..."
  termux-setup-storage || true
  echo
  echo "If Android showed a storage permission dialog, allow it and run this script again."
  exit 1
fi

echo "[2/4] Downloading official EchoFlow v5.2.1 APK..."
curl -L --fail --retry 3 --retry-delay 2 -o "$APK" "$URL"

echo "[3/4] Verifying SHA-256..."
ACTUAL="$(sha256sum "$APK" | awk '{print $1}')"
if [ "$ACTUAL" != "$EXPECTED" ]; then
  echo "FAIL: checksum mismatch"
  echo "Expected: $EXPECTED"
  echo "Actual:   $ACTUAL"
  rm -f "$APK"
  exit 2
fi

echo "PASS: checksum verified"

echo "[4/4] Opening Android package installer..."
if command -v termux-open >/dev/null 2>&1; then
  termux-open --view "$APK"
else
  echo "APK saved at: $APK"
  echo "Open Downloads in Android Files/My Files and tap EchoFlow-5.2.1.apk."
fi

echo
echo "After install:"
echo "EchoFlow -> Settings -> Web search -> EchoCrawl -> Use search with: Both"
echo "For no subscription: Settings -> Models -> On-device"
