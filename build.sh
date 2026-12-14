#!/usr/bin/env bash
# Build + sign the app. Requires: Java 11+ and curl. Works on Linux / macOS / WSL.
set -euo pipefail
cd "$(dirname "$0")"

APKTOOL_VER=2.10.0
SIGNER_VER=1.3.0
TOOLS=.tools
mkdir -p "$TOOLS" build dist

[ -f "$TOOLS/apktool.jar" ] || curl -fL -o "$TOOLS/apktool.jar" \
  "https://github.com/iBotPeaches/Apktool/releases/download/v$APKTOOL_VER/apktool_$APKTOOL_VER.jar"
[ -f "$TOOLS/uber-apk-signer.jar" ] || curl -fL -o "$TOOLS/uber-apk-signer.jar" \
  "https://github.com/patrickfav/uber-apk-signer/releases/download/v$SIGNER_VER/uber-apk-signer-$SIGNER_VER.jar"

echo "==> Building"
rm -rf build/out
java -jar "$TOOLS/apktool.jar" b app -o build/unsigned.apk

echo "==> Signing + zipalign"
SIGN_ARGS=(-a build/unsigned.apk --out build/out)
if [ -f keystore/release.jks ]; then
  : "${KS_PASS:?set KS_PASS (and optionally KS_ALIAS, KEY_PASS) to use keystore/release.jks}"
  SIGN_ARGS+=(--ks keystore/release.jks --ksAlias "${KS_ALIAS:-release}" --ksPass "$KS_PASS" --ksKeyPass "${KEY_PASS:-$KS_PASS}")
else
  echo "   (no keystore/release.jks found -> using the debug key)"
fi
java -jar "$TOOLS/uber-apk-signer.jar" "${SIGN_ARGS[@]}"

OUT=$(ls -t build/out/*.apk | head -1)
cp "$OUT" dist/murafiq-glass.apk
echo "==> Done: dist/murafiq-glass.apk"
