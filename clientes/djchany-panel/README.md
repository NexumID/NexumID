# DJ Chany Panel (cliente externo)

App Android del revendedor DJ Chany para activar equipos con su código `DJ-XXXXX-XXXXX`.
Es un WebView que carga `app/src/main/assets/panel/index.html` y guarda las activaciones
cifradas (AES-GCM) en el repo `djchany-activaciones`.

> Nosotros solo entramos aquí para sacar actualizaciones. La app es del cliente.

## Datos fijos (no cambiar)
| | |
|---|---|
| Paquete | `com.djchany.panel` |
| Última versión publicada | 1.1.1 (versionCode 4) |
| Alias de la llave | `djchany` |
| Huella SHA-256 | `33:47:0C:3F:B2:61:55:CF:BA:1B:99:57:BB:D1:72:99:B9:F4:A9:22:E9:A7:FD:C3:65:B2:70:1E:7D:16:F4:A8` |

Si el paquete o la llave cambian, el cliente tiene que desinstalar para actualizar.

## Secretos del repo (Settings → Secrets and variables → Actions)
`DJCHANY_KEY_ALIAS`, `DJCHANY_KEYSTORE_PASSWORD`, `DJCHANY_KEY_PASSWORD`, `DJCHANY_KEYSTORE_B64`.
El `.jks` **no** se sube al repo (está en `.gitignore`). Guarda una copia fuera de GitHub.

## Sacar una actualización
1. Edita `index.html` o `MainActivity.kt`.
2. Sube `versionCode` y `versionName` en `app/build.gradle.kts`.
3. Haz push a `main`: se ejecuta solo «Compilar DJ Chany Panel (cliente)»
   (`.github/workflows/djchany-panel-apk.yml`). El APK queda en *Artifacts*.
   Con un tag `djchany-v1.1.2` además lo publica como Release.

Vive en el repo NexumID solo por comodidad; no se publica en `descargas/` ni en la tienda.

El workflow falla solo si el APK no queda firmado con la llave de DJ Chany.

## Origen de este código
Reconstruido el 16-12-2026 desde el APK 1.1.1: `index.html` es el original byte a byte;
`MainActivity.kt` se reescribió con el mismo comportamiento (WebViewAssetLoader, puente
`DJChanyApp.saveFile` / `clipboardCode`, compartir desde WhatsApp → `djPrefillCode`).
