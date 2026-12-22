# App Android NexumID Cloud 0.3.0 (pruebas)

Kotlin, Jetpack Compose y Material 3. Android 8.0 o superior. Paquete de pruebas `cl.nexumid.cloud.pruebas`; el oficial será `cl.nexumid.cloud`.

## Qué hace

| Función | Comprobada en |
|---|---|
| Sesión, espacio, conteo, galería, búsqueda, favoritos, subida, duplicados, descarga íntegra, video servido | Immich 4.0.1 real, automática |
| Cuentas separadas: la segunda persona no puede ver ni descargar lo de la primera | Immich 4.0.1 real, automática |
| Archivos: carpetas, subir, bajar, renombrar, mover, copiar, papelera, enlaces con clave | Nextcloud 35.0.4 real, automática |
| Subida por partes cortada y retomada sin repetir lo enviado | Nextcloud 35.0.4 real, automática |
| Pantallas, respaldo por carpetas y actualización instalada encima | Emulador Android 14, servidor simulado |
| Conexión y galería en el Motorola Edge 60 Fusion | Usuario, versión 0.1.0 |
| Autorización de Nextcloud en el navegador contra el servidor real | **Sin probar** |
| Ver videos, zoom, pellizco, respaldo automático en segundo plano, subir archivos grandes desde el teléfono | **Sin probar** |

De cuatro recorridos completos en emulador con la 0.3.0, uno no inició el respaldo de fotos a tiempo; no se repitió en los siguientes y su causa no quedó identificada. Conviene observarlo en el teléfono.

La app usa interfaces que Immich marca como estables. No usa `/timeline` (interna) ni `/uploads` (alfa en la 4.0).

## Limitaciones

- Las subidas cortadas se reintentan solas, pero el archivo parte desde cero: la subida reanudable de Immich aún es alfa.
- El respaldo automático corre cada 15 minutos aproximadamente. Android puede retrasarlo.
- HTTP solo se acepta en direcciones de red privada; fuera de casa exigirá HTTPS.
- La versión oficial se firma con la llave permanente de `scripts/crear-firma.sh`. La de pruebas usa una llave guardada en la caché de GitHub. Si la caché vence, habrá que desinstalar para actualizar. Las fotos del servidor no se pierden y los duplicados no se vuelven a subir.

## Diseño

Vidrio sobre negro OLED con Boxi (gráfico original entregado por el usuario, recortado). El desenfoque real del menú requiere Android 12; en versiones anteriores se ve translúcido. Fuente Outfit, licencia OFL. El fondo es fijo y Boxi se anima solo unos segundos, para no gastar batería.

## Espacios separados

Cada persona usa su cuenta de Immich y no ve las fotos de las demás. Quien administra el servidor sí puede llegar a los archivos desde Ubuntu: la separación es entre cuentas, no cifrado.

## Pendiente

Álbumes, personas, bloqueo biométrico, registro de errores exportable, avisos de actualización, separación en módulos Gradle, firma oficial.

## Compilar

GitHub Actions compila cada cambio en `nexumid-cloud-dev`, ejecuta las pruebas unitarias y recorre la app en un emulador (`android/humo/`). En un PC con Android SDK: `./gradlew assembleDebug`.
