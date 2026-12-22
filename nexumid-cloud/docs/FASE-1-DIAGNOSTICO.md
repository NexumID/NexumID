# Fase 1: diagnóstico del servidor

El script no instala nada ni modifica discos, servicios o firewall. Solo escribe un informe de texto en la carpeta donde se ejecuta.

## 1. Probar SSH

Desde el PC, en la misma red:

```bash
ssh TU_USUARIO@192.168.1.6
```

Si no conecta, en el propio servidor:

```bash
systemctl status ssh ssh.socket --no-pager
```

## 2. Descargar, revisar y ejecutar

```bash
curl -fsSLO https://raw.githubusercontent.com/NexumID/NexumID/nexumid-cloud-dev/nexumid-cloud/scripts/diagnostico.sh
less diagnostico.sh
sudo bash diagnostico.sh --velocidad
```

`less` permite leerlo antes (se sale con `q`). `sudo` hace falta para ver LVM, SMART y firewall. `--velocidad` envía 25 MB a Cloudflare para medir la subida; se puede omitir.

## 3. Datos que el script no puede ver

1. **IP WAN del router.** Si coincide con la que muestra un sitio como "cuál es mi IP", hay IP pública directa. Si no coincide, hay CGNAT.
2. **Disco para respaldos.** Si hay un segundo disco o un disco USB, y si contiene algo que conservar.
3. **Cantidad de personas** que usarán la nube y tamaño aproximado de las fotos actuales.

## 4. Qué se decide con el resultado

| Dato | Condición | Decisión |
|---|---|---|
| RAM | 8 GB o más | Immich completo y Nextcloud |
| RAM | 6 a 7 GB | Ambos, con reconocimiento facial limitado o en horario nocturno |
| RAM | 4 a 5 GB | Immich sin reconocimiento facial; Nextcloud se evalúa |
| CPU | Sin x86-64-v2 | Immich sin el contenedor de reconocimiento |
| LVM | Espacio sin asignar | Se propone un volumen para datos, con autorización previa |
| Discos | Solo uno | No se cargan fotos únicas hasta tener respaldo en otro disco |
| Red | CGNAT | Se descarta WireGuard directo |

El informe oculta la IP pública, pero muestra el nombre del equipo, IP locales y puertos. No debe subirse al repositorio.
