#!/bin/bash
set -eu
set -o pipefail
d=$(cd "$(dirname "$0")" && pwd)
: "${TOOLS:?Absolute path to tools}" "${BT:?Absolute path to Android Build Tools}" "${KEYSTORE:?}" "${PASSFILE:?}"
echo "66a4a2c57287c7e548022f62d46c6caef611b7b0447510bf9ea46fa8c5c3fde0  $1" | sha256sum -c -
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
java -jar "$TOOLS/apk.jar" d -f "$1" -o "$tmp/base"
python3 "$d/patch.py" "$tmp/base"
# Segundo motor de video (libVLC, LGPL 2.1), solo para lo que el motor normal no puede abrir.
unzip -q "$TOOLS/libvlc.aar" -d "$tmp/vlc"
for abi in armeabi-v7a arm64-v8a; do cp "$tmp/vlc/jni/$abi"/*.so "$tmp/base/lib/$abi/"; done
mkdir "$tmp/classes" "$tmp/stubs" "$tmp/dex"
# Firmas de las clases ofuscadas de la base: solo para compilar, no van en el APK.
find "$d/stubs" -name '*.java' > "$tmp/stubs.txt"
java -jar "$TOOLS/ecj.jar" -proc:none -nowarn -1.8 -cp "$TOOLS/android.jar" -d "$tmp/stubs" @"$tmp/stubs.txt"
java -jar "$TOOLS/ecj.jar" -proc:none -1.8 -cp "$TOOLS/android.jar:$TOOLS/json.jar:$tmp/stubs:$tmp/vlc/classes.jar" -nowarn -d "$tmp/classes" "$d/Season.java" "$d/Watch.java" "$d/Priv.java" "$d/Vlc.java" "$d/Descargas.java" "$d/Pistas.java" "$d/Cartel.java"
"$BT/d8" --release --min-api 21 --lib "$TOOLS/sdk/android.jar" --classpath "$tmp/stubs" --output "$tmp/dex" "$tmp"/classes/cl/nexumid/*.class "$tmp/vlc/classes.jar"
cp "$tmp/dex/classes.dex" "$tmp/base/classes2.dex"
java -jar "$TOOLS/apk.jar" b "$tmp/base" -o "$tmp/base.apk"
unzip -t "$tmp/base.apk" classes2.dex
"$BT/zipalign" -f -p 4 "$tmp/base.apk" "$tmp/aligned.apk"
"$BT/apksigner" sign --ks "$KEYSTORE" --ks-key-alias nexumid --ks-pass "file:$PASSFILE" --out "$2" "$tmp/aligned.apk"
"$BT/apksigner" verify --print-certs "$2"
