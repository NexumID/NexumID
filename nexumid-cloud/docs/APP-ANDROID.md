# App Android NexumID Cloud 0.5.1

Kotlin, Jetpack Compose y Material 3. Android 8.0 o superior. Paquete de pruebas `cl.nexumid.cloud.pruebas`; el oficial será `cl.nexumid.cloud`.

## Qué hace

| Función | Comprobada en |
|---|---|
| Sesión, espacio, conteo, galería, búsqueda, favoritos, subida, duplicados, descarga íntegra, video servido | Immich 4.0.1 real, automática |
| Cuentas separadas: la segunda persona no puede ver ni descargar lo de la primera | Immich 4.0.1 real, automática |
| Archivos: carpetas, subir, bajar, renombrar, mover, copiar, papelera, enlaces con clave | Nextcloud 35.0.4 real, automática |
| Subida por partes cortada y retomada sin repetir lo enviado | Nextcloud 35.0.4 real, automática |
| Álbumes: crear, agregar, quitar y eliminar sin borrar fotos; la otra cuenta no los ve. Ficha de cada foto | Immich 4.0.1 real, automática |
| Tema azul o rosa conservado al reabrir, compartir una foto, pantallas, respaldo por carpetas y actualización instalada encima | Emulador Android 14, servidor simulado |
| Conexión desde cualquier parte integrada: autorizar, entrar, ver y descargar fotos, y reabrir sin volver a autorizar | Emulador Android 14 con una red privada de prueba (Headscale), en un recorrido completo |
| Conexión y galería en el Motorola Edge 60 Fusion, y acceso con datos móviles usando la app de Tailscale | Usuario |
| Conexión integrada con la cuenta real de Tailscale, en un teléfono ARM; cambio entre Wi-Fi y datos; gasto de batería | **Sin probar** |
| Autorización de Nextcloud en el navegador contra el servidor real | **Sin probar** |
| Diseño 0.5.0 y tema rosa en un teléfono real, «Pausar» y «Últimos usados» | **Sin probar** |
| Ver videos, zoom, pellizco, respaldo automático en segundo plano, subir archivos grandes desde el teléfono | **Sin probar** |

En versiones anteriores, recién concedido el permiso, la app podía mostrar solo una parte de las carpetas. Desde la 0.5.0 vuelve a consultarlas durante algo más de un minuto.

La app usa interfaces que Immich marca como estables. No usa `/timeline` (interna) ni `/uploads` (alfa en la 4.0).

## Limitaciones

- Las subidas cortadas se reintentan solas, pero el archivo parte desde cero: la subida reanudable de Immich aún es alfa.
- El respaldo automático corre cada 15 minutos aproximadamente. Android puede retrasarlo.
- HTTP solo se acepta en direcciones de red privada; fuera de casa exigirá HTTPS.
- La versión oficial se firma con la llave permanente de `scripts/crear-firma.sh`. La de pruebas usa una llave guardada en la caché de GitHub. Si la caché vence, habrá que desinstalar para actualizar. Las fotos del servidor no se pierden y los duplicados no se vuelven a subir.

## Diseño

Vidrio sobre negro OLED con Boxi (gráfico original entregado por el usuario, recortado). El desenfoque real del menú requiere Android 12; en versiones anteriores se ve translúcido. Fuente Outfit, licencia OFL. El fondo es fijo y Boxi se anima solo unos segundos, para no gastar batería.

Hay dos temas, azul con Boxi y rosa con su novia. Se eligen en Ajustes, se guardan en cada teléfono y ambos admiten fondo oscuro o claro. El gráfico de la novia deriva del Boxi original del usuario.

«Pausar» corta el respaldo en curso; el automático vuelve en una hora. Los últimos archivos abiertos se guardan cifrados en el teléfono y se borran al desconectar la cuenta.

En el emulador, una sombra degradada de cuatro tramos sobre la portada hacía caer su dibujado gráfico. Se reemplazó por dos sombras simples; conviene no reintroducirla.

## Conexión desde cualquier parte

`android/puente/` usa `tsnet`, la biblioteca de código abierto de Tailscale (BSD de 3 cláusulas, ver `LICENCIA-TAILSCALE.txt`), empaquetada con gomobile. Funciona dentro de la app y no ocupa la VPN de Android.

- En Wi-Fi, cable o con otra VPN activa se prueba primero el camino directo, confirmando que responda Immich sin enviar credenciales. Con datos móviles se usa la red privada.
- Se apaga a los 90 segundos fuera de pantalla si no hay transferencias.
- Las llaves se guardan cifradas con Android Keystore. No se envían registros de uso a Tailscale.
- El acceso local al motor exige una clave aleatoria y solo permite destinos de red privada.
- Depende de una cuenta de Tailscale. La autorización de cada teléfono vence a los 180 días, salvo que se desactive su caducidad en la consola.

## Espacios separados

Cada persona usa su cuenta de Immich y no ve las fotos de las demás. Quien administra el servidor sí puede llegar a los archivos desde Ubuntu: la separación es entre cuentas, no cifrado.

## Pendiente

Reconocer personas, bloqueo biométrico, registro de errores exportable, avisos de actualización, separación en módulos Gradle.

## Compilar

GitHub Actions compila cada cambio en `nexumid-cloud-dev`, ejecuta las pruebas unitarias y recorre la app en un emulador (`android/humo/`). En un PC con Android SDK: `./gradlew assembleDebug`.
