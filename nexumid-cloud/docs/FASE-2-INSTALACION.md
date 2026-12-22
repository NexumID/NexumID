# Fase 2: volumen, Docker e Immich

Servidor diagnosticado el 22-12-2026: Intel i3-6100, 4 GB de RAM, un disco mecánico de 1 TB con 828 GB sin asignar, 125 Mb/s de subida e indicios de CGNAT.

## Instalar

```bash
git clone --depth 1 --filter=blob:none --sparse -b nexumid-cloud-dev https://github.com/NexumID/NexumID.git nexumid
cd nexumid
git sparse-checkout set nexumid-cloud
sudo bash nexumid-cloud/scripts/instalar-fase2.sh
```

## Qué hace

1. Instala `smartmontools` y revisa la salud del disco. Si falla, se detiene.
2. Pide confirmación, crea un volumen nuevo de 700 GB y lo monta en `/srv/nexumid`. Quedan unos 128 GB de reserva.
3. Instala Docker desde su repositorio oficial. Docker no arranca si el volumen no está montado.
4. Instala Immich 4.0.1 en `/srv/nexumid/immich`, sin reconocimiento facial, con una clave de base de datos aleatoria.
5. Comprueba que Immich responda.

`docker-compose.yml` es el archivo oficial sin cambios. Los ajustes propios están en `docker-compose.override.yml`.

## Límites de esta etapa

- Solo red local y sin HTTPS. No abrir el puerto 2283 en el router.
- **No hay respaldo.** Subir solo copias de prueba.
- Nextcloud se agrega después de medir la RAM disponible.

## Comandos útiles

```bash
cd /srv/nexumid/immich          # requiere sudo -i
docker compose ps               # estado
docker compose logs --tail 50   # registros
docker compose down             # detener; conserva los datos
docker compose up -d            # iniciar
docker stats --no-stream        # consumo de RAM
```
