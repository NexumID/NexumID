#!/usr/bin/env bash
# Recorre el launcher en un TV Box virtual (1920x1080) con el control remoto y guarda fotos.
set -uo pipefail
API=$1; OUT="$PWD/fotos-$API"; mkdir -p "$OUT"
SDK="${ANDROID_HOME:-$ANDROID_SDK_ROOT}"; export PATH="$SDK/cmdline-tools/latest/bin:$SDK/platform-tools:$SDK/emulator:$PATH"
export ANDROID_AVD_HOME="$HOME/avd"; mkdir -p "$ANDROID_AVD_HOME"
IMG="system-images;android-$API;google_apis;x86_64"
yes | sdkmanager --licenses >/dev/null 2>&1
sdkmanager "$IMG" "emulator" "platform-tools" >/dev/null || exit 1
echo no | avdmanager create avd -f -n tv -k "$IMG" >/dev/null
printf 'hw.lcd.width=1920\nhw.lcd.height=1080\nhw.lcd.density=320\nhw.ramSize=2048\nhw.keyboard=yes\nhw.dPad=yes\nhw.initialOrientation=landscape\n' >> "$ANDROID_AVD_HOME/tv.avd/config.ini"
emulator -avd tv -no-window -no-audio -no-boot-anim -no-snapshot -gpu swiftshader_indirect -accel on >"$OUT/emulador.txt" 2>&1 &
timeout 180 adb wait-for-device || { echo "::error::El emulador no partió"; tail -20 "$OUT/emulador.txt"; exit 1; }
for i in $(seq 1 120); do [ "$(adb shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = 1 ] && break; sleep 3; done
sleep 15; adb logcat -c
P=com.smartboxconnect.launcher; A=$P/.MainActivity
foto() { sleep "${2:-2}"; adb exec-out screencap -p > "$OUT/$1.png"; echo "foto $1: $(adb shell dumpsys window | grep -m1 mCurrentFocus | tr -d '\r')"; }
k() { for c in "$@"; do adb shell input keyevent "$c"; sleep 0.4; done; }
curl -fsSL -o tienda.apk https://github.com/NexumID/NexumID/releases/download/candidata-tienda/SBC-Tienda-Candidata.apk
curl -fsSL -o tienda19.apk https://raw.githubusercontent.com/NexumID/NexumID/main/descargas/SBC-Tienda.apk
adb install tienda.apk; adb install out/SBC-Launcher-Test.apk
adb shell am start -W -n $A; foto 01-pregunta 6
k BACK; foto 02-inicio
k HOME; foto 02b-aviso-importante; k BACK
adb shell cmd package set-home-activity $A || true
k HOME; sleep 3; k DPAD_RIGHT; foto 03-foco
k DPAD_CENTER; foto 04-agregar; k DPAD_DOWN DPAD_CENTER; foto 05-agregada
k HOME; k DPAD_RIGHT MENU; foto 06-menu-app; k HOME; foto 07-tecla-inicio
adb shell svc data disable; adb shell su 0 svc wifi disable; foto 08-sin-internet 6; adb shell su 0 svc wifi enable; adb shell svc data enable
k DPAD_LEFT; foto 09-barra; k DPAD_CENTER; foto 10-todas
k HOME DPAD_LEFT DPAD_DOWN DPAD_DOWN DPAD_CENTER; foto 11-ajustes; k DPAD_CENTER; foto 12-rendimiento
k HOME DPAD_DOWN; foto 12b-aviso; k DPAD_CENTER; foto 12c-aviso-abierto; k HOME DPAD_DOWN DPAD_RIGHT; foto 13-boxi; k DPAD_CENTER; foto 14-soporte; k DPAD_CENTER; foto 15-soporte-directo 4
k HOME; foto 16-vuelta; k DPAD_UP; foto 17-cabecera
for x in com.android.chrome com.android.settings com.google.android.youtube; do adb shell monkey -p $x -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; sleep 3; done
k HOME DPAD_UP DPAD_CENTER; foto 18-rayo 2
echo "== cuadros"; adb shell dumpsys gfxinfo $P | grep -E "Total frames|Janky|percentile" | tr -d '\r' | tee "$OUT/cuadros.txt"
echo "== memoria"; adb shell dumpsys meminfo $P | grep -E "TOTAL|Graphics|Native Heap|Java Heap" | tr -d '\r' | tee "$OUT/memoria.txt"
echo "== procesador en reposo (Boxi quieto)"; k HOME; sleep 5
pid=$(adb shell pidof $P | tr -d '\r'); a=$(adb shell cat /proc/$pid/stat | awk '{print $14+$15}'); sleep 10; b=$(adb shell cat /proc/$pid/stat | awk '{print $14+$15}'); echo "$((b-a)) centésimas de segundo en 10 s" | tee "$OUT/reposo.txt"
# Tienda actual de los clientes (sin entrada directa)
adb install -r tienda19.apk; sleep 3; k HOME DPAD_DOWN DPAD_RIGHT DPAD_CENTER; foto 19-soporte-tienda-actual
adb uninstall cl.smartboxconnect.tienda; sleep 4; k HOME; foto 20-sin-tienda; k DPAD_DOWN DPAD_RIGHT DPAD_CENTER; foto 21-soporte-sin-tienda
# Fondos: se cambia la fecha del equipo
k HOME; adb shell settings put global auto_time 0
for f in 1210:navidad 1231:anio-nuevo 0120:verano 0212:san-valentin 0510:normal 0918:fiestas-patrias 1030:halloween; do
  y=2027; adb shell "su 0 date ${f%%:*}1200$y.00" >/dev/null; adb shell su 0 am broadcast -a android.intent.action.TIME_SET >/dev/null 2>&1; foto "30-fondo-${f#*:}" 3
done
# Botón Actualizar: debe abrir la tienda. Después, sin versión nueva en el catálogo real, el aviso no debe salir
adb install -r tienda.apk; sleep 3; k HOME DPAD_DOWN DPAD_CENTER; foto 40-actualizar; k DPAD_CENTER; foto 41-abre-tienda 4
adb install -r out/SBC-Launcher.apk; adb shell pm clear $P >/dev/null; adb shell am start -W -n $A >/dev/null; sleep 12; k BACK; foto 42-version-oficial 4
adb logcat -d > "$OUT/registro.txt"
grep -E "FATAL EXCEPTION|ANR in" -A12 "$OUT/registro.txt" | grep -A12 -E "smartboxconnect|FATAL" | head -40
if grep -A3 "FATAL EXCEPTION" "$OUT/registro.txt" | grep -q "$P"; then echo "::error::El launcher se cerró"; exit 1; fi
if grep -q "ANR in $P" "$OUT/registro.txt"; then echo "::error::El launcher se congeló"; exit 1; fi
echo "Sin cierres del launcher"
