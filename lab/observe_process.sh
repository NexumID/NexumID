#!/usr/bin/env bash
set -euo pipefail

PKG="${1:-com.example.dptlab}"
OUT="${2:-artifacts/observations}"
mkdir -p "$OUT"
PID="$(adb shell pidof "$PKG" | tr -d '\r')"
test -n "$PID" || { echo "Proceso no encontrado: $PKG" >&2; exit 1; }

adb shell dumpsys meminfo "$PID" > "$OUT/meminfo-$PID.txt"
adb shell cat "/proc/$PID/maps" > "$OUT/maps-$PID.txt"
adb shell getprop ro.build.version.release > "$OUT/android-version.txt"
adb shell getprop ro.product.cpu.abilist > "$OUT/abis.txt"

echo "PID: $PID"
echo "Resultados guardados en: $OUT"
echo "No se ha realizado ningún volcado de memoria ni extracción de código."

