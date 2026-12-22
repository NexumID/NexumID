#!/usr/bin/env bash
# NexumID Cloud · by Smartboxconnect
# FASE 3: Nextcloud liviano en la red local. No modifica Immich.
#
# Uso: sudo bash instalar-nextcloud.sh
# Se puede ejecutar de nuevo: conserva datos, claves y cuenta.

set -euo pipefail
export LC_ALL=C

PUNTO=/srv/nexumid
DESTINO="$PUNTO/nextcloud"
ORIGEN="$(cd "$(dirname "$0")/../server/nextcloud" && pwd)"

paso()  { printf '\n>>> %s\n' "$1"; }
morir() { printf '\n[ERROR] %s\n' "$1" >&2; exit 1; }
occ()   { docker exec -u www-data nextcloud_app php occ "$@"; }
trap 'printf "\n[ERROR] Se detuvo en la línea %s. Copia este texto y envíalo.\n" "$LINENO" >&2' ERR

[ "$(id -u)" -eq 0 ] || morir "Ejecuta con sudo."
mountpoint -q "$PUNTO" || morir "El volumen de datos no está montado en $PUNTO."
docker compose version >/dev/null 2>&1 || morir "Falta Docker: ejecuta antes instalar-fase2.sh."

paso "1/4 Comprobaciones"
free -h
if [ ! -d "$DESTINO" ]; then
  LIBRE=$(awk '/^MemAvailable/ {print int($2/1024)}' /proc/meminfo)
  [ "$LIBRE" -ge 900 ] || morir "Solo hay $LIBRE MB de RAM disponibles; se necesitan 900. No instalo para no afectar a Immich."
  [ -z "$(ss -Hltn 'sport = :8080')" ] || morir "El puerto 8080 está ocupado por otro programa."
fi

paso "2/4 Descarga e inicio"
mkdir -p "$DESTINO"
chmod 750 "$DESTINO"
cp "$ORIGEN/docker-compose.yml" "$ORIGEN/apache-liviano.conf" "$DESTINO/"
chmod 644 "$DESTINO/apache-liviano.conf"
if [ -e "$DESTINO/.env" ]; then
  echo "Se conserva la configuración .env existente."
else
  [ ! -d "$DESTINO/postgres" ] || morir "Hay una base de datos sin su archivo .env. No creo otra clave."
  CLAVE=$(openssl rand -hex 24)
  ( umask 077; sed "s/^DB_PASSWORD=.*/DB_PASSWORD=$CLAVE/" "$ORIGEN/.env.example" > "$DESTINO/.env" )
fi
cd "$DESTINO"
docker compose config -q
docker compose pull
docker compose up -d

echo "Esperando a Nextcloud (la primera vez tarda varios minutos)..."
LISTO=0
for _ in $(seq 120); do
  if curl -fsS -m 5 http://127.0.0.1:8080/status.php 2>/dev/null | grep -q '"installed"'; then LISTO=1; break; fi
  sleep 5
done
if [ "$LISTO" -ne 1 ]; then
  docker compose ps
  docker compose logs --tail 40
  morir "Nextcloud no respondió a tiempo. Copia este texto y envíalo."
fi

paso "3/4 Tu cuenta"
IP=$(ip route get 1.1.1.1 | sed -n 's/.* src \([0-9.]*\).*/\1/p')
instalado() { curl -fsS -m 10 http://127.0.0.1:8080/status.php 2>/dev/null | grep -q '"installed":true'; }
if instalado; then
  echo "La cuenta ya existe: se conserva."
else
  echo "Abre en el navegador:  http://$IP:8080"
  echo "Crea tu usuario y clave. La base de datos ya viene configurada."
  echo "Si ofrece instalar aplicaciones recomendadas, elige OMITIR: consumen RAM."
  echo "Dejo esta ventana esperando hasta 20 minutos..."
  for _ in $(seq 240); do instalado && break; sleep 5; done
  instalado || morir "No se creó la cuenta a tiempo. Vuelve a ejecutar este script; no se pierde nada."
  sleep 5
fi

paso "4/4 Ajustes"
occ background:cron
occ config:system:set default_phone_region --value=CL
occ config:system:set maintenance_window_start --type=integer --value=7
occ config:system:set trusted_domains 1 --value="$IP:8080"
# Vistas previas más pequeñas: menos RAM y menos disco
occ config:system:set preview_max_x --type=integer --value=1024
occ config:system:set preview_max_y --type=integer --value=1024
occ config:system:set preview_concurrency_new --type=integer --value=1
occ config:system:set preview_concurrency_all --type=integer --value=2
occ status

echo
docker ps --format 'table {{.Names}}\t{{.Status}}'
docker stats --no-stream --format 'table {{.Name}}\t{{.MemUsage}}'
free -h
printf '\n[ OK ] Nextcloud funciona en http://%s:8080\n' "$IP"
