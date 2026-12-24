"""Restaurar únicamente en una carpeta privada fuera de Git."""
from pathlib import Path
from cryptography.hazmat.primitives.ciphers.aead import AESGCM
from io import BytesIO
import os,sys,zipfile
os.umask(0o077)
src,key,out=map(Path,sys.argv[1:])
if out.exists(): raise SystemExit('El destino ya existe')
if any((p/'.git').exists() for p in out.resolve().parents):raise SystemExit('Usa una ruta fuera de Git')
data=src.read_bytes()
assert data[:4]==b'NX01'
plain=AESGCM(bytes.fromhex(key.read_text().strip())).decrypt(data[4:16],data[16:],data[:4])
with zipfile.ZipFile(BytesIO(plain)) as z:
 if any(Path(n).name!=n for n in z.namelist()) or z.testzip():raise SystemExit('Archivo incorrecto')
 out.mkdir(mode=0o700)
 z.extractall(out)
 print('Respaldo autenticado. Archivos restaurados:',len(z.namelist()))
