# Smart Box Retro — administrador
Panel estático para `NexumID/retro-juegos`. No instala dependencias ni modifica la tienda SBC.

## Acceso
Entrar al panel por HTTPS. Crear un token fine-grained de GitHub limitado al repositorio retro-juegos, permiso Contents: read/write; seleccionar vencimiento corto. No usar tokens clásicos de alcance global ni compartirlos. El token permanece en memoria hasta desconectar o recargar. No se almacena en el sitio.

## Importación
1. Elegir consola y modo (ZIP exterior con ROMs o archivos individuales).
2. Indicar licencia real y confirmar autorización de distribución pública.
3. Analizar: se valida CRC de ZIP exterior, tamaños, SHA-256 y duplicados por sistema.
4. Publicar: se crea release borrador, se suben archivos individuales, se publica release y se agrega al catálogo con el SHA vigente. Una falla previa al cambio del catálogo intenta retirar el release. Una respuesta incierta del commit conserva el release para evitar romper enlaces ya escritos.
5. Quitar: retira la entrada del catálogo sin borrar activos, releases ni datos del usuario.

Los ZIP individuales de Neo Geo/Arcade mantienen nombres internos y estructura. Para estos sistemas seleccionar archivos ZIP individuales o un ZIP exterior que los contenga. No se proporcionan BIOS, ROMs ni licencias. La rama smart-box-retro-4 confirma las tres claves SNES / neogeo / arcade y el catálogo remoto. La lista de ROMsets proviene de arcade.tsv del motor. Se comprueba el nombre del set, pero no el contenido completo ni la compatibilidad exacta de cada ROM.

Límites: 512 MiB por lote, 64 MiB por ROM arcade y 16 MiB por ROM SNES, 1000 entradas por ZIP. No soporta ZIP64, cifrado ni múltiples volúmenes. Se requiere navegador moderno con DecompressionStream('deflate-raw').

El esquema observado es {version, games:[{name,system,rom,size,sha256,license}]}; se conserva version y cualquier campo existente. El catálogo original no se altera al instalar el panel.

Validación local: ZIP almacenado, DEFLATE, ZIP anidado de Arcade, ZIP inválido, rechazo por límite y detección de duplicados. Prueba real de autenticación y subida queda pendiente, requiere token del propietario y un archivo de prueba autorizado.

## BIOS Neo Geo
La versión 4.2.2 admite la propiedad opcional `bios.neogeo` del catálogo (url, size, sha256 y license). El modo automático identifica neogeo.zip, comprueba tamaño y CRC declarados requeridos por el motor y publica la BIOS separada del listado de juegos. La APK verifica hash, tamaño e integridad antes de instalarla; conserva BIOS local existente. Se requiere una copia cuya distribución pública esté autorizada: el panel no incluye el firmware ni descarga copias de terceros.

El panel también admite .fig y .swc con cabecera SNES válida (publica con extensión .smc). No incorpora emuladores nuevos; los sistemas ajenos a SNES y al motor Arcade no pueden ejecutarse.
