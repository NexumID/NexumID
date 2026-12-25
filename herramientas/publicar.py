"""Publica la versión para todos los clientes, solo si lanzamiento.txt nombra exactamente la versión compilada."""
import hashlib, json, os, re, shutil, sys
apk = sys.argv[1]
g = open('app/build.gradle', encoding='utf-8').read()
codigo = int(re.search(r'versionCode (\d+)', g).group(1)); version = re.search(r"versionName '([^']+)'", g).group(1)
pedida = open('lanzamiento.txt', encoding='utf-8').read().strip()
if pedida != version:
    print(f'No se lanza: lanzamiento.txt dice "{pedida}" y la versión es {version}'); sys.exit(0)
p = 'publicado/actualizacion.json'
if os.path.exists(p):
    v = json.load(open(p, encoding='utf-8'))
    if v['versionCode'] >= codigo:
        print('Esa versión ya está publicada'); sys.exit(0)
os.makedirs('publicado', exist_ok=True); shutil.copy(apk, 'publicado/SmartBoxRetro.apk')
h = hashlib.sha256(open(apk, 'rb').read()).hexdigest()
j = {'versionCode': codigo, 'version': version, 'url': 'https://raw.githubusercontent.com/NexumID/NexumID/smart-box-retro-4/publicado/SmartBoxRetro.apk?v=' + h[:12], 'sha256': h, 'tamano': os.path.getsize(apk), 'novedades': open('novedades.txt', encoding='utf-8').read().strip()}
open(p, 'w', encoding='utf-8').write(json.dumps(j, ensure_ascii=False, indent=2) + '\n'); print('LANZADA', version)
