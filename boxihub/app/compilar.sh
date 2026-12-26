#!/usr/bin/env bash
# Compila BoxiHub sin Gradle. Uso: compilar.sh salida.apk [pruebas]
# Firma con KS (archivo), KS_ALIAS y KS_PASS.
set -euo pipefail
SALIDA=$(realpath -m "$1"); MODO="${2:-}"
cd "$(dirname "$0")"
SDK="${ANDROID_HOME:-$ANDROID_SDK_ROOT}"
BT="$SDK/build-tools/$(ls "$SDK/build-tools" | grep -E '^[0-9.]+$' | sort -V | tail -1)"
PLAT="$SDK/platforms/android-35/android.jar"
T=$(mktemp -d)
mkdir -p "$T/clases" "$T/dex" "$T/assets"
cp -r assets/. "$T/assets/"
# Panel de clientes de NexumID IPTV: siempre el mismo que está en el repositorio
cp ../../nexumid-iptv/panel/index.html "$T/assets/iptv.html"
"$BT/aapt2" compile --dir res -o "$T/res.zip"
"$BT/aapt2" link --java "$T/gen" -o "$T/a.apk" -I "$PLAT" --manifest AndroidManifest.xml "$T/res.zip" -A "$T/assets" \
  --min-sdk-version 26 --target-sdk-version 35 --version-code "${VERSION_CODE:-1}" --version-name "${VERSION_NAME:-1.0.0}" ${MODO:+--debug-mode}
javac -encoding UTF-8 -Xlint:-options -source 8 -target 8 -cp "$PLAT:$BT/core-lambda-stubs.jar" -d "$T/clases" $(find src "$T/gen" -name '*.java')
"$BT/d8" --min-api 26 --lib "$PLAT" --output "$T/dex" $(find "$T/clases" -name '*.class')
(cd "$T/dex" && zip -q ../a.apk classes.dex)
"$BT/zipalign" -f -p 4 "$T/a.apk" "$T/b.apk"
"$BT/apksigner" sign --ks "$KS" --ks-key-alias "$KS_ALIAS" --ks-pass env:KS_PASS --key-pass env:KS_PASS --out "$SALIDA" "$T/b.apk"
"$BT/apksigner" verify --print-certs "$SALIDA" | grep SHA-256
"$BT/aapt2" dump badging "$SALIDA" | grep -E "^package|targetSdk"
