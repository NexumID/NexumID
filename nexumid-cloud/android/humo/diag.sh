set -u
python3 humo/servidor.py 2283 > servidor.log 2>&1 &
(adb logcat > /tmp/lc.txt 2>&1) &
(while true; do echo "$(date +%T) $(free -m | sed -n 2p) $(ps -eo rss,comm --sort=-rss | sed -n 2p)"; sleep 2; done > /tmp/mem.txt) &
sleep 2
timeout 420 python3 humo/diag.py "$1" "$1"; echo "SALIDA $?"
