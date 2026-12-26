# BoxiLink VPN 0.8.4 LAB

## Cambios de la 0.8.4

- Prueba primero hasta 3 servidores estables de Japón (public-vpn), después el resto de Japón y luego los otros países.
- Trae 4 servidores estables dentro de la app (`boxilink-core/src/main/res/raw/boxilink_estables.csv`), para que una instalación nueva pueda conectar aunque la página de VPN Gate esté caída. En el diagnóstico aparece como USE_BUILT_IN. Hay que renovarlos en cada versión: es el mismo formato que publica VPN Gate.
- La clave que traen esos perfiles es la pública que VPN Gate entrega a todos. No es un secreto.

## Cambios de la 0.8.3

- Usa también servidores OpenVPN por TCP, incluidos los estables de Japón que publica VPN Gate. Si el primer intento es UDP, el segundo es TCP, y al revés.
- Un servidor que no responde se descarta a los 12 segundos. Si responde, tiene 20 segundos más para terminar de conectar.
- Si la app envía datos y el servidor no entrega internet, cambia solo a otro (NO_TRAFFIC en el diagnóstico).

## Cambios de la 0.8.2

- Si la página HTTPS de VPN Gate falla o no responde en 2,5 segundos, pide la lista también por HTTP y usa la primera respuesta válida. HTTP no va cifrado: es solo un respaldo y solo hacia `www.vpngate.net`. En el diagnóstico aparece como LIST_READY_HTTP.
- La medición termina apenas hay suficientes servidores rápidos (antes esperaba a los que no respondían).
- En la primera ronda, cada servidor tiene 10 segundos para conectar; en las siguientes, 15.
- Al abrir la app, la lista se actualiza en segundo plano si ya aceptaste usar VPN Gate.

## Cambios de la 0.8.1

- Conecta primero con la lista guardada (hasta 7 días) y la actualiza en segundo plano. Antes, si la lista tenía más de 10 minutos, esperaba la descarga y podía quedarse en FETCH_VPNGATE.
- Cada descarga de la lista tiene un límite total de 25 segundos, incluido el DNS. Si no responde, lo dice y registra DOWNLOAD_TIMEOUT.
- Si ningún servidor guardado responde, descarga la lista nueva en ese momento.
- El último servidor que conectó tiene ventaja. Los que fallan en la sesión pasan al final.
- Cada servidor tiene 15 segundos para conectar.
- Desconectar cancela la búsqueda al instante y queda registrado como STOP_BY_USER.

La pantalla está en `app/` (parte de la 0.6.4, con los textos de la 0.7.1). El motor está en `boxilink-core/` y también se puede integrar en otras apps: ver `boxilink-core/INTEGRAR.md`.

BoxiLink usa OpenVPN (UDP y TCP) con servidores públicos de VPN Gate. Automático busca entre Canadá, Singapur, Emiratos Árabes Unidos, Japón, Indonesia, India y Tailandia.

El tiempo de 1 a 60 segundos comienza después de abrir la aplicación destino. Permanente deja el túnel activo mientras dure esa sesión y permite desconectarlo desde BoxiLink o la notificación. El túnel cubre la aplicación seleccionada. VPN Gate registra conexiones.

## Compilar

Usa JDK 17, Android SDK 35, Build Tools 35.0.0 y acceso a los repositorios declarados en Gradle.

```sh
./gradlew --no-daemon :boxilink-core:testDebugUnitTest :app:testDebugUnitTest :app:assembleRelease
```

Para TV Box ARM (la mayoría), compila sin el motor x86 y el APK baja unos 5 MB:

```sh
./gradlew --no-daemon :app:assembleRelease -Pboxi.abis=armeabi-v7a,arm64-v8a
```

El APK optimizado sin firmar se genera en `app/build/outputs/apk/release/app-release-unsigned.apk`. Para instalarlo, fírmalo con `apksigner`. Para actualizar una instalación existente, usa la misma llave y un código de versión superior al instalado. Si distribuyes la compilación, incluye el código correspondiente y las licencias del motor OpenVPN de acuerdo con sus términos. La revisión fijada se indica en NOTICE.

Para la prueba en equipo, selecciona la app destino y prueba 1 segundo, 60 segundos y Permanente. Comprueba que Android solicite permiso la primera vez, que la app destino se abra después de que OpenVPN confirme el túnel y que los modos temporizados lo cierren. Prueba un país con servidores y uno sin servidores y revisa el selector con control remoto.
