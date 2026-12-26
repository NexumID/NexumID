#!/bin/sh
# Revisión rápida sin SDK de Android: pruebas de lógica e interfaz + compilación contra firmas simuladas.
set -e
cd "$(dirname "$0")/.."
sh pruebas/correr.sh
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
python3 herramientas/firmas-android.py "$T/firmas"; mkdir "$T/clases"
javac -encoding UTF-8 -nowarn --release 8 -Xlint:-options -d "$T/clases" $(find "$T/firmas" nucleo/src app/src panel/src -name '*.java')
echo "Código Android: compila contra las firmas simuladas"
mkdir "$T/rapida"
javac -encoding UTF-8 --release 8 -d "$T/rapida" panel/src/main/java/cl/smartboxconnect/panel/PublicacionRapida.java pruebas/PublicacionRapidaTest.java
java -cp "$T/rapida" cl.smartboxconnect.panel.PublicacionRapidaTest
