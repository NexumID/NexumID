# AVD recomendado

- Device: Pixel 6 o equivalente
- Image: Google APIs, Android 9–13, x86_64
- RAM: 2048–4096 MB
- Sin cuentas personales
- Red deshabilitada durante el análisis de APK
- Snapshot inicial: `lab-clean`

Comprobaciones:

```bash
adb devices
adb shell getprop ro.build.version.release
adb shell getprop ro.product.cpu.abilist
```

