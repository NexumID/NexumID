"""Agrega o actualiza un APK en descargas/codes.json (lista de la herramienta de códigos Downloader).
Conserva el código Downloader que ya tenga."""
import datetime, json, os, sys

ruta = sys.argv[1]                      # descargas/NOMBRE.apk
archivo = os.path.basename(ruta)
reg_path = 'descargas/codes.json'
reg = json.load(open(reg_path, encoding='utf-8')) if os.path.exists(reg_path) else []
dato = {
    'name': archivo[:-4],
    'file': archivo,
    'path': ruta,
    'url': 'https://nexumid.cl/' + ruta,
    'raw': 'https://raw.githubusercontent.com/NexumID/NexumID/main/' + ruta,
    'size': os.path.getsize(ruta),
    'date': datetime.date.today().isoformat(),
}
viejo = next((x for x in reg if x.get('path') == ruta), None)
if viejo:
    viejo.update(dato)
else:
    reg.insert(0, {**dato, 'code': ''})
with open(reg_path, 'w', encoding='utf-8') as f:
    json.dump(reg, f, ensure_ascii=False, indent=2)
    f.write('\n')
print('Registrado', ruta)
