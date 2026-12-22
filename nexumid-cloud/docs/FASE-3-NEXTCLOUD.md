# Fase 3: Nextcloud en la red local

```bash
cd ~/nexumid && git pull
sudo bash nexumid-cloud/scripts/instalar-nextcloud.sh
```

Nextcloud 35.0.4, con PostgreSQL 18 y Valkey propios, en `/srv/nexumid/nextcloud` y el puerto 8080. No comparte nada con Immich.

## Ajustes para 4 GB de RAM

- Apache con 10 procesos como máximo.
- PostgreSQL con 64 MB de memoria compartida y Valkey con 64 MB.
- Vistas previas de hasta 1024 px.
- Sin aplicaciones recomendadas (Office, Talk, correo).

## Límites

- Solo red local y sin HTTPS. No abrir el puerto 8080 en el router.
- Sin respaldo todavía: usar solo archivos de prueba.
- Las fotos van en Immich; Nextcloud es para documentos, APK, ZIP y proyectos.

## Si el equipo queda lento

Detener Nextcloud no borra datos ni afecta a Immich:

```bash
sudo docker compose --project-directory /srv/nexumid/nextcloud down
```
