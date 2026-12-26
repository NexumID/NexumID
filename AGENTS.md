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
| `herramientas/` | Revisión sin SDK y publicación de versiones. |

Piezas clave: `ui/Interfaz.java` (biblioteca), `ui/MandoTactil.java` (controles en pantalla), `JuegoActivity.java` (ciclo de emulación), `Mandos.java` (mandos físicos), `Importador.java` (ZIP), `Caratulas.java` (búsqueda de imágenes).

## Lo que no se puede romper

1. **Puente nativo.** `NativeCore` debe conservar paquete, nombre y firmas: así lo busca `libsbc_retro.so`. Los `.so` de `app/src/main/jniLibs` vienen de Smart Box Retro 3.3 y funcionaban bien en gama baja; no los cambies sin probar en un equipo real.
2. **Proceso `:juego`.** Cada juego corre en su propio proceso y se cierra al salir. MAME no se puede reabrir de forma segura en el mismo proceso.
3. **Gama baja (1 GB de RAM).** Nada de bibliotecas pesadas ni animaciones continuas. La capa sobre el juego se redibuja solo cuando algo cambia.
4. **Orden de botones arcade** del motor: botón 1=A, 2=B, 3=X, 4=Y, 5=L, 6=R; moneda=SELECT.
5. **Con mando no hay controles en pantalla**, y en celular el juego pasa a horizontal.
6. **Guardado automático y manual van en archivos separados.** No los unas.
7. **Compatibilidad:** Android 7 (API 24), Java 8, sin AndroidX.
8. **`applicationId`** no se cambia, y `versionCode` sube en cada entrega (en `app/build.gradle`).

## Contenido y licencias

- No subas al repo ROMs comerciales ni BIOS (`neogeo.zip`, `qsound.zip`). La única ROM incluida es la de prueba, propia y CC0.
- El catálogo es para homebrew y juegos con licencia para redistribuir. Mantén el campo `license` obligatorio y las revisiones de `Publicador.impedimento`, que reconocen juegos comerciales de arcade y SNES por nombre y por título interno. No las quites ni las debilites. Los juegos comerciales los carga cada usuario en su equipo.
- Los motores son GPL: quien recibe la APK debe poder obtener el código fuente correspondiente, incluido el de los motores y el puente.

## Probar y compilar

- Sin SDK: `sh herramientas/revisar.sh` (necesita JDK 17 y Python 3).
- APK: automática en GitHub Actions, o `./gradlew :app:assembleRelease :panel:assembleRelease` con el SDK 35.
- Si agregas lógica, agrega su comprobación en `pruebas/`.
- No digas que algo funciona en un equipo si solo pasó estas pruebas.

## Firma y lanzamiento a clientes

- La APK se firma con la misma llave de la Tienda SBC y las otras apps (secretos `TIENDA_KEYSTORE_*` o, si no existen, `CODIGOS_KEYSTORE_*`), y la compilación falla si la huella no es la de siempre. Ningún asistente necesita ver la llave: **no la pidas, no la imprimas y no la subas**. Los pull requests se compilan con firma de pruebas.
- La app revisa `publicado/actualizacion.json` al abrirse, descarga la APK, comprueba su SHA-256 y la instala encima.
- **Lanzar a todos los clientes:** 1) sube `versionCode` y `versionName` en `app/build.gradle`; 2) escribe los cambios en `novedades.txt`; 3) pon ese mismo `versionName` en `lanzamiento.txt`. Al llegar a `smart-box-retro-4`, sale para todos.
- **Cambia `lanzamiento.txt` solo si Gerardo pidió lanzar esa versión y ya la probó en un equipo.** No edites `publicado/` a mano.
- Una versión lanzada no se puede bajar: para corregir, lanza otra con `versionCode` mayor.

## Estado (25-12-2026)

- 4.2.0 agrega actualizaciones automáticas. Compila y pasa las pruebas; falta confirmarla en TV Box de 1 GB y en celular con mando.
- Pendiente: código fuente de motores y puente para distribuir, NES y Mega Drive, BIOS libre de Neo Geo.
- Panel 2.1.0: sube en segundo plano (`SubidaService` + `Cola`), con reanudación y un cambio de catálogo cada 20 juegos.
- Panel 2.1.1: carga packs ZIP/RAR4/RAR5 de forma automática con licencia guardada; extrae SFC/SMC y ZIP anidados, conserva las revisiones de licencia y la cola. Máximo 300 ROMs por pack. Falta confirmar la extracción RAR en un Android real.
- Panel 2.1.2: los packs no solicitan licencia. Se registra como no indicada, sin presumir derechos. Se mantienen filtros comerciales, BIOS y licencia manual para ROM individual.
- 4.2.1: importación local de ZIP continúa si una carátula supera 4 MiB y reconoce FIG/SWC y archivos sin extensión con cabecera SNES coherente. Sin cambios en publicación de ROMs ni lanzamiento automático.
- Descartado por el dueño: envío de juegos por WiFi.

Al terminar, actualiza esta sección para el siguiente que trabaje.
