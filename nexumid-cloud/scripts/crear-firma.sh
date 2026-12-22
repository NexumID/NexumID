#!/usr/bin/env bash
# NexumID Cloud · by Smartboxconnect
# Crea la firma permanente de la app y la guarda como secreto en GitHub.
# Con ella, cada versión oficial se instala encima de la anterior.
#
# Uso (sin sudo):  bash crear-firma.sh
#
# La llave no se muestra ni sale de este servidor, salvo hacia los secretos
# cifrados de GitHub. Si se pierde, no se podrá actualizar la app: haz una copia.

set -euo pipefail
export LC_ALL=C
umask 077

REPO=NexumID/NexumID
DIR="$HOME/nexumid-firma"
morir() { printf '\n[ERROR] %s\n' "$1" >&2; exit 1; }

[ "$(id -u)" -ne 0 ] || morir "Ejecútalo sin sudo."
command -v openssl >/dev/null || morir "Falta openssl."
if ! command -v gh >/dev/null; then
  echo ">>> Instalando la herramienta oficial de GitHub (pedirá tu clave del servidor)"
  sudo apt-get update -q && sudo apt-get install -y -q gh
fi

mkdir -p "$DIR"
if [ -s "$DIR/nexumid-cloud.p12" ] && [ -s "$DIR/clave.txt" ]; then
  echo ">>> La firma ya existe: se conserva."
elif [ -n "$(ls -A "$DIR")" ]; then
  morir "$DIR tiene archivos incompletos. No creo otra firma encima; avísame."
else
  echo ">>> Creando la firma"
  openssl rand -hex 24 | tr -d '\n' > "$DIR/clave.txt"
  T=$(mktemp -d)
  trap 'rm -rf "$T"' EXIT
  openssl req -x509 -newkey rsa:4096 -sha256 -days 10950 -nodes -keyout "$T/k.pem" -out "$T/c.pem" \
    -subj "/CN=NexumID Cloud/O=Smartboxconnect/C=CL" 2>/dev/null
  openssl pkcs12 -export -name nexumid-cloud -inkey "$T/k.pem" -in "$T/c.pem" \
    -passout "file:$DIR/clave.txt" -out "$DIR/nexumid-cloud.p12"
fi
HUELLA=$(openssl pkcs12 -in "$DIR/nexumid-cloud.p12" -passin "file:$DIR/clave.txt" -nokeys 2>/dev/null \
  | openssl x509 -noout -fingerprint -sha256 | cut -d= -f2 | tr -d ':' | tr 'A-F' 'a-f')
[ ${#HUELLA} -eq 64 ] || morir "No pude leer la firma creada."

ENTRO=0
if ! gh auth status --hostname github.com >/dev/null 2>&1; then
  echo ">>> Entra a GitHub: abre https://github.com/login/device en el celular y escribe el código que aparece"
  gh auth login --hostname github.com --git-protocol https --web --skip-ssh-key
  ENTRO=1
fi
YA=$(gh secret list --repo "$REPO" | awk '$1=="NEXUMID_CLOUD_KEYSTORE_B64"' || true)
if [ -n "$YA" ]; then
  read -r -p "GitHub ya tiene una firma guardada. Escribe SI para reemplazarla por la de este servidor: " R
  [ "${R^^}" = SI ] || morir "Cancelado. No cambié los secretos."
fi
echo ">>> Guardando los secretos en GitHub"
base64 -w0 "$DIR/nexumid-cloud.p12" | gh secret set NEXUMID_CLOUD_KEYSTORE_B64 --repo "$REPO"
gh secret set NEXUMID_CLOUD_KEYSTORE_PASS --repo "$REPO" < "$DIR/clave.txt"
if [ "$ENTRO" -eq 1 ]; then gh auth logout --hostname github.com >/dev/null 2>&1 || true; fi

printf '\n[ OK ] Firma permanente lista.\nHuella (pública, puedes enviarla): %s\n' "$HUELLA"
echo "Copia de seguridad: guarda la carpeta $DIR también en tu celular."
