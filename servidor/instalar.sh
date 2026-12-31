#!/usr/bin/env bash
# Instala el cerebro de Boxi para clientes en el servidor "nube".
# No toca BoxiHub, Immich ni Nextcloud. Se puede repetir: conserva clave y memoria.
# Uso: sudo bash instalar.sh [dirección del notebook, por ejemplo 192.168.1.50] [modelo, por ejemplo qwen2.5:7b]
set -euo pipefail
export LC_ALL=C.UTF-8
DESTINO="${BOXI_DESTINO:-/srv/nexumid/boxi-atencion}"
ORIGEN="$(cd "$(dirname "$0")" && pwd)"
morir() { printf '\n[ERROR] %s\n' "$1" >&2; exit 1; }

[ "$(id -u)" -eq 0 ] || morir "Ejecuta con sudo."
docker compose version >/dev/null 2>&1 || morir "Falta Docker."
[ -d "$(dirname "$DESTINO")" ] || morir "No existe $(dirname "$DESTINO")."
if [ ! -e "$DESTINO/.env" ] && [ -n "$(ss -Hltn 'sport = :8092')" ]; then morir "El puerto 8092 está ocupado por otro programa."; fi

viejo() { [ -e "$DESTINO/.env" ] && sed -n "s/^$1=//p" "$DESTINO/.env" || true; }
# El notebook y el modelo salen de BoxiHub, si ya los pusiste ahí
hub() { docker exec boxihub_boxi python -c "import sqlite3,sys;r=sqlite3.connect('/datos/boxi.db').execute('SELECT valor FROM ajustes WHERE clave=?',(sys.argv[1],)).fetchone();print(r[0] if r else '')" "$1" 2>/dev/null || true; }

NOTEBOOK="${1:-}"
[ -n "$NOTEBOOK" ] || NOTEBOOK="$(hub ollama)"
[ -n "$NOTEBOOK" ] || NOTEBOOK="$(viejo OLLAMA)"
[ -n "$NOTEBOOK" ] || morir "Falta el notebook. Repite así: sudo bash instalar.sh 192.168.1.50"
[[ "$NOTEBOOK" == *://* ]] || NOTEBOOK="http://$NOTEBOOK"
[[ "$NOTEBOOK" =~ :[0-9]+$ ]] || NOTEBOOK="$NOTEBOOK:11434"
[[ "$NOTEBOOK" =~ ^https?://[A-Za-z0-9.-]+:[0-9]+$ ]] || morir "La dirección del notebook no se entiende: $NOTEBOOK"
MODELO="${2:-}"; MODELO="${MODELO:-$(hub modelo)}"; MODELO="${MODELO:-$(viejo MODELO)}"; MODELO="${MODELO:-qwen3:8b}"
# Si el modelo elegido no está en el notebook, se usa qwen2.5:7b cuando sí está.
HAY="$(curl -fsS -m 8 "$NOTEBOOK/api/tags" 2>/dev/null || true)"
[ -n "$HAY" ] || printf '\n[AVISO] El notebook no responde en %s. Revisa que esté encendido y que Ollama acepte conexiones de la red.\n' "$NOTEBOOK"
if [ -n "$HAY" ] && ! grep -qF "\"$MODELO\"" <<<"$HAY" && grep -qF '"qwen2.5:7b"' <<<"$HAY"; then MODELO=qwen2.5:7b; fi
CLAVE="$(viejo CLAVE)"; CLAVE="${CLAVE:-$(od -An -N20 -tx1 /dev/urandom | tr -d ' \n')}"

mkdir -p "$DESTINO/datos"
chown 1000:1000 "$DESTINO/datos"; chmod 700 "$DESTINO/datos"
install -m 644 "$ORIGEN/docker-compose.yml" "$ORIGEN/atencion.py" "$DESTINO/"
( umask 077; printf 'TZ=America/Santiago\nOLLAMA=%s\nMODELO=%s\nCLAVE=%s\n' "$NOTEBOOK" "$MODELO" "$CLAVE" > "$DESTINO/.env" )
cd "$DESTINO"
docker compose up -d --force-recreate

LISTO=0
for _ in $(seq 30); do curl -fsS -m 3 -o /dev/null http://127.0.0.1:8092/salud 2>/dev/null && { LISTO=1; break; }; sleep 2; done
[ "$LISTO" -eq 1 ] || { docker compose logs --tail 30; morir "No respondió a tiempo. Copia este texto y envíalo."; }

IP="$(command -v tailscale >/dev/null && tailscale ip -4 2>/dev/null | head -1 || true)"
[ -n "$IP" ] || IP="$(ip route get 1.1.1.1 | sed -n 's/.* src \([0-9.]*\).*/\1/p')"
printf '\n[ OK ] Cerebro andando. Notebook: %s, modelo: %s\n' "$NOTEBOOK" "$MODELO"
printf '\nEn Boxi Bot, Ajustes, Cerebro de Boxi, pega este código (no lo compartas):\n\n  http://%s:8092#%s\n\nNo abras el puerto 8092 en el router.\n' "$IP" "$CLAVE"
