#!/bin/bash
# Instala el APK en un emulador, espera la portada, entra a jugar y revisa que no se caiga
APK=boxi-cronicas-0.1.0.apk; PK=cl.smartboxconnect.boxicronicas
adb install -r $APK || exit 1
adb logcat -c; adb shell am start -W -n $PK/.MainActivity
ver(){ adb shell uiautomator dump /sdcard/u.xml >/dev/null 2>&1; adb shell cat /sdcard/u.xml 2>/dev/null; }
esperar(){ for i in $(seq 40); do X=$(ver); if echo "$X" | grep -q "$1"; then echo "VISTO: $1 (intento $i)"; return 0; fi; sleep 5; done; echo "NO APARECE: $1"; return 1; }
F=0
if esperar "Nueva partida"; then
  B=$(echo "$X" | tr '>' '\n' | grep "Nueva partida" | grep -o 'bounds="[^"]*"' | head -1 | grep -o '[0-9]*' | tr '\n' ' '); set -- $B
  echo "boton: $B"; adb shell input tap $((($1+$3)/2)) $((($2+$4)/2))
  esperar "Habla con Nora" || F=1; sleep 8
else F=1; fi
echo "TEXTOS:"; ver | grep -o 'text="[^"]\+"' | head -30
echo "PROCESO: $(adb shell pidof $PK)"
echo "PANTALLA: $(adb shell dumpsys window displays | grep -m1 -o 'cur=[0-9x]*')"
echo "REGISTRO:"; adb logcat -d | grep -E "chromium|FATAL|AndroidRuntime|WebGL" | tail -25
adb exec-out screencap -p > pantalla.png
adb shell pidof $PK >/dev/null || F=1
exit $F
