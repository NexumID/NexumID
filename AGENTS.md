# Guía para asistentes de IA (ChatGPT, Codex, Claude) y colaboradores

Lee esto antes de cambiar algo. El dueño es Gerardo (Smart Box Connect / NexumID). Responde y escribe textos de la app en español de Chile, simples y sin tecnicismos.

## Dónde trabajar

- Rama base: **`smart-box-retro-4`** del repo `NexumID/NexumID`. Es independiente: no comparte historia con `main`.
- **Nunca** mezcles esta rama con `main` ni copies aquí archivos de `main`. En `main` están la tienda y otras apps en uso, y sus automatizaciones publican a clientes.
- Trabaja en una rama nueva creada desde `smart-box-retro-4` y abre el pull request **hacia `smart-box-retro-4`**. GitHub lo compila y prueba solo.
- Antes de empezar, trae los últimos cambios: puede haber otro asistente trabajando. No fuerces (`--force`) ni reescribas historia.
- La carpeta `apk/` la escribe la compilación. No la edites a mano.

## Qué hay

| Carpeta | Qué es |
|---|---|
| `nucleo/` | Java puro, sin Android: catálogo, importador de ZIP, descargas, carátulas, publicación e interfaz dibujada (`ui/`). Se prueba en un PC. |
| `app/` | App de juegos `cl.smartboxconnect.retro4`: pantalla principal, emulación, mandos. |
| `panel/` | App del administrador `cl.smartboxconnect.retropanel`. |
| `pruebas/` | Pruebas y capturas de pantalla (`/tmp/cap`). |
| `herramientas/` | Revisión sin SDK y creación de la firma. |

Piezas clave: `ui/Interfaz.java` (biblioteca), `ui/MandoTactil.java` (controles en pantalla), `JuegoActivity.java` (ciclo de emulación), `Mandos.java` (mandos físicos), `Importador.java` (ZIP), `Caratulas.java` (búsqueda de imágenes).

## Lo que no se puede romper

1. **Puente nativo.** `NativeCore` debe conservar paquete, nombre y firmas: así lo busca `libsbc_retro.so`. Los `.so` de `app/src/main/jniLibs` vienen de Smart Box Retro 3.3 y funcionaban bien en gama baja; no los cambies sin probar en un equipo real.
2. **Proceso `:juego`.** Cada juego corre en su propio proceso y se cierra al salir. MAME no se puede reabrir de forma segura en el mismo proceso.
3. **Gama baja (1 GB de RAM).** Nada de bibliotecas pesadas ni animaciones continuas. La capa sobre el juego se redibuja solo cuando algo cambia.
4. **Orden de botones arcade** del motor: botón 1=A, 2=B, 3=X, 4=Y, 5=L, 6=R; moneda=SELECT.
5. **Con mando no hay controles en pantalla**, y en celular el juego pasa a horizontal.
6. **Guardado automático y manual van en archivos separados.** No los unas.
7. **Compatibilidad:** Android 7 (API 24), Java 8, sin AndroidX.
8. **`applicationId`** no se cambia, y `versionCode` sube en cada entrega (en `app/build.gradle`, y el nombre de la APK en `.github/workflows/compilar.yml`).

## Contenido y licencias

- No subas al repo ROMs comerciales ni BIOS (`neogeo.zip`, `qsound.zip`). La única ROM incluida es la de prueba, propia y CC0.
- El catálogo es para homebrew y juegos con licencia para redistribuir. Mantén el campo `license` obligatorio y las revisiones de `Publicador.impedimento`. Los juegos comerciales los carga cada usuario en su equipo.
- Los motores son GPL: quien recibe la APK debe poder obtener el código fuente correspondiente, incluido el de los motores y el puente.

## Probar y compilar

- Sin SDK: `sh herramientas/revisar.sh` (necesita JDK 17 y Python 3).
- APK: automática en GitHub Actions, o `./gradlew :app:assembleRelease :panel:assembleRelease` con el SDK 35.
- Si agregas lógica, agrega su comprobación en `pruebas/`.
- No digas que algo funciona en un equipo si solo pasó estas pruebas.

## Firma

La firma definitiva vive en los secretos de GitHub (`SBC_KEYSTORE_BASE64`, `SBC_KEYSTORE_PASS`, `SBC_KEY_ALIAS`, `SBC_KEY_PASS`). Ningún asistente necesita verla: **no la pidas, no la imprimas y no la subas**. Sin esos secretos se usa una firma de pruebas, que no sirve para clientes.

## Estado (25-12-2026)

- 4.1.0 compila y pasa las pruebas; falta confirmarla en TV Box de 1 GB y en celular con mando.
- Pendiente: código fuente de motores y puente para distribuir, firma definitiva, NES y Mega Drive, BIOS libre de Neo Geo.
- Descartado por el dueño: envío de juegos por WiFi.

Al terminar, actualiza esta sección para el siguiente que trabaje.
