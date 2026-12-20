"""Pruebas locales del proyecto o de los APK de depuración generados."""
from pathlib import Path
from xml.etree import ElementTree as ET
from zipfile import ZipFile
import sys
root = Path(__file__).resolve().parent
image = (root / 'arte/mi_splash.png').read_bytes()
assert image.startswith(b'\x89PNG\r\n\x1a\n')
target = 'com.newleaf.app.android.victor'
for name in ('acceso','modulo'):
    src = root / name / 'src/main'
    manifest = ET.parse(src / 'AndroidManifest.xml')
    assert not manifest.findall('uses-permission')
    java, = (src / 'java').rglob('*.java')
    code = java.read_text()
    for token in (target, 'mi_splash.png', 'https://www.instagram.com/smartboxconnect2.0/', '3000'):
        assert token in code, token
    if name == 'modulo':
        entry = (src / 'assets/xposed_init').read_text().strip()
        assert entry == '.'.join(java.relative_to(src / 'java').with_suffix('').parts)
        assert target in (src / 'res/values/scope.xml').read_text()
    if '--apk' in sys.argv:
        with ZipFile(root / name / 'build/outputs/apk/debug' / (name+'-debug.apk')) as apk:
            assert apk.testzip() is None
            assert apk.read('assets/mi_splash.png') == image
            assert 'classes.dex' in apk.namelist()
            if name == 'modulo':
                assert apk.read('assets/xposed_init').decode().strip() == entry
    print(name, 'OK')
