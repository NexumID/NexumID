# Smart Box Retro 4

App Android para TV Box y celular con motores incorporados: Neo Geo y CPS1 (MAME 0.174) y Super Nintendo (Supafaust). Incluye además el **Panel SBC Retro**, que publica el catálogo en GitHub.

Si trabajas con un asistente de IA, empieza por `AGENTS.md`.

## Compilar

**En GitHub:** sube el contenido de esta carpeta a un repo, incluida la carpeta `.github`. La APK queda en *Actions → Compilar APK → apk*.

**En PC:** abre la carpeta en Android Studio, o ejecuta `./gradlew :app:assembleRelease :panel:assembleRelease` con JDK 17 y el SDK 35.

### Firma

Sin firma propia se usa una de pruebas, distinta en cada compilación de GitHub: para actualizar habría que desinstalar antes y se pierden juegos y partidas. Para clientes, crea estos secretos en *Settings → Secrets and variables → Actions*: `SBC_KEYSTORE_BASE64` (el `.jks` en base64), `SBC_KEYSTORE_PASS`, `SBC_KEY_ALIAS` y `SBC_KEY_PASS`.

La app usa el identificador `cl.smartboxconnect.retro4`: se instala junto a la 3.3 sin reemplazarla.

Para crear la llave en Windows, ejecuta una sola vez `herramientas/crear-firma.bat`.

## Catálogo

La app lee `catalogo.json` del repo `NexumID/retro-juegos` (constante `BASE` en `PrincipalActivity`). El formato está en `catalogo-ejemplo.json`. Cada juego necesita `license`; los que no la tengan no se muestran. Solo se aceptan enlaces de GitHub.

El panel necesita un token *fine-grained* con permiso **Contents: Read and write** solo para ese repo.

## Packs ZIP

Pueden traer `.sfc`, `.smc`, ROMsets arcade (`mslug.zip`, sin descomprimir) y carátulas con el mismo nombre del juego, en cualquier carpeta. Los ROMsets deben ser de MAME 0.174. Neo Geo necesita `neogeo.zip` y algunos juegos CPS1, `qsound.zip`; los aporta cada usuario.

## Pruebas

`sh pruebas/correr.sh` revisa importación, descargas, publicación, navegación con control y botones táctiles, y deja capturas en `/tmp/cap`.

## Origen de los motores

`app/src/main/jniLibs` viene de Smart Box Retro 3.3 sin cambios. Al distribuir la APK hay que ofrecer el código fuente correspondiente: este proyecto y el de los motores y el puente (`SmartBoxRetro-3.1-Fuente.zip`, según la propia 3.3).
