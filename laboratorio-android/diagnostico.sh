#!/usr/bin/env bash
set -euo pipefail
umask 077
cd "$(dirname "$0")"
adb get-state >/dev/null
mkdir -p diagnosticos
out=$(mktemp -d diagnosticos/sesion.XXXXXXXX)
for prop in ro.build.version.sdk ro.product.cpu.abilist; do
    echo "$prop $(adb shell getprop "$prop")"
done > "$out/equipo.log"
adb shell getconf PAGE_SIZE >> "$out/equipo.log"
adb logcat -b crash -d -t 400 > "$out/cierres.log"
echo "Informe local en $out. Puede incluir otras apps. Revisa y oculta datos personales antes de compartir."
