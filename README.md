# DPT-Shell Android Security Lab

Laboratorio educativo y aislado para estudiar, exclusivamente sobre una aplicación propia, cómo un packer DEX modifica un APK y cómo una aplicación protegida carga componentes en tiempo de ejecución.

## Alcance

- App de prueba propia: `com.example.dptlab`.
- Comparación `baseline.apk` vs. APK procesado por DPT-Shell.
- Inspección de Manifest, DEX, Smali, `assets` y bibliotecas nativas.
- Observación no destructiva de procesos, memoria y carga de bibliotecas.
- No contiene scripts para extraer, reconstruir o evadir protecciones de aplicaciones de terceros.

## Requisitos

- Android Studio + Android SDK/Platform Tools.
- JDK 17.
- JADX, Apktool, Python 3.
- Frida y `frida-tools` para trazas autorizadas.
- Git.

## Seguridad del laboratorio

1. Usa un AVD dedicado, sin cuentas personales.
2. Desactiva la red del emulador salvo que una prueba la necesite.
3. No instales APKs de terceros en este AVD.
4. Crea un snapshot limpio antes de cada experimento.
5. No guardes credenciales, tokens ni datos reales en el proyecto.

## Flujo rápido

```bash
./gradlew assembleDebug
mkdir -p artifacts
cp app/build/outputs/apk/debug/app-debug.apk artifacts/baseline.apk

# Procesar únicamente el APK propio con DPT-Shell descargado desde su release oficial
java -jar /ruta/dpt.jar \
  -f "$PWD/artifacts/baseline.apk" \
  -o "$PWD/artifacts/dpt-output" \
  --debug \
  --disable-anti-debug \
  --disable-frida-detect

# Elegir el APK generado por DPT-Shell y compararlo
./lab/compare_apks.sh artifacts/baseline.apk artifacts/protected.apk
```

Las opciones `--debug`, `--disable-anti-debug` y `--disable-frida-detect` son solo para la primera observación controlada. Para una segunda ronda, elimina esas opciones y registra la diferencia.

## Estructura

```text
app/                    Aplicación propia de prueba
lab/                    Scripts de análisis y observación
docs/                   Procedimiento y hoja de resultados
config/                 Configuración de laboratorio
```

## Criterio de éxito

- La app base instala y ejecuta.
- El APK protegido instala después de firmarse correctamente.
- El informe muestra diferencias en Manifest, DEX/Smali, `assets` y `lib/*`.
- Se documentan tiempos de inicio, memoria y bibliotecas cargadas.

