# NexumID IPTV SBC · recuperación 2.4.8

Cliente Android para móvil y TV, panel independiente para el administrador y GitHub como único servicio de activaciones y configuración. La reproducción sigue dependiendo del proveedor Xtream. La versión anterior 2.4.7 puede permanecer instalada. El cliente nuevo tiene otro identificador y no importa los perfiles locales de la app anterior.

## App 2.4.9 y Panel 2.5.0

Descarga siempre la última versión: [NexumID IPTV SBC](apk/NexumID-IPTV-SBC.apk) · [NexumID Panel SBC](apk/NexumID-Panel-SBC.apk). Cada versión que se une a main se compila y se firma sola, y la app la ofrece a todos los equipos para que se instale encima. Detalles en [CLAUDE.md](CLAUDE.md).

- **Panel 2.5.0**, más liviano. Tiene tres pestañas: Clientes, Fondos y Ajustes. La lista de clientes ocupa toda la pantalla y al tocar uno se abre su ficha. Arriba de la ficha están el vencimiento y el botón Renovar. Las listas Xtream y las acciones de baja van plegadas. El token y el respaldo pasan a Ajustes. Usa la misma agenda local que el panel 2.4.9.
- **Fondos en alta calidad.** Con una sola imagen se generan 1920 × 1080 y 1080 × 1920 en JPEG de alta calidad, de hasta 3 MB. Puedes subir una imagen vertical distinta y mover el encuadre. La vista previa simula las tarjetas TV en vivo, Películas y Series con el mismo oscurecido que aplica la app, para que compruebes que no tapan nada.
- **App 2.4.9 (26).** El fondo remoto aparece solo en el menú principal (TV en vivo, Películas y Series). Se decodifica en color completo al tamaño de la pantalla, hasta 1920 px, o 1280 px en equipos con poca RAM. Queda guardado en el equipo, así que aparece al abrir sin descargarlo de nuevo, y si falla la red se mantiene el último fondo.

## Panel 2.4.9 · gestión de clientes

[Descargar panel 2.4.9](apk/NexumID-Panel-SBC-2.4.9.apk). Antes de actualizar desde el panel 2.4.8 exporta su índice si hiciste cambios. Instala encima y abre ese JSON una vez. El cliente IPTV sigue en 2.4.8.

Busca por nombre o código y toca una ficha. Los accesos rápidos suman 3, 30 o 90 días desde la fecha vigente o desde hoy si ya venció. También puedes elegir el día con el calendario.

- **Actualizar fecha y nombre** conserva las listas y el mensaje de la activación publicada. Solo el vencimiento se sincroniza con el equipo. El nombre queda en el teléfono.
- **Guardar solo en la agenda** permite registrar una fecha sin conexión. Esta opción no renueva el acceso remoto.
- **Cargar listas de GitHub para editar** recupera los datos de equipos ya activados en este repositorio. Modifica los campos y pulsa **Guardar y activar en GitHub**. Para trasladar listas a un nuevo código, carga el anterior primero y conserva la ficha anterior hasta desactivarla.
- **Desactivar y conservar ficha** retira las listas publicadas. Para reactivar tendrás que ingresarlas de nuevo.
- **Desactivar y eliminar cliente** publica la baja y luego quita la ficha local. **Quitar solo de la agenda** conserva el acceso remoto. Ambas opciones piden confirmación. Si hay un error al publicar, se conserva la ficha.

La agenda y el token de GitHub quedan guardados en el teléfono y se conservan al cerrar o actualizar el panel. Desde la versión 2.5.1, el token se guarda cifrado con el almacén seguro de Android, y **Desconectar** lo borra. Conserva copias privadas del índice y protege el teléfono con bloqueo de pantalla. El índice no incluye contraseñas.

## Prueba con un solo equipo

1. Instala [NexumID IPTV SBC](apk/NexumID-IPTV-SBC-2.4.8.apk) y anota su código nuevo en privado. Si la instalación antigua todavía reproduce, consérvala.
2. Instala [NexumID Panel SBC](apk/NexumID-Panel-SBC-2.4.9.apk) en tu teléfono Android con WebView actualizado. Alternativa de escritorio, descarga [index.html](panel/index.html) y ábrelo en Chrome localmente.
3. En el panel importa el índice JSON privado y elige el cliente. Comprueba su identidad y el vencimiento. Si el código cambió, reemplázalo por el de la app nueva. Los registros con fecha cero indican «Falta fecha». Asigna una fecha antes de activarlos.
4. En **Conectar a GitHub** usa un token de corta duración y acceso específico al repositorio NexumID/NexumID, permiso **Contents, lectura y escritura**. Se utiliza en memoria. El permiso permite modificar archivos de todo el repositorio. No compartas el token con asistentes ni clientes. Desconéctalo después de usarlo.
5. Completa servidor, usuario y contraseña de la cuenta autorizada del proveedor. El índice solo tiene referencias, cantidad de listas y fechas. Pulsa **Guardar y activar en GitHub**. Exporta el índice antes de cerrar. El panel guarda la agenda en el dispositivo. Importar otra copia reemplaza la agenda local. El panel no guarda las credenciales del proveedor.
6. Verifica que el cliente cargue la lista, reproduzca un canal y siga activo al reabrirlo. Solo después extiende la migración a otros equipos. Si usas el acceso manual, no hace falta conectar el panel para esa prueba.

**Desactivar** publica una activación vencida. Borrar el archivo o recibir un error 404 no equivale a una revocación. Si cambias el código de un equipo que ya usaba esta edición, revoca primero el anterior. Para cortar el acceso a credenciales expuestas, cámbialas en el proveedor.

## Fondo remoto

En **Fondos**, TV y celular son independientes. Cada uno tiene su imagen, su encuadre y su botón para quitarlo. Si publicas solo uno, el otro queda como está. El panel genera 1920 × 1080 para TV y 1080 × 1920 para celular, en JPEG de menos de 3 MB, y muestra la vista previa sobre el menú. Las fechas opcionales siguen el reloj local del dispositivo y se envían como milisegundos UTC. Publicar reemplaza la programación anterior. **Volver al original** desactiva la temporada.

La app 2.4.9 consulta al volver al menú principal, cada cinco minutos como máximo, y guarda el último fondo en el equipo. La 2.4.8 lo consulta en inicio, acceso, activación y selección de modo, solo en memoria. Reinicia la nueva app para consultar de inmediato. No cambia la pantalla de reproducción. GitHub puede demorar la propagación. Un error de red o una imagen inválida deja el fondo incorporado. Solo se admiten rutas de fondos/ con nombres simples y extensiones jpg, jpeg, png o webp. Imágenes públicas, máximo 3 MiB publicados por archivo.

## Privacidad y respaldo

Este repositorio es público. Las activaciones se cifran con el código del dispositivo. Quien conozca ese código y tenga acceso al archivo puede descifrar los datos. No publiques capturas del código. No uses una cuenta compartida ni privilegios del administrador del proveedor. El historial Git conserva versiones anteriores. Los fondos y los APK son públicos. El aviso remoto está deshabilitado.

La bóveda [respaldo.nx](respaldo.nx) contiene la base original 2.4.7, el índice inicial y la firma nueva con su contraseña. Está cifrada con AES-256-GCM y una clave aleatoria independiente. Descarga el archivo y conserva dos copias desconectadas de la clave privada de recuperación, fuera de GitHub. El índice queda congelado a la fecha del rescate. Guarda las nuevas exportaciones por separado.

Para recuperarla, usa un equipo de confianza con Python y cryptography. Revisa el script antes de ejecutarlo. Elige una ruta nueva fuera del repositorio.

```bash
python3 restore.py respaldo.nx /ruta/privada/NexumID-Recuperacion-PRIVADA.txt /ruta/privada/recuperado
```

[Instrucciones para Claude y compilación](CLAUDE.md)
