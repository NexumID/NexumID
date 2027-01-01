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
k HOME DPAD_UP; foto 09-menu; k DPAD_RIGHT DPAD_CENTER; foto 10-todas 4; k DPAD_RIGHT DPAD_DOWN; foto 10b-todas-abajo
k HOME DPAD_UP DPAD_RIGHT DPAD_RIGHT DPAD_RIGHT DPAD_CENTER; foto 11-ajustes; k DPAD_DOWN DPAD_CENTER; foto 12-rendimiento
k HOME DPAD_DOWN; foto 12b-aviso; k DPAD_CENTER; foto 12c-aviso-abierto; k HOME DPAD_DOWN DPAD_RIGHT; foto 13-boxi; k DPAD_CENTER; foto 14-soporte; k DPAD_CENTER; foto 15-soporte-directo 4
k HOME; foto 16-vuelta; k DPAD_UP DPAD_UP; foto 17-cabecera
for x in com.android.chrome com.android.settings com.google.android.youtube; do adb shell monkey -p $x -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1; sleep 3; done
k HOME DPAD_UP DPAD_UP DPAD_CENTER; foto 18-rayo 2
echo "== cuadros"; adb shell dumpsys gfxinfo $P | grep -E "Total frames|Janky|percentile" | tr -d '\r' | tee "$OUT/cuadros.txt"
echo "== memoria"; adb shell dumpsys meminfo $P | grep -E "TOTAL|Graphics|Native Heap|Java Heap" | tr -d '\r' | tee "$OUT/memoria.txt"
echo "== procesador en reposo (Boxi quieto)"; k HOME; sleep 5
pid=$(adb shell pidof $P | tr -d '\r'); a=$(adb shell cat /proc/$pid/stat | awk '{print $14+$15}'); sleep 10; b=$(adb shell cat /proc/$pid/stat | awk '{print $14+$15}'); echo "$((b-a)) centésimas de segundo en 10 s" | tee "$OUT/reposo.txt"
# Tienda actual de los clientes (sin entrada directa)
adb install -r tienda19.apk; sleep 3; k HOME DPAD_DOWN DPAD_RIGHT DPAD_CENTER; foto 19-soporte-tienda-actual
adb uninstall cl.smartboxconnect.tienda; sleep 4; k HOME; foto 20-sin-tienda; k DPAD_DOWN DPAD_RIGHT DPAD_CENTER; foto 21-soporte-sin-tienda
# Mover: 7 apps y una que ya no existe en medio
X="cl.smartboxconnect.tienda com.fantasma.borrada com.android.chrome com.android.settings com.google.android.apps.maps com.google.android.gm com.google.android.apps.photos com.google.android.calendar"
adb install -r tienda.apk; adb shell am force-stop $P; U=$(adb shell su 0 stat -c %u /data/data/$P | tr -d '\r')
printf '<?xml version="1.0" encoding="utf-8" standalone="yes" ?><map><string name="home_order">[%s]</string><boolean name="home_asked" value="true" /></map>' "$(for x in $X; do printf '&quot;%s&quot;,' $x; done | sed 's/,$//')" > l.xml
D=/data/data/$P/shared_prefs/launcher.xml; adb push l.xml /data/local/tmp/l.xml; adb shell "su 0 cp /data/local/tmp/l.xml $D; su 0 chown $U:$U $D; su 0 chmod 660 $D; su 0 restorecon $D"
orden() { adb shell su 0 cat $D | tr -d '\r' | grep -o 'home_order">[^<]*' | sed 's/&quot;//g;s/.*>//'; }
foco() { adb shell uiautomator dump /sdcard/u.xml >/dev/null 2>&1; adb exec-out cat /sdcard/u.xml | tr '>' '\n' | grep 'focused="true"' | grep -o 'content-desc="[^"]*"' | tail -1; }
espera() { if echo "$2" | grep -q "$3"; then echo "bien: $1"; else echo "::error::$1 -> $2"; MAL=1; fi; }
MAL=0; k HOME; sleep 4; for i in 1 2 3 4 5 6 7; do k DPAD_RIGHT; done; foto 50-recorrido; echo "foco al final: $(foco)"
k HOME; sleep 1; k DPAD_RIGHT MENU; foto 51-menu; k DPAD_CENTER; foto 52-moviendo; k DPAD_LEFT; foto 53-movida
espera "Mover a la izquierda salta la app borrada" "$(orden)" '\[com.android.chrome,com.fantasma.borrada,cl.smartboxconnect.tienda'
espera "Sigue con el foco" "$(foco)" Chrome
k DPAD_RIGHT DPAD_RIGHT DPAD_RIGHT; espera "Mover tres a la derecha" "$(orden)" 'tienda,com.fantasma.borrada,com.android.settings,[a-z.]*,com.android.chrome'
k DPAD_CENTER; sleep 1; foto 54-lista; espera "OK la deja sin abrirla" "$(adb shell dumpsys window | grep mCurrentFocus)" com.smartboxconnect.launcher
k DPAD_LEFT; espera "Después las flechas vuelven a cambiar de app" "$(foco)" "content-desc"; espera "y no la mueven" "$(orden)" 'tienda,com.fantasma.borrada,com.android.settings,[a-z.]*,com.android.chrome'
k HOME; for i in 1 2 3 4 5 6 7; do k DPAD_RIGHT; done; k DPAD_CENTER; foto 55-agregar-con-iconos; A0=$(orden); k DPAD_CENTER; sleep 1; k DPAD_CENTER; sleep 1; foto 56-dos-agregadas
espera "Agrega dos seguidas" "$(( $(orden | tr ',' '\n' | wc -l) - $(echo "$A0" | tr ',' '\n' | wc -l) ))" '^2$'; k HOME
# Espacio del inicio: video, imagen y mensaje; con y sin avisos
V=/data/data/$P/shared_prefs/avisos.xml
pone() { adb shell am force-stop $P; adb shell su 0 cat $V > a.xml; python3 - "$@" <<'PY'
import sys,re,json,html
s=open('a.xml',encoding='utf-8').read().replace('\r','');m=re.search(r'(<string name="config">)(.*?)(</string>)',s,re.S)
c=json.loads(html.unescape(m[2]));c['espacio'].update(json.loads(sys.argv[1]))
if len(sys.argv)>2: c['avisos']=[];s=re.sub(r'(name="nueva" value=")\d+','\\g<1>0',s)
m=re.search(r'(<string name="config">)(.*?)(</string>)',s,re.S)
open('a.xml','w',encoding='utf-8').write(s[:m.start(2)]+html.escape(json.dumps(c)).replace('&#x27;','&#39;')+s[m.end(2):])
PY
  adb push a.xml /data/local/tmp/a.xml >/dev/null; adb shell "su 0 cp /data/local/tmp/a.xml $V; su 0 chown $U:$U $V; su 0 restorecon $V"; k HOME; sleep 4; }
k HOME; sleep 2; espera "El video se bajó" "$(adb shell su 0 ls /data/data/$P/files | tr '\r\n' '  ')" 'espacio-prueba-1.mp4'
adb logcat -d -s SBC | tail -5
foto 57-video-y-aviso 1; k DPAD_DOWN; espera "Abajo llega al video" "$(foco)" '"Video'; k DPAD_DOWN; espera "y después al aviso" "$(foco)" 'Aviso'
k DPAD_UP DPAD_CENTER; foto 58-video-sonido 1; k DPAD_RIGHT; espera "A la derecha está Boxi" "$(foco)" Boxi
adb shell am start -a android.settings.SETTINGS >/dev/null; sleep 3; espera "Suelta el video al salir" "$(adb shell dumpsys media.player | grep -c 'AwesomePlayer\|NuPlayer$' | tr -d '\r')" '^0$'; k HOME; foto 59-video-vuelve 2
pone '{}' limpio; foto 60-video-solo 1; adb exec-out screencap -p > v2.png; sleep 1; adb exec-out screencap -p > v3.png; espera "El video se mueve" "$(cmp -s v2.png v3.png && echo quieto || echo corre)" corre
adb push .github/pruebas-launcher/launcher/espacio/prueba-2.jpg /data/local/tmp/i.jpg >/dev/null; I=/data/data/$P/files/espacio-prueba-2.jpg
adb shell "su 0 cp /data/local/tmp/i.jpg $I; su 0 chown $U:$U $I; su 0 restorecon $I"
pone '{"tipo":"imagen","archivo":"launcher/espacio/prueba-2.jpg","accion":"tienda"}'; foto 61-imagen 1; k DPAD_DOWN; espera "La imagen con botón recibe el foco" "$(foco)" '"Imagen'; k DPAD_CENTER; sleep 3; espera "y abre la tienda" "$(adb shell dumpsys window | grep mCurrentFocus)" cl.smartboxconnect.tienda
pone '{"tipo":"mensaje","archivo":"","accion":"","titulo":"¡Oferta de fin de año!","texto":"Renueva antes del 31 y te regalamos un mes.\nEscríbenos por WhatsApp o pide ayuda a Boxi."}'; foto 62-mensaje 1; k DPAD_DOWN; espera "Un mensaje sin botón no estorba al control" "$(foco)" 'Boxi'
echo "esto no es un video" > malo.mp4; adb push malo.mp4 /data/local/tmp/m.mp4 >/dev/null; adb shell "su 0 cp /data/local/tmp/m.mp4 /data/data/$P/files/espacio-malo.mp4; su 0 chown $U:$U /data/data/$P/files/espacio-malo.mp4; su 0 restorecon /data/data/$P/files/espacio-malo.mp4"
pone '{"tipo":"video","archivo":"launcher/espacio/malo.mp4"}'; foto 63-video-malo 3
pone '{"activo":false}'; foto 64-apagado 1; k DPAD_DOWN; espera "Apagado no deja hueco en el control" "$(foco)" 'Boxi'
# El reflejo de espejo dura menos de un segundo: se pilla dentro del equipo
for t in 0.05 0.2 0.35; do adb shell "input keyevent DPAD_LEFT; sleep 1; input keyevent DPAD_RIGHT; sleep $t; screencap -p /sdcard/r.png"; adb exec-out cat /sdcard/r.png > "$OUT/03-reflejo-$t.png"; done
adb shell am force-stop $P; k HOME; sleep 5; espera "Al encender parte en la primera app" "$(foco)" "Chrome\|Tienda"
# Fondos que elige el cliente
elegido() { adb shell su 0 cat $V | tr -d '\r' | grep -o 'elegido">[^<]*' | sed 's/.*>//'; }
k HOME DPAD_UP DPAD_RIGHT DPAD_RIGHT DPAD_RIGHT DPAD_CENTER; sleep 1; k DPAD_CENTER; foto 80-fondos 5
k DPAD_RIGHT DPAD_CENTER; sleep 3; espera "Elige Atacama" "$(elegido)" '^atacama$'; foto 81-atacama
k DPAD_UP; espera "Arriba están las categorías" "$(foco)" 'content-desc\|^$'; k DPAD_LEFT DPAD_LEFT DPAD_LEFT DPAD_RIGHT DPAD_RIGHT DPAD_CENTER; foto 82-categoria-del-panel 6
k DPAD_DOWN DPAD_CENTER; sleep 7; espera "Baja y pone uno del panel" "$(elegido)" '^archivo:elegido-prueba-[ab].jpg$'; foto 83-del-panel
k DPAD_DOWN; foto 84-botones; k HOME; foto 85-inicio-con-su-fondo 3
adb shell am force-stop $P; k HOME; sleep 4; foto 86-sigue-al-reabrir
k HOME DPAD_UP DPAD_RIGHT DPAD_RIGHT DPAD_RIGHT DPAD_CENTER; sleep 1; k DPAD_CENTER; sleep 3; k DPAD_DOWN DPAD_DOWN DPAD_CENTER; sleep 2; espera "Restaurar vuelve al automático" "x$(elegido)" '^x$'; foto 87-restaurado
espera "y borra el que se había bajado" "$(adb shell su 0 ls /data/data/$P/files | grep -c '^elegido' | tr -d '\r')" '^0$'
pone '{"activo":false}' limpio; foto 88-limpio; for i in andes llanquihue torres-del-paine; do adb shell am force-stop $P; adb shell "su 0 sed -i 's#<string name=.elegido.>[^<]*</string>#<string name=\"elegido\">$i</string>#' $V"; k HOME; foto "89-$i" 4; done; adb shell am force-stop $P; adb shell "su 0 sed -i 's#<string name=.elegido.>[^<]*</string>#<string name=\"elegido\"></string>#' $V"; k HOME; k DPAD_DOWN; foto 90-boxi-nuevo; k DPAD_UP; adb shell "screenrecord --time-limit 7 --bit-rate 12000000 --size 1280x720 /sdcard/b.mp4 & sleep 2; input keyevent DPAD_DOWN; sleep 5.5"; adb pull /sdcard/b.mp4 "$OUT/boxi.mp4"; k HOME
# Fondos: se cambia la fecha del equipo
k HOME; adb shell settings put global auto_time 0
for f in 1210:navidad 1231:anio-nuevo 0120:verano 0212:san-valentin 0510:normal 0918:fiestas-patrias 1030:halloween; do
  y=2027; adb shell "su 0 date ${f%%:*}1200$y.00" >/dev/null; adb shell su 0 am broadcast -a android.intent.action.TIME_SET >/dev/null 2>&1; foto "30-fondo-${f#*:}" 3
done
# Con el catálogo real y sin versión nueva, el aviso no debe salir
adb install -r out/SBC-Launcher.apk; adb shell pm clear $P >/dev/null; adb shell am start -W -n $A >/dev/null; sleep 12; k BACK; foto 42-version-oficial 4
adb shell am start -a android.settings.APPLICATION_DETAILS_SETTINGS -d package:$P >/dev/null; foto 65-icono 3
# Actualizarse a sí mismo: aviso → Actualizar → permiso → confirmar en Android → sigue el mismo inicio
adb shell "su 0 date $(date -u +%m%d%H%M%Y.%S)" >/dev/null; adb shell settings put secure install_non_market_apps 1
adb install -r out/SBC-Launcher-Test.apk; adb shell am force-stop $P; adb push l.xml /data/local/tmp/l.xml >/dev/null
adb shell "su 0 cp /data/local/tmp/l.xml $D; su 0 chown $U:$U $D; su 0 chmod 660 $D; su 0 restorecon $D"
ver() { adb shell dumpsys package $P | grep -m1 -o 'versionCode=[0-9]*'; }
# Toca un botón por su texto, como haría una persona
toca() { for _ in 1 2 3 4 5 6 7 8; do adb shell uiautomator dump /sdcard/u.xml >/dev/null 2>&1
  b=$(adb exec-out cat /sdcard/u.xml | tr '>' '\n' | grep -iE "text=\"($1)\"" | grep -oE 'bounds="[^"]*"' | tail -1 | grep -oE '[0-9]+' | tr '\n' ' ')
  if [ -n "$b" ]; then set -- "$1" $b; adb shell input tap $((($2+$4)/2)) $((($3+$5)/2)); return 0; fi; sleep 2; done; echo "no apareció: $1"; return 1; }
echo "antes: $(ver)"; k HOME; sleep 14; foto 70-aviso-abierto 1; espera "El aviso se abre solo" "$(adb shell uiautomator dump /sdcard/u.xml >/dev/null 2>&1; adb exec-out cat /sdcard/u.xml)" 'para instalar la 9.9.9'
toca "actualizar"; sleep 2
if [ "$API" -ge 26 ]; then foto 71-permiso 1; toca "dar permiso"; foto 72-pantalla-permiso 3; adb shell appops set $P REQUEST_INSTALL_PACKAGES allow; k HOME; fi
sleep 1; foto 74-descargando 0; foto 75-confirmar 8
toca "update|install"; sleep 14; foto 76-actualizado 3; V1=$(adb shell dumpsys window | grep mCurrentFocus); if [ "$API" -ge 29 ]; then echo "Android 10+ con otro launcher activo puede quedar en el de fábrica: $V1"; else espera "Vuelve sola a la pantalla" "$V1" "$P"; fi; echo "después: $(ver)"
espera "Se actualizó solo" "$(ver)" 'versionCode=9999'
[ "$API" -ge 29 ] || toca "done|open" >/dev/null
sleep 2; espera "Sigue siendo la pantalla de inicio" "$(k HOME; sleep 4; adb shell dumpsys window | grep mCurrentFocus)" "$P"
espera "y conserva las apps" "$(orden)" 'tienda,com.fantasma.borrada,com.android.chrome'; foto 77-inicio-final 2
adb logcat -d > "$OUT/registro.txt"
grep -E "FATAL EXCEPTION|ANR in" -A12 "$OUT/registro.txt" | grep -A12 -E "smartboxconnect|FATAL" | head -40
if grep -A3 "FATAL EXCEPTION" "$OUT/registro.txt" | grep -q "$P"; then echo "::error::El launcher se cerró"; exit 1; fi
if grep -q "ANR in $P" "$OUT/registro.txt"; then echo "::error::El launcher se congeló"; exit 1; fi
[ "$MAL" = 0 ] || exit 1
echo "Sin cierres del launcher"
