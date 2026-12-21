# Boxi TV · by Smartboxconnect

App de TV en vivo para TV Box y celulares Android, con panel web propio y actualizaciones automáticas.

## Qué trae este paquete

| Carpeta | Qué es |
|---|---|
| `boxitv-app/` | Código de la app Android (Kotlin + XML, ExoPlayer/Media3). Paquete `cl.smartboxconnect.boxitv`, Android 5 o superior. |
| `boxitv-panel/index.html` | Panel de administración (un solo archivo, funciona desde el celular o el PC). |
| `boxitv/` | Lo que lee la app: `config.json` (listas, plugins, colores, textos) y `update.json` (versión publicada). Aquí el panel también guarda los archivos que subes (`listas/`, `plugins/`, `fondos/`). |
| `.github/workflows/boxitv.yml` | Compila la APK con tu firma y la publica a los clientes. |

## Cómo llegan los cambios a todos

- **Listas, plugins, colores, fondos, instrucciones, redes, donaciones y avisos**: los cambias en el panel → *Publicar cambios*. Cada Boxi TV los toma la próxima vez que se abre (GitHub puede tardar unos 5 min en refrescar). No hace falta actualizar la APK.
- **Cambios en el código de la app**: panel → *Actualizaciones* → *Compilar y publicar a clientes*. GitHub compila, publica la APK y escribe `update.json`. Al abrirse, cada equipo muestra "¡Nueva versión!", la descarga y la instala encima. Se conservan favoritos, PIN, listas propias y ajustes.
- Si subes código al repo sin publicar, GitHub solo genera una **versión de prueba** (Releases → `boxitv-prueba`), que no llega a los clientes.

## Puesta en marcha (una sola vez)

1. **Sube todo al repo** `NexumID/NexumID`, respetando las carpetas: `boxitv-app/`, `boxitv-panel/`, `boxitv/` y `.github/workflows/boxitv.yml` en la raíz. El repo tiene que ser **público**: la app lee la configuración y descarga la APK sin clave.
2. **Crea la firma** en tu PC (necesita Java): `bash boxitv-app/herramientas/crear-firma.sh`.
   En Windows (PowerShell): `keytool -genkeypair -keystore boxi-firma.jks -alias boxitv -keyalg RSA -keysize 2048 -validity 10000` y después `[Convert]::ToBase64String([IO.File]::ReadAllBytes("boxi-firma.jks"))`.
   **Guarda `boxi-firma.jks` y la clave en un lugar seguro.** Si se pierden, las apps instaladas no podrán actualizarse encima. Nunca la subas al repo.
3. En GitHub, en el repo: **Settings → Secrets and variables → Actions → New repository secret**. Crea estos 4:
   `BOXI_KEYSTORE_BASE64` (el texto largo), `BOXI_KEYSTORE_PASSWORD`, `BOXI_KEY_ALIAS` (`boxitv`) y `BOXI_KEY_PASSWORD`.
4. **Token para el panel**: GitHub → Settings → Developer settings → Fine-grained tokens. Elige solo el repo `NexumID/NexumID`, con permisos **Contents: Read and write** y **Actions: Read and write**.
5. **Abre el panel**: activa GitHub Pages (Settings → Pages → rama `main`) y entra a `/boxitv-panel/` en tu dominio (por ejemplo `nexumid.cl/boxitv-panel/` si Pages ya usa ese dominio), o abre `index.html` directo en el navegador. Pega el token y presiona *Conectar*.
6. **Primera versión**: panel → *Actualizaciones* → *Compilar y publicar a clientes*. Tarda entre 5 y 8 minutos.
7. **Enlace fijo para Downloader** (siempre apunta a la última versión): `https://nexumid.cl/descargas/BoxiTV.apk` o
   `https://github.com/NexumID/NexumID/releases/download/boxitv-latest/BoxiTV.apk`
   Con ese enlace sacas el código en aftvnews.com/downloader, como hiciste con tus otras apps.

## Funciones de la app

- **TV en vivo**, con el diseño de tu imagen: barra de secciones, lista de canales con logo y número, vista previa en vivo, guía con barra de progreso y "A continuación".
- **Secciones** (TV en vivo, Anime, Películas, Series, Deportes y +18 con PIN). Los canales se reparten según palabras clave que defines en el panel, o fuerzas la sección por lista.
- **Listas M3U**: las cargas y eliminas en el panel (por enlace o subiendo el archivo) o en el propio equipo (*Ajustes → Mis listas*). Lee `tvg-logo`, `group-title`, `tvg-id`, `url-tvg`, User-Agent/Referer (`#EXTVLCOPT` y formato `url|User-Agent=…`).
- **Plugins de cualquier tipo** por enlace o archivo: `m3u`/`json` (más canales), `canal` (un canal suelto), `epg` (guía XMLTV `.xml` o `.gz`), `web` (página dentro de la app) y `apk` (instala o abre otra app).
- **Colores**: 8 paletas (cian eléctrico, azul neón, rosado neón, verde neón, dorado, rojo, naranjo, plata) más una personalizada desde el panel. Cada usuario puede cambiarla en *Ajustes*.
- **Fondo editable**: fondo del panel (uno para TV y otro para celular), galería del panel, degradado de la paleta, imagen por enlace o imagen guardada en el equipo.
- **Ayuda**: instrucciones de uso, nuestras redes y donaciones (con código QR para escanear con el celular) y WhatsApp de soporte. Todo se edita en el panel.
- **Reproductor**: prueba HLS y TS solo, reconecta si se corta la señal, y en *Ajustes* se puede fijar el formato HLS o TS (listas tipo Xtream). Usa un búfer moderado pensado para equipos con poca RAM.
- **Control remoto**: ▲▼ para recorrer, OK para ver y OK otra vez para pantalla completa. Con el canal en pantalla completa, ▲▼ o CH+/CH− cambian de canal. Con OK largo o el botón MENÚ marcas favorito, y con los números vas directo a un canal.
- **Aviso al abrir**, que se muestra una vez y lo editas en el panel.
- **Plan B si se cae el repo**: en *Panel → Avanzado → Mudar la configuración* indicas la nueva dirección y todas las apps se cambian solas. También se puede cambiar a mano en *Ajustes → Servidor del panel*.

## Compilar en tu PC o AndroidIDE (opcional)

Copia `keystore.properties.ejemplo` como `keystore.properties` y apúntalo a tu `boxi-firma.jks`. Así las APK de prueba se instalan encima de la versión de los clientes. Después ejecuta `./gradlew assembleRelease`.

## Importante

- Boxi TV es un **reproductor**: no incluye canales. Las listas que cargues deben ser de fuentes que tengas derecho a distribuir.
- El código no se pudo compilar en el entorno donde se escribió (no tenía Android SDK). La primera compilación en GitHub Actions lo valida. Si falla, copia el error del registro de Actions y se corrige.
