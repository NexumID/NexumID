#!/bin/sh
# Compila y prueba la lógica y la interfaz en un PC, sin Android.
cd "$(dirname "$0")/.." && rm -rf /tmp/out && mkdir -p /tmp/out && javac -encoding UTF-8 -nowarn -d /tmp/out $(find nucleo/src pruebas -name '*.java') && java ${BIOS:+-Dbios="$BIOS"} -Djava.awt.headless=true -cp /tmp/out:nucleo/src/main/resources Pruebas
