#!/usr/bin/env bash
# Compila BoxiHub sin Gradle. Uso: compilar.sh salida.apk [pruebas]
# Firma con KS (archivo), KS_ALIAS y KS_PASS.
# Necesita libs/puente.aar (../puente/compilar.sh). Con PAQUETE y NOMBRE sale una app aparte,
# que se instala al lado de la normal.
set -euo pipefail
SALIDA=$(realpath -m "$1"); MODO="${2:-}"
cd "$(dirname "$0")"
SDK="${ANDROID_HOME:-$ANDROID_SDK_ROOT}"
BT="$SDK/build-tools/$(ls "$SDK/build-tools" | grep -E '^[0-9.]+$' | sort -V | tail -1)"
PLAT="$SDK/platforms/android-35/android.jar"
T=$(mktemp -d)
mkdir -p "$T/clases" "$T/dex" "$T/assets"
cp -r assets/. "$T/assets/"
# Biblioteca oficial de Android para que las páginas de la nube usen la red integrada
WK=libs/webkit-1.8.0.aar
[ -f $WK ] || curl -fsSL --retry 4 -o $WK https://dl.google.com/android/maven2/androidx/webkit/webkit/1.8.0/webkit-1.8.0.aar
echo "a1981daa8bf84236997c43b184e0300099220b89e74b6581eb468ba37c744579  $WK" | sha256sum -c
unzip -q $WK classes.jar -d "$T/webkit"
unzip -q libs/puente.aar classes.jar 'jni/*' -d "$T/puente"
cp AndroidManifest.xml "$T/AndroidManifest.xml"
[ -z "${NOMBRE:-}" ] || sed -i "s/android:label=\"BoxiHub\"/android:label=\"$NOMBRE\"/" "$T/AndroidManifest.xml"
# Panel de clientes de NexumID IPTV: siempre el mismo que está en el repositorio
cp ../../nexumid-iptv/panel/index.html "$T/assets/iptv.html"
"$BT/aapt2" compile --dir res -o "$T/res.zip"
"$BT/aapt2" link --java "$T/gen" -o "$T/a.apk" -I "$PLAT" --manifest "$T/AndroidManifest.xml" ${PAQUETE:+--rename-manifest-package "$PAQUETE"} "$T/res.zip" -A "$T/assets" \
  --min-sdk-version 26 --target-sdk-version 35 --version-code "${VERSION_CODE:-1}" --version-name "${VERSION_NAME:-1.0.0}" ${MODO:+--debug-mode}
javac -encoding UTF-8 -Xlint:-options -source 8 -target 8 -cp "$PLAT:$BT/core-lambda-stubs.jar:$T/puente/classes.jar:$T/webkit/classes.jar" -d "$T/clases" $(find src "$T/gen" -name '*.java')
"$BT/d8" --min-api 26 --lib "$PLAT" --output "$T/dex" $(find "$T/clases" -name '*.class') "$T/puente/classes.jar" "$T/webkit/classes.jar"
(cd "$T/dex" && zip -q ../a.apk classes.dex)
# Teléfonos de 64 y 32 bits; el emulador de las pruebas usa además x86_64
mkdir "$T/lib"
for a in arm64-v8a armeabi-v7a ${MODO:+x86_64}; do cp -r "$T/puente/jni/$a" "$T/lib/$a"; done
(cd "$T" && zip -qr a.apk lib)
"$BT/zipalign" -f -p 4 "$T/a.apk" "$T/b.apk"
"$BT/apksigner" sign --ks "$KS" --ks-key-alias "$KS_ALIAS" --ks-pass env:KS_PASS --key-pass env:KS_PASS --out "$SALIDA" "$T/b.apk"
"$BT/apksigner" verify --print-certs "$SALIDA" | grep SHA-256
"$BT/aapt2" dump badging "$SALIDA" | grep -E "^package|targetSdk"
