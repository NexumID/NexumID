#!/usr/bin/env bash
# Lo llama GitHub Actions con el emulador ya encendido
set -u
python3 humo/servidor.py 2283 > servidor.log 2>&1 &
S=$!
sleep 2
python3 humo/probar.py "$1" "$2"; R=$?
mkdir -p capturas; cp servidor.log capturas/
[ -e capturas/logcat.txt ] || adb logcat -d > capturas/logcat.txt
kill $S
exit $R
