"""Pone la versión recién compilada de la Tienda SBC en su ficha del catálogo (id "sbc-tienda").
Así las tiendas antiguas (sin actualización automática) la ven como "Actualizar"."""
import hashlib, json, os, sys

vc = int(sys.argv[1])
apk = 'descargas/SBC-Tienda.apk'
p = 'tienda/apps.json'
j = json.load(open(p, encoding='utf-8'))
for a in j.get('apps', []):
    if a.get('id') == 'sbc-tienda':
        a['version'] = f'1.0.{vc}'
        a['versionCode'] = vc
        a['tamano'] = f'{os.path.getsize(apk) / 1048576:.1f} MB'
        a['sha256'] = hashlib.sha256(open(apk, 'rb').read()).hexdigest()
        a['url'] = 'https://raw.githubusercontent.com/NexumID/NexumID/main/descargas/SBC-Tienda.apk?v=' + a['sha256'][:12]
with open(p, 'w', encoding='utf-8') as f:
    json.dump(j, f, ensure_ascii=False, indent=2)
    f.write('\n')
