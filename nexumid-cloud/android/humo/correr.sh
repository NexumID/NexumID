#!/usr/bin/env bash
# Lo llama GitHub Actions con el emulador ya encendido
set -u
python3 humo/servidor.py 2283 > servidor.log 2>&1 &
S=$!
sleep 2
timeout 1500 python3 -u humo/probar.py "$1" "$2"; R=$?
mkdir -p capturas; cp servidor.log capturas/
[ -e capturas/logcat.txt ] || timeout 30 adb logcat -d > capturas/logcat.txt
kill $S
# Copia reducida en el registro, para revisar el diseño sin descargar artefactos (datos simulados)
python3 - <<'PY'
import base64, glob, io
from PIL import Image
for f in sorted(glob.glob("capturas/*.png")):
    try:
        im = Image.open(f).convert("RGB"); im.thumbnail((420, 940)); b = io.BytesIO(); im.save(b, "JPEG", quality=62)
        t = base64.b64encode(b.getvalue()).decode()
        for i in range(0, len(t), 4000): print("IMG64", f[9:-4], t[i:i + 4000])
    except OSError as e: print("sin imagen", f, e)
PY
exit $R
