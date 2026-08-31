#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
APK="${1:-$HOME/storage/downloads/EchoFlow-5.2.1.apk}"
EXPECTED="614f09ac33c7a52186135cc7f0733d9262b1cde3b079b707ed49e0ff0d98ec97"

if [ ! -f "$APK" ]; then
  echo "Not found: $APK"
  exit 1
fi

ACTUAL="$(sha256sum "$APK" | awk '{print $1}')"
echo "Expected: $EXPECTED"
echo "Actual:   $ACTUAL"
[ "$ACTUAL" = "$EXPECTED" ] && echo "PASS" || { echo "FAIL"; exit 2; }
