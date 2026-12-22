# App Android NexumID Cloud 0.1.0 (pruebas)

Kotlin, Jetpack Compose y Material 3. Android 8.0 o superior. Paquete de pruebas `cl.nexumid.cloud.pruebas`; el oficial será `cl.nexumid.cloud`.

## Qué hace

| Función | Comprobada en |
|---|---|
| Inicio de sesión y sesión guardada con Android Keystore | Emulador, servidor simulado |
| Estado de conexión, almacenamiento y último respaldo | Emulador, servidor simulado |
| Galería por fecha, foto completa, favoritos (filtro) | Emulador, servidor simulado |
| Descarga del original | Emulador, servidor simulado |
| Respaldo manual por carpetas, con verificación SHA-1 | Emulador, servidor simulado |
| Rechazo de duplicados, token solo al servidor propio | Pruebas unitarias |
| Marcar favoritos, búsqueda, zoom, reproducción de video | **Sin probar** |
| Respaldo automático en segundo plano | **Sin probar** |
| Todo lo anterior contra Immich real y en Motorola Edge 60 Fusion | **Sin probar** |

La app usa interfaces que Immich marca como estables. No usa `/timeline` (interna) ni `/uploads` (alfa en la 4.0).

## Limitaciones

- Las subidas cortadas se reintentan solas, pero el archivo parte desde cero: la subida reanudable de Immich aún es alfa.
- El respaldo automático corre cada 15 minutos aproximadamente. Android puede retrasarlo.
- HTTP solo se acepta en direcciones de red privada; fuera de casa exigirá HTTPS.
- La versión de pruebas se firma con una llave temporal: para actualizarla hay que desinstalar la anterior. Las fotos del servidor no se pierden y los duplicados no se vuelven a subir.

## Pendiente

Archivos (Nextcloud), álbumes, personas, bloqueo biométrico, registro de errores exportable, avisos de actualización, separación en módulos Gradle, firma oficial.

## Compilar

GitHub Actions compila cada cambio en `nexumid-cloud-dev`, ejecuta las pruebas unitarias y recorre la app en un emulador (`android/humo/`). En un PC con Android SDK: `./gradlew assembleDebug`.
