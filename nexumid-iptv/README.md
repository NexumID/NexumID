# NexumID IPTV SBC · recuperación 2.4.8

Cliente Android para móvil y TV, panel independiente para el administrador y GitHub como único servicio de activaciones y configuración. La reproducción sigue dependiendo del proveedor Xtream. La versión anterior 2.4.7 puede permanecer instalada. El cliente nuevo tiene otro identificador y no importa los perfiles locales de la app anterior.

## Prueba con un solo equipo

1. Instala [NexumID IPTV SBC](apk/NexumID-IPTV-SBC-2.4.8.apk) y anota su código nuevo en privado. Si la instalación antigua todavía reproduce, consérvala.
2. Instala [NexumID Panel SBC](apk/NexumID-Panel-SBC-2.4.8.apk) en tu teléfono Android con WebView actualizado. Alternativa de escritorio, descarga [index.html](panel/index.html) y ábrelo en Chrome localmente.
3. En el panel importa el índice JSON privado y elige el cliente. Comprueba su identidad y el vencimiento. Si el código cambió, reemplázalo por el de la app nueva. Los registros con fecha cero se muestran como indefinidos. Confirma esa condición antes de activarlos.
4. En **Conectar a GitHub** usa un token de corta duración y acceso específico al repositorio NexumID/NexumID, permiso **Contents, lectura y escritura**. Se utiliza en memoria. El permiso permite modificar archivos de todo el repositorio. No compartas el token con asistentes ni clientes. Desconéctalo después de usarlo.
5. Completa servidor, usuario y contraseña de la cuenta autorizada del proveedor. El índice solo tiene referencias, cantidad de listas y fechas. Pulsa **Cifrar y activar**. Exporta el índice antes de cerrar. Repite la importación en la próxima sesión. El panel no guarda las credenciales del proveedor.
6. Verifica que el cliente cargue la lista, reproduzca un canal y siga activo al reabrirlo. Solo después extiende la migración a otros equipos. Si usas el acceso manual, no hace falta conectar el panel para esa prueba.

**Desactivar** publica una activación vencida. Borrar el archivo o recibir un error 404 no equivale a una revocación. Si cambias el código de un equipo que ya usaba esta edición, revoca primero el anterior. Para cortar el acceso a credenciales expuestas, cámbialas en el proveedor.

## Fondo remoto

En **Fondos** elige TV horizontal y/o celular vertical. El panel recorta al centro en 1280 × 720 y 720 × 1280, convierte a JPEG y muestra la vista previa. Si omites un formato, se usa el original. Las fechas opcionales siguen el reloj local del dispositivo y se envían como milisegundos UTC. Publicar reemplaza la programación anterior. **Volver al original** desactiva la temporada.

El cliente consulta al volver al inicio, acceso, activación o selección de modo, con caché en memoria de cinco minutos por orientación. Reinicia la nueva app para consultar de inmediato. No cambia la pantalla de reproducción. GitHub puede demorar la propagación. Un error de red o una imagen inválida deja el fondo incorporado. Solo se admiten rutas de fondos/ con nombres simples y extensiones jpg, jpeg, png o webp. Imágenes públicas, máximo 3 MiB publicados por archivo.

## Privacidad y respaldo

Este repositorio es público. Las activaciones se cifran con el código del dispositivo. Quien conozca ese código y tenga acceso al archivo puede descifrar los datos. No publiques capturas del código. No uses una cuenta compartida ni privilegios del administrador del proveedor. El historial Git conserva versiones anteriores. Los fondos y los APK son públicos. El aviso remoto está deshabilitado.

La bóveda [respaldo.nx](respaldo.nx) contiene la base original 2.4.7, el índice inicial y la firma nueva con su contraseña. Está cifrada con AES-256-GCM y una clave aleatoria independiente. Descarga el archivo y conserva dos copias desconectadas de la clave privada de recuperación, fuera de GitHub. El índice queda congelado a la fecha del rescate. Guarda las nuevas exportaciones por separado.

Para recuperarla, usa un equipo de confianza con Python y cryptography. Revisa el script antes de ejecutarlo. Elige una ruta nueva fuera del repositorio.

```bash
python3 restore.py respaldo.nx /ruta/privada/NexumID-Recuperacion-PRIVADA.txt /ruta/privada/recuperado
```

[Instrucciones para Claude y compilación](CLAUDE.md)
