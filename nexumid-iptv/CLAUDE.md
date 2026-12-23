# Continuidad técnica de NexumID IPTV SBC

Trabaja en NexumID/NexumID, rama main. Limita los cambios a nexumid-iptv/, activaciones/, fondos/ y los tres JSON de updates/ aquí documentados. Mantén intacto el sitio existente. No envíes claves, códigos, nombres de clientes ni cuentas al repositorio en claro, al chat o a los logs. No hace falta entregar la clave de la bóveda a Claude. El dueño puede extraer la base APK y firmar localmente.

## Estado entregado

- La base es el APK original de producción 2.4.7 (24), com.nexumid.iptv. No se recuperó el proyecto Kotlin ni su clave de firma original. patch.py transforma la salida de Apktool de esa base exacta. No edites los archivos ofuscados por nombre en otra base sin verificar las instrucciones.
- app 2.4.8 (25), paquete com.nexumid.iptv.sbc, minSdk 21, target 34. Conserva las clases originales. Cambian paquete, autoridades, permisos propios, etiqueta y versión. La aplicación registra Season al inicializarse. Season.java se compila en classes2.dex. Los siete layouts con brand_bg llevan la etiqueta nxSeason.
- panel 2.4.9 (2), cl.nexumid.panel.sbc, minSdk 24. Implementación nueva HTML/JS + WebView Android. No se recuperó el panel anterior. El índice se importa y exporta de forma local. Se guarda en localStorage bajo nx.clients.v249 en la WebView. Las listas se descifran en memoria al editar. El vencimiento se escribe conservando los demás campos publicados y comprobando el SHA. La baja remota publica una activación vencida, mientras que quitar una ficha local no toca GitHub. No se automatizaron los cambios masivos de servidor.
- En curso, código listo y sin compilar ni firmar: app 2.4.9 (26), con las constantes de Q1/G0 y Q1/e en 0x1a, y panel 2.5.0 (3). patch.py ahora marca nxSeason solo en los dos activity_home.xml (menú TV en vivo / Películas / Series). Season.java decodifica en ARGB_8888 al tamaño de pantalla (tope 1920 px, 1280 px si memoryClass < 96), guarda caché en cacheDir/nx_fondo con un marcador por orientación y conserva el último fondo ante fallos de red. El panel 2.5.0 publica 1920×1080 y 1080×1920 en JPEG bajo 3 000 000 bytes, compatible con el límite de 3 MiB de la 2.4.8. Desde 2.5.0 (27), patch.py reemplaza res/drawable-nodpi/brand_wordmark.png con nexumid-iptv/res/brand_wordmark.png (logo NexumID IPTV, 918×288 con transparencia). Al compilar, publica los APK, sus SHA-256 y actualiza updates/nexumid-iptv.json con el aviso aún desactivado.
- Panel 2.5.1 (4): fondos de TV y celular independientes (publicar uno conserva el otro; quitar uno por formato) y token persistente. En la app se guarda con AES-GCM del AndroidKeyStore (alias nx_panel_token, preferencias nx_secure) mediante NxPrivate.putToken/getToken/clearToken; en el navegador, en localStorage nx.token. Agenda en localStorage nx.clients.v249, que se conserva al actualizar porque el origen https://nxpanel.invalid/ y el paquete no cambian.
- App 2.5.6 (33): cartel de novedades con Boxi (res/whatsnew_cartel.jpg y res/port/), que sale una vez al actualizar; lo controla CARTEL en patch_251.py.
- App 2.5.5 (32), no publicada: igual a la 2.5.4, más el aviso de que las descargas se recomiendan solo en celulares.
- App 2.5.4 (31), no publicada: Descargas.java agrega el botón Descargar en películas y series (y mantener OK sobre un capítulo). Guarda en la carpeta Download con el DownloadManager de Android, de a una, con cola en las preferencias nx_descargas; el receptor DOWNLOAD_COMPLETE parte la siguiente.
  Pistas.java agrega «Idioma y subtítulos» en el reproductor de películas y series; lo elegido queda en nx_audio y nx_subs y se aplica al video siguiente.
- App 2.5.3 (30), no publicada: Vlc.java suma libVLC 3.6.0 (LGPL 2.1, se baja de Maven al compilar) como segundo motor de TV en vivo. Entra si el canal no tiene decodificador de video (por ejemplo MPEG-2 en celulares), si no hay audio reconocible o si no parte en ningún formato; los dos primeros casos quedan recordados por canal (vlc_ch:*). Si tampoco abre, el aviso muestra el código HTTP. Películas y series siguen solo con el motor normal.
- App 2.5.2 (29), no publicada; reemplaza a la 2.5.1, que se descartó: cortaba a los 12 s los canales que parten lento y pasaba al decodificador por software (audio sin imagen). patch_251.py aplica los cambios y stubs/ tiene solo las firmas de las clases ofuscadas para compilar. Watch.java: los canales usan el cliente de red original y, hasta que parten, la lógica original; si un canal ya reproducía y pasa 18 s sin datos, reconecta; cinco cortes en tres minutos (un congelamiento cuenta doble), prueba el otro formato. Películas: lectura de 25 s y reconexión conservando el minuto. Priv.java oculta servidor, usuario y contraseña al cliente.
- Ambos firmados con certificado SHA-256 fba0f97b719e96b0f81e272ae6254f384976b605e4529e2df49cf691699d8582, alias nexumid. Mantén esta firma y los paquetes para las próximas actualizaciones. Aumenta versionCode y ajusta las constantes de Q1/G0 y Q1/e del cliente. No habilites el aviso hasta probar la instalación y verificar SHA-256 sobre el binario publicado.
- updates/nexumid-iptv.json controla las actualizaciones del cliente. updates/nexumid-config.json mantiene por defecto los textos incorporados. Opcionales whatsapp, trialMessage, trialTitle y trialText. updates/fondo.json controla una temporada con enabled, start, end, tv y mobile. Los valores de tiempo se expresan en milisegundos Unix.
- Activación por GitHub Contents API y alternativa raw. El nombre bajo activaciones/ es el prefijo de 32 caracteres hexadecimales de SHA-256 sobre nexumid-activacion: seguido del código canónico de diez caracteres y la extensión .json. La carga usa PBKDF2-HMAC-SHA256 de 60000 iteraciones con sal de 16 bytes, AES-256-GCM, IV de 12 bytes y etiqueta de 128 bits. El panel y la app implementan el mismo formato. Respetar la expiración local en fallos de red y la revocación explícita mediante expires=1. GitHub impone límites de acceso y conserva el historial. Un token nunca se incorpora al cliente.
- Pruebas efectuadas con archivos locales y GitHub simulado. Falta validar en Android físico el WebView, el acceso al selector de archivos, la conexión real con GitHub y la reproducción de cuentas autorizadas. No se han migrado cuentas ni se ha probado la reproducción en vivo.

## Compilar en Linux

Usa Java 21, Android Build Tools 35.0.0, Python 3, zip y unzip. Define TOOLS y BT con rutas absolutas. Dentro de TOOLS coloca estos archivos con los nombres indicados.

| Archivo | Origen |
|---|---|
| apk.jar | iBotPeaches/Apktool v2.11.1, apktool_2.11.1.jar |
| ecj.jar | Maven Central org.eclipse.jdt:ecj:3.38.0 |
| android.jar | Maven Central com.google.android:android:4.1.1.4 |
| json.jar | Maven Central org.json:json:20240303 |
| sdk/android.jar | Android SDK Platform 35 r02 |

El responsable de la firma ejecuta localmente los comandos desde nexumid-iptv/ con la carpeta recuperada fuera de Git. No uses el APK parcheado como base.

```bash
export TOOLS=/ruta/herramientas BT=/ruta/android-sdk/build-tools/35.0.0
export KEYSTORE=/privado/recuperado/nexumid.p12 PASSFILE=/privado/recuperado/clave.txt
bash build.sh /privado/recuperado/nexumid-iptv-2.4.7.apk /tmp/cliente.apk
bash panel/build.sh /tmp/panel.apk
sha256sum /tmp/cliente.apk /tmp/panel.apk
```

Para probar el panel instala playwright, pillow y cryptography en Python y un Chromium compatible. Apunta CHROME al ejecutable si es necesario. Usa un JSON de prueba con una clave ficticia de diez caracteres, datos client, lists, updated y expires. La prueba sustituye las peticiones a GitHub.

```bash
python3 test_panel.py /ruta/privada/indice-de-prueba.json
```

Antes de lanzar, prueba en un celular y un TV Box el alta, el vencimiento, la desactivación, una falla de red sin pérdida de listas, retorno del fondo original y una actualización firmada. Mantén una copia independiente de los archivos y la firma fuera del repositorio.

## Publicar una actualización

Las actualizaciones se publican solas con .github/workflows/nexumid-iptv-apk.yml (secreto NX_VAULT_KEY). En una rama claude/** se crea una versión de prueba en Releases y no se avisa a nadie. Al unir a main, el flujo compila, firma, verifica la firma fba0…8582, copia los APK a nexumid-iptv/apk/ (con nombre versionado y uno fijo, NexumID-IPTV-SBC.apk y NexumID-Panel-SBC.apk), actualiza SHA256SUMS.txt y activa updates/nexumid-iptv.json con la versión, la URL raw de main y el SHA-256. Esto ocurre solo si el versionCode es mayor al publicado.

Para lanzar una versión nueva de la app: en patch.py sube versionCode y versionName (hoy 33 y 2.5.6) y las constantes de Q1/G0 y Q1/e a ese mismo versionCode en hexadecimal (hoy 0x21). Escribe el texto del aviso en novedades.txt, de 300 caracteres como máximo. Prueba la versión de la rama en un equipo antes de unirla a main. El cliente confirma la instalación en Android, y se instala encima porque la firma es la misma.
