#!/bin/bash
set -euo pipefail
dest=$(realpath "$1")
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
sdk="$TOOLS/sdk/android.jar"
mkdir "$tmp/classes" "$tmp/assets"
cp index.html "$tmp/assets"
java -jar "$TOOLS/ecj.jar" -proc:none -1.8 -cp "$sdk" -d "$tmp/classes" Panel.java
"$BT/d8" --min-api 24 --lib "$sdk" --output "$tmp" "$tmp"/classes/cl/nexumid/panel/sbc/*.class
"$BT/aapt2" compile --dir res -o "$tmp/res.zip"
"$BT/aapt2" link -I "$sdk" -A "$tmp/assets" --manifest AndroidManifest.xml -o "$tmp/app.apk" "$tmp/res.zip"
(cd "$tmp" && zip -q app.apk classes.dex)
"$BT/zipalign" -f 4 "$tmp/app.apk" "$tmp/aligned.apk"
"$BT/apksigner" sign --ks "$KEYSTORE" --ks-key-alias nexumid --ks-pass "file:$PASSFILE" --out "$dest" "$tmp/aligned.apk"
"$BT/apksigner" verify --print-certs "$dest"
