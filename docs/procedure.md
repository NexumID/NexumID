# Procedimiento de laboratorio

## Fase A: baseline

1. Arrancar el AVD desde el snapshot `lab-clean`.
2. Ejecutar `./gradlew assembleDebug`.
3. Copiar el APK a `artifacts/baseline.apk`.
4. Instalarlo y confirmar que muestra el resultado `130`.
5. Ejecutar `jadx` y `apktool` sobre el baseline.

## Fase B: DPT-Shell

Descargar `executable.zip` desde el repositorio oficial de DPT-Shell o compilarlo desde su repositorio clonado con submódulos. Procesar únicamente `artifacts/baseline.apk`.

Para una primera observación controlada, usar las opciones de depuración indicadas en el README principal. Guardar el APK resultante como `artifacts/protected.apk` después de alinearlo y firmarlo.

## Fase C: inspección

```bash
./lab/compare_apks.sh artifacts/baseline.apk artifacts/protected.apk
jadx -d artifacts/jadx-baseline artifacts/baseline.apk
jadx -d artifacts/jadx-protected artifacts/protected.apk
```

Registrar cambios en:

- `AndroidManifest.xml`
- `assets/`
- `lib/*/*.so`
- cantidad de DEX
- clases proxy
- métodos de `MainActivity`

## Fase D: observación dinámica

```bash
adb install -r artifacts/protected.apk
adb shell am start -n com.example.dptlab/.MainActivity
./lab/observe_process.sh
frida -U -N com.example.dptlab -l lab/frida_trace_loads.js
```

La observación debe limitarse a la app propia. No se incluyen instrucciones para reconstruir el payload protegido ni para evadir controles del packer.

## Hoja de resultados

| Medición | Baseline | Protegido | Observación |
|---|---:|---:|---|
| Inicio hasta UI visible | | | |
| RSS inicial | | | |
| Bibliotecas nativas | | | |
| Archivos en `assets` | | | |
| DEX presentes | | | |
| Cambios de Manifest | | | |
| Estabilidad | | | |

