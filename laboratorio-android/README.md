# Laboratorio Android de Smartboxconnect

Para retomar el trabajo, abrir la rama `laboratorio-android-sbc` de `NexumID/NexumID`, entrar en `laboratorio-android` y revisar este documento antes de cambiar el código. La tienda y sus despliegues se mantienen separados del laboratorio.

## Estado de las pruebas

El objetivo es mostrar la imagen de Smartboxconnect con acceso a Instagram durante tres segundos. El usuario quiere una sola instalación Android sin root. El teléfono de referencia es un Motorola Edge 60 Fusion con Android 17, API 37 y ARM64. Confirmar los datos en cada prueba.

| Variante | Resultado conocido |
| --- | --- |
| Acceso independiente | El usuario confirmó que el flujo separado funciona. Necesita ReelShort instalado. |
| Integración directa anterior | Se reportaron cierres. Falta una traza para conocer la causa. |
| Módulo Java | La versión anterior se empaquetó con LSPatch 0.6 (398). Su arranque en el teléfono sigue pendiente de confirmación. |
| NPatch | Alternativa evaluada en documentación. No se probó en el dispositivo. |

Esta revisión comparte la imagen desde `arte/mi_splash.png`. Cambió la ruta interna respecto del módulo anterior. Los dos proyectos generan componentes independientes. Este repositorio no incluye ni genera automáticamente ReelShort, ni contiene su código, claves privadas o APK de terceros.

## Compilar

Usar JDK 17, Gradle 8.9 instalado localmente, Android SDK Platform 35 y Build Tools 35.0.0. Para probar en Android 17 se puede usar un equipo físico con depuración USB o una imagen API 37. Configurar ANDROID_HOME o indicar la ubicación del SDK en local.properties. Ejecutar desde esta carpeta.

```sh
python3 verificar.py
gradle :acceso:assembleDebug :modulo:assembleDebug
python3 verificar.py --apk
```

Gradle resuelve la API Xposed 82 con compileOnly. Si solo se necesita el acceso, ejecutar `gradle :acceso:assembleDebug`. Los APK se generan en la carpeta build/outputs/apk/debug de cada componente. Mantener las claves fuera del repositorio. Los APK de depuración locales pueden tener una firma diferente de compilaciones anteriores.

## Probar por separado

1. Confirmar que la aplicación de referencia se abre por sí sola en el equipo de prueba.
2. Para el acceso, instalar con `adb install -r acceso/build/outputs/apk/debug/acceso-debug.apk`. Abrir Inicio SBC. Tocar la imagen debe abrir Instagram. Al esperar tres segundos debe abrir la aplicación de referencia o avisar si falta.
3. El módulo requiere un entorno Xposed compatible y autorizado. Solo actúa en el proceso principal configurado en Inicio.java y scope.xml. No requiere instalar el acceso. El tiempo de espera cuando el splash se dibuja dentro de la misma actividad es aproximado. Comprobar el orden, el cierre con Atrás y la vuelta desde Instagram.
4. Si ocurre un cierre, ejecutar `bash diagnostico.sh` con un solo equipo ADB autorizado. El script conserva los registros existentes y guarda una copia local en diagnosticos. En Bugjaeger usar `logcat -b crash -d -t 400`. Si no hay traza, registrar a mano la última pantalla visible. No atribuir el fallo a la firma ni a SecShell sin evidencia.
5. Registrar fecha, variante, versión, ABI, tamaño de página, última pantalla y resultado. No subir trazas sin revisar, identificadores personales ni credenciales.

Ante una firma incompatible usar la clave autorizada de la compilación previa o un dispositivo de prueba independiente. Si falta una biblioteca nativa, comparar las ABI disponibles y el tamaño de página del dispositivo. Contrastar el arranque sin instrumentación antes de probar otro framework.

## Referencias

- [Variantes de compilación de Android](https://developer.android.com/build/build-variants)
- [Logcat](https://developer.android.com/tools/logcat)
- [Tamaños de página](https://developer.android.com/guide/practices/page-sizes)
- [LSPatch](https://github.com/LSPosed/LSPatch)
- [NPatch](https://github.com/7723mod/NPatch)
- [Frida Gadget](https://frida.re/docs/gadget/)
- [ReVanced CLI](https://github.com/ReVanced/revanced-cli)
