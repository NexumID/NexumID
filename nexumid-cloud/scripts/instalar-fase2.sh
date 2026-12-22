#!/usr/bin/env bash
# NexumID Cloud · by Smartboxconnect
# FASE 2: volumen de datos, Docker oficial e Immich en la red local.
#
# Uso: sudo bash instalar-fase2.sh
#
# Se puede ejecutar de nuevo: lo que ya está hecho se conserva.
# No formatea nada existente. Solo da formato a un volumen NUEVO, creado
# por este script en espacio LVM sin asignar, y pide confirmación antes.

set -euo pipefail
export LC_ALL=C DEBIAN_FRONTEND=noninteractive

VG=ubuntu-vg
LV=nexumid-datos
TAM_GB=700
PUNTO=/srv/nexumid
DEV="/dev/$VG/$LV"
ORIGEN="$(cd "$(dirname "$0")/../server/immich" && pwd)"
DESTINO="$PUNTO/immich"

paso()  { printf '\n>>> %s\n' "$1"; }
morir() { printf '\n[ERROR] %s\n' "$1" >&2; exit 1; }
confirmar() {
  local r=""
  read -r -p "$1 Escribe SI para continuar: " r || true
  [ "${r^^}" = "SI" ] || morir "Cancelado. No se hizo este paso."
}
trap 'printf "\n[ERROR] Se detuvo en la línea %s. Copia este texto y envíalo.\n" "$LINENO" >&2' ERR

[ "$(id -u)" -eq 0 ] || morir "Ejecuta con sudo."
. /etc/os-release
[ "${ID:-}" = ubuntu ] && [ "${VERSION_ID:-}" = 26.04 ] || morir "Este script es para Ubuntu 26.04."
[ "$(dpkg --print-architecture)" = amd64 ] || morir "Este script es para amd64."

paso "1/5 Salud del disco"
apt-get update -q
apt-get install -y -q smartmontools ca-certificates curl openssl
DISCO=$(lsblk -dnro NAME,TYPE | awk '$2=="disk" && $1 ~ /^(sd|nvme|vd)/ {print $1; exit}')
SMART=$(smartctl -H -A "/dev/$DISCO" || true)
echo "$SMART" | grep -Ei 'overall-health|Reallocated_Sector|Current_Pending|Offline_Uncorrect|Power_On_Hours' || echo "El disco no entrega datos SMART."
if echo "$SMART" | grep -qi 'FAILED!'; then morir "El disco /dev/$DISCO informa fallo SMART. No conviene guardar datos en él."; fi
MALOS=$(echo "$SMART" | awk '/Reallocated_Sector|Current_Pending|Offline_Uncorrect/ {s+=$10} END {print s+0}')
[ "$MALOS" -eq 0 ] || confirmar "El disco tiene $MALOS sectores con problemas y podría fallar."

paso "2/5 Volumen para datos"
if lvs "$VG/$LV" >/dev/null 2>&1; then
  echo "El volumen ya existe: se conserva."
  [ "$(blkid -s TYPE -o value "$DEV" || true)" = ext4 ] || morir "El volumen existe pero no es ext4. No lo toco."
else
  LIBRE=$(vgs --noheadings --units g --nosuffix -o vg_free "$VG" | tr -d ' ' | cut -d. -f1)
  [ "$LIBRE" -ge "$TAM_GB" ] || morir "Hay $LIBRE GB libres en $VG y se necesitan $TAM_GB."
  echo "Se creará un volumen nuevo de $TAM_GB GB en los $LIBRE GB sin asignar."
  echo "Ubuntu y tus archivos actuales no se tocan."
  confirmar "¿Crear el volumen?"
  # -Wn: si apareciera una firma antigua, LVM no la borra y blkid la detecta abajo
  lvcreate -y -Wn -L "${TAM_GB}G" -n "$LV" "$VG"
  if [ -n "$(blkid -p -s TYPE -o value "$DEV" || true)" ]; then
    morir "El espacio contiene restos de un sistema de archivos. No lo formateo; avísame."
  fi
  mkfs.ext4 -q -L nexumid-datos "$DEV"
fi

if ! mountpoint -q "$PUNTO"; then
  mkdir -p "$PUNTO"
  [ -z "$(ls -A "$PUNTO")" ] || morir "$PUNTO ya tiene archivos y no es el volumen. No sigo."
  UUID=$(blkid -s UUID -o value "$DEV")
  [ -n "$UUID" ] || morir "No pude leer el identificador del volumen."
  if ! grep -q "$UUID" /etc/fstab; then
    cp -a /etc/fstab "/etc/fstab.antes-nexumid-$(date +%Y%m%d%H%M%S)"
    printf 'UUID=%s %s ext4 defaults,nofail 0 2\n' "$UUID" "$PUNTO" >> /etc/fstab
  fi
  systemctl daemon-reload
  mount "$PUNTO"
fi
mountpoint -q "$PUNTO" || morir "El volumen no quedó montado."
df -h "$PUNTO"

paso "3/5 Docker oficial"
if command -v docker >/dev/null 2>&1; then
  echo "Docker ya está instalado: se conserva."
else
  install -m 0755 -d /etc/apt/keyrings
  curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
  chmod a+r /etc/apt/keyrings/docker.asc
  cat > /etc/apt/sources.list.d/docker.sources <<FUENTE
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: ${UBUNTU_CODENAME:-$VERSION_CODENAME}
Components: stable
Architectures: amd64
Signed-By: /etc/apt/keyrings/docker.asc
FUENTE
  apt-get update -q
  apt-get install -y -q docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
fi
# Docker no arranca si el volumen no está montado: así Immich nunca parte vacío
mkdir -p /etc/systemd/system/docker.service.d
printf '[Unit]\nRequiresMountsFor=%s\n' "$PUNTO" > /etc/systemd/system/docker.service.d/nexumid.conf
systemctl daemon-reload
systemctl enable --now docker
docker compose version

paso "4/5 Immich"
mkdir -p "$DESTINO"
chmod 750 "$DESTINO"
cp "$ORIGEN/docker-compose.yml" "$ORIGEN/docker-compose.override.yml" "$DESTINO/"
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

paso "5/5 Comprobación (hasta 5 minutos)"
LISTO=0
for _ in $(seq 60); do
  if curl -fsS -m 5 http://127.0.0.1:2283/api/server/ping 2>/dev/null | grep -q pong; then LISTO=1; break; fi
  sleep 5
done
docker compose ps
echo
free -h
if [ "$LISTO" -ne 1 ]; then
  docker compose logs --tail 40
  morir "Immich no respondió a tiempo. Copia este texto y envíalo."
fi
IP=$(ip route get 1.1.1.1 | sed -n 's/.* src \([0-9.]*\).*/\1/p')
printf '\n[ OK ] Immich responde. Abre en el celular, en la misma Wi-Fi: http://%s:2283\n' "$IP"
echo "Crea la cuenta de inmediato: la primera cuenta es la del administrador."
