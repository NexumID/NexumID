#!/usr/bin/env bash
# BoxiHub · by Smartboxconnect
# Instala el GitHub propio (Forgejo) y el cerebro de Boxi en el servidor "nube".
# No modifica Immich ni Nextcloud. Se puede ejecutar de nuevo: conserva datos y cuenta.
#
# Uso: sudo bash instalar.sh
set -euo pipefail
export LC_ALL=C.UTF-8

PUNTO="${BOXIHUB_PUNTO:-/srv/nexumid}"
DESTINO="$PUNTO/boxihub"
ORIGEN="$(cd "$(dirname "$0")" && pwd)"

paso()  { printf '\n>>> %s\n' "$1"; }
morir() { printf '\n[ERROR] %s\n' "$1" >&2; exit 1; }
trap 'printf "\n[ERROR] Se detuvo en la línea %s. Copia este texto y envíalo.\n" "$LINENO" >&2' ERR

[ "$(id -u)" -eq 0 ] || morir "Ejecuta con sudo."
[ -n "${BOXIHUB_PRUEBA:-}" ] || mountpoint -q "$PUNTO" || morir "El volumen de datos no está montado en $PUNTO."
docker compose version >/dev/null 2>&1 || morir "Falta Docker."

paso "1/4 Comprobaciones"
if [ ! -d "$DESTINO" ]; then
  RAM=$(awk '/^MemAvailable/ {print int($2/1024)}' /proc/meminfo)
  DISCO=$(df -Pm "$PUNTO" | awk 'NR==2 {print $4}')
  echo "RAM disponible: $RAM MB. Disco libre: $DISCO MB."
  [ "$RAM" -ge 600 ] || morir "Se necesitan 600 MB de RAM disponibles. No instalo para no afectar a Immich."
  [ "$DISCO" -ge 10000 ] || morir "Se necesitan 10 GB libres en $PUNTO."
  for p in 3000 8090; do
    [ -z "$(ss -Hltn "sport = :$p")" ] || morir "El puerto $p está ocupado por otro programa."
  done
fi

paso "2/4 Descarga e inicio"
mkdir -p "$DESTINO/forgejo" "$DESTINO/boxi"
chmod 755 "$DESTINO"
chown 1000:1000 "$DESTINO/forgejo" "$DESTINO/boxi"
cp "$ORIGEN/docker-compose.yml" "$DESTINO/"
install -m 644 "$ORIGEN/cerebro.py" "$DESTINO/cerebro.py"
[ -e "$DESTINO/.env" ] || install -m 600 "$ORIGEN/.env.example" "$DESTINO/.env"
cd "$DESTINO"
docker compose config -q
docker compose pull -q
docker compose up -d
docker compose restart boxi >/dev/null

echo "Esperando a Forgejo..."
LISTO=0
for _ in $(seq 60); do
  if curl -fsS -m 5 -o /dev/null http://127.0.0.1:3000/api/healthz 2>/dev/null && curl -fsS -m 5 -o /dev/null http://127.0.0.1:8090/salud 2>/dev/null; then LISTO=1; break; fi
  sleep 3
done
if [ "$LISTO" -ne 1 ]; then
  docker compose ps
  docker compose logs --tail 30
  morir "No respondió a tiempo. Copia este texto y envíalo."
fi

paso "3/4 Tu cuenta"
fj() { docker exec -u git boxihub_forgejo forgejo "$@"; }
if [ "$(fj admin user list | wc -l)" -gt 1 ]; then
  echo "La cuenta ya existe: se conserva."
else
  USUARIO="${BOXIHUB_USUARIO:-}"; CLAVE="${BOXIHUB_CLAVE:-}"
  while ! [[ "$USUARIO" =~ ^[a-z0-9][a-z0-9_-]{2,30}$ ]] || [ "$USUARIO" = admin ]; do
    read -rp "Usuario (minúsculas y sin espacios, por ejemplo gerardo): " USUARIO </dev/tty
  done
  while [ "${#CLAVE}" -lt 10 ]; do
    read -rsp "Contraseña (mínimo 10 caracteres, no se ve al escribir): " CLAVE </dev/tty; echo
    read -rsp "Repítela: " OTRA </dev/tty; echo
    [ "$CLAVE" = "$OTRA" ] || { echo "No coinciden."; CLAVE=""; }
  done
  fj admin user create --admin --username "$USUARIO" --password "$CLAVE" --email "$USUARIO@nexumid.cl" --must-change-password=false
fi

paso "4/4 Resultado"
IP=$(ip route get 1.1.1.1 | sed -n 's/.* src \([0-9.]*\).*/\1/p')
TS=$(command -v tailscale >/dev/null && tailscale ip -4 2>/dev/null | head -1 || true)
docker stats --no-stream --format 'table {{.Name}}\t{{.MemUsage}}'
printf '\n[ OK ] Listo. En BoxiHub escribe una de estas direcciones:\n'
printf '  En tu casa:        http://%s:3000\n' "$IP"
if [ -n "$TS" ]; then printf '  Desde cualquier parte: http://%s:3000  (con Tailscale encendido)\n' "$TS"; fi
printf '\nNo abras los puertos 3000 ni 8090 en el router.\n'
