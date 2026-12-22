# App Android NexumID Cloud 0.2.0 (pruebas)

Kotlin, Jetpack Compose y Material 3. Android 8.0 o superior. Paquete de pruebas `cl.nexumid.cloud.pruebas`; el oficial será `cl.nexumid.cloud`.

## Qué hace

| Función | Comprobada en |
|---|---|
| Inicio de sesión y sesión guardada con Android Keystore | Emulador, servidor simulado |
| Estado de conexión, almacenamiento y último respaldo | Emulador, servidor simulado |
| Galería por fecha, foto completa, favoritos (filtro) | Emulador, servidor simulado |
| Descarga del original | Emulador, servidor simulado |
| Respaldo manual por carpetas, con verificación SHA-1 | Emulador, servidor simulado |
| Crear una cuenta separada para otra persona (solo administrador) | Emulador, servidor simulado |
| Rechazo de duplicados, token solo al servidor propio | Pruebas unitarias |
| Marcar favoritos, búsqueda, zoom, pellizco de galería, cambiar clave, recuerdos, reproducción de video | **Sin probar** |
| Respaldo automático en segundo plano | **Sin probar** |
| Conexión, espacio, conteo y galería contra Immich 4.0.1 real en Motorola Edge 60 Fusion | Usuario, versión 0.1.0 |
| Diseño 0.2.0 y demás funciones en el Motorola | **Sin probar** |

La app usa interfaces que Immich marca como estables. No usa `/timeline` (interna) ni `/uploads` (alfa en la 4.0).

## Limitaciones

- Las subidas cortadas se reintentan solas, pero el archivo parte desde cero: la subida reanudable de Immich aún es alfa.
- El respaldo automático corre cada 15 minutos aproximadamente. Android puede retrasarlo.
- HTTP solo se acepta en direcciones de red privada; fuera de casa exigirá HTTPS.
- La versión de pruebas usa una llave guardada en la caché de GitHub. Si la caché vence, habrá que desinstalar para actualizar. Las fotos del servidor no se pierden y los duplicados no se vuelven a subir.

## Diseño

Vidrio sobre negro OLED con Boxi (gráfico original entregado por el usuario, recortado). El desenfoque real del menú requiere Android 12; en versiones anteriores se ve translúcido. Fuente Outfit, licencia OFL. El fondo es fijo y Boxi se anima solo unos segundos, para no gastar batería.

## Espacios separados

Cada persona usa su cuenta de Immich y no ve las fotos de las demás. Quien administra el servidor sí puede llegar a los archivos desde Ubuntu: la separación es entre cuentas, no cifrado.

## Pendiente

Archivos (Nextcloud), álbumes, personas, bloqueo biométrico, registro de errores exportable, avisos de actualización, separación en módulos Gradle, firma oficial.

## Compilar

GitHub Actions compila cada cambio en `nexumid-cloud-dev`, ejecuta las pruebas unitarias y recorre la app en un emulador (`android/humo/`). En un PC con Android SDK: `./gradlew assembleDebug`.
