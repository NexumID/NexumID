#!/usr/bin/env bash
set -euo pipefail

BASELINE="${1:?Uso: compare_apks.sh baseline.apk protected.apk}"
PROTECTED="${2:?Uso: compare_apks.sh baseline.apk protected.apk}"
OUT="${3:-artifacts/comparison}"

rm -rf "$OUT"
mkdir -p "$OUT/baseline" "$OUT/protected"

apktool d -f "$BASELINE" -o "$OUT/baseline" >/dev/null
apktool d -f "$PROTECTED" -o "$OUT/protected" >/dev/null
unzip -l "$BASELINE" > "$OUT/baseline-files.txt"
unzip -l "$PROTECTED" > "$OUT/protected-files.txt"
diff -u "$OUT/baseline-files.txt" "$OUT/protected-files.txt" > "$OUT/archive-diff.txt" || true
diff -ru "$OUT/baseline" "$OUT/protected" > "$OUT/decoded-diff.txt" || true

echo "Comparación creada en: $OUT"
echo "Revisa: archive-diff.txt, decoded-diff.txt y las carpetas baseline/protected"

