#!/usr/bin/env bash
# NexumID Cloud · by Smartboxconnect
# FASE 1: diagnóstico del servidor. SOLO LECTURA.
#
# No instala paquetes, no toca discos, particiones, servicios ni firewall.
# Lo único que escribe es el informe, en la carpeta desde donde se ejecuta.
#
# Uso:
#   sudo bash diagnostico.sh               diagnóstico completo
#   sudo bash diagnostico.sh --velocidad   además mide la subida a Internet (envía 25 MB)
#
# Funciona sin sudo, pero entonces no puede leer LVM, SMART ni el firewall.

set -uo pipefail
export LC_ALL=C

VELOCIDAD=0
case "${1:-}" in
  "") ;;
  --velocidad) VELOCIDAD=1 ;;
  -h|--help) sed -n '2,13p' "$0"; exit 0 ;;
  *) echo "Opción desconocida: $1 (usa --help)" >&2; exit 2 ;;
esac

INFORME="nexumid-diagnostico-$(date +%Y%m%d-%H%M%S).txt"
umask 077
if ! : > "$INFORME"; then echo "No puedo escribir en $(pwd)" >&2; exit 1; fi
[ -n "${SUDO_UID:-}" ] && chown "$SUDO_UID:${SUDO_GID:-$SUDO_UID}" "$INFORME"

RESUMEN=()
N_ERR=0
N_AVISO=0
existe()  { command -v "$1" >/dev/null 2>&1; }
titulo()  { printf '\n===== %s =====\n' "$1"; }
ok()      { RESUMEN+=("[ OK  ] $1"); }
aviso()   { RESUMEN+=("[AVISO] $1"); N_AVISO=$((N_AVISO+1)); }
error()   { RESUMEN+=("[ERROR] $1"); N_ERR=$((N_ERR+1)); }
info()    { RESUMEN+=("[INFO ] $1"); }
# Oculta los dos últimos octetos de una IPv4 pública
ocultar() { sed -E 's/([0-9]+\.[0-9]+)\.[0-9]+\.[0-9]+/\1.x.x/g'; }

ES_ROOT=0
[ "$(id -u)" -eq 0 ] && ES_ROOT=1

sistema() {
  titulo "SISTEMA"
  local id="" version="" bonito=""
  if [ -r /etc/os-release ]; then
    id=$(. /etc/os-release; echo "${ID:-}")
    version=$(. /etc/os-release; echo "${VERSION_ID:-}")
    bonito=$(. /etc/os-release; echo "${PRETTY_NAME:-}")
    CODENAME=$(. /etc/os-release; echo "${UBUNTU_CODENAME:-${VERSION_CODENAME:-}}")
  fi
  echo "Sistema:       $bonito ($CODENAME)"
  echo "Kernel:        $(uname -r)"
  echo "Arquitectura:  $(uname -m)"
  echo "Equipo:        $(uname -n)"
  echo "Encendido:     $(uptime -p 2>/dev/null || uptime)"
  existe systemd-detect-virt && echo "Virtualizado:  $(systemd-detect-virt 2>/dev/null || true)"
  if existe timedatectl; then
    echo "Zona horaria:  $(timedatectl show -p Timezone --value 2>/dev/null)"
    echo "Hora sincron.: $(timedatectl show -p NTPSynchronized --value 2>/dev/null)"
  fi
  [ -e /var/run/reboot-required ] && aviso "El sistema tiene un reinicio pendiente por actualizaciones."
  if [ "$id" = ubuntu ] && [ "$version" = 26.04 ]; then ok "Ubuntu 26.04 LTS."
  else aviso "Sistema distinto del esperado: ${bonito:-desconocido}."; fi
  if [ "$(uname -m)" = x86_64 ]; then ok "Arquitectura x86_64."
  else error "Arquitectura $(uname -m); se esperaba x86_64."; fi
}

procesador() {
  titulo "PROCESADOR"
  local nucleos flags f falta=""
  nucleos=$(nproc)
  if existe lscpu; then lscpu | grep -E '^(Model name|CPU\(s\)|Core\(s\)|Thread\(s\)|CPU max MHz|Virtualization)' || true
  else grep -m1 'model name' /proc/cpuinfo; fi
  flags=" $(grep -m1 '^flags' /proc/cpuinfo | cut -d: -f2) "
  # Conjunto que define el nivel x86-64-v2 (pni = SSE3)
  for f in cx16 lahf_lm popcnt pni sse4_1 sse4_2 ssse3; do
    case "$flags" in *" $f "*) ;; *) falta="$falta $f" ;; esac
  done
  if [ -z "$falta" ]; then
    echo "x86-64-v2:     sí"
    ok "CPU x86-64-v2: compatible con el reconocimiento facial de Immich."
  else
    echo "x86-64-v2:     no (falta:$falta)"
    error "CPU sin x86-64-v2: el contenedor de reconocimiento de Immich v3+ no arranca."
  fi
  case "$flags" in *" avx2 "*) echo "AVX2:          sí" ;; *) echo "AVX2:          no" ;; esac
  if   [ "$nucleos" -ge 4 ]; then ok "$nucleos hilos de CPU (Immich recomienda 4)."
  elif [ "$nucleos" -ge 2 ]; then aviso "$nucleos hilos de CPU: es el mínimo de Immich."
  else error "Solo $nucleos hilo de CPU: Immich pide 2 como mínimo."; fi
  echo "Aceleración de video (/dev/dri):"
  ls -l /dev/dri 2>/dev/null || echo "  no disponible"
  existe lspci && lspci | grep -Ei 'vga|3d|display' || true
}

memoria() {
  titulo "MEMORIA"
  free -h
  local gb
  # /proc/meminfo descuenta lo reservado por el equipo: 8 GB físicos muestran ~7,6
  gb=$(awk '/^MemTotal/ {printf "%d", $2/1024/1024 + 0.7}' /proc/meminfo)
  if   [ "$gb" -ge 8 ]; then ok "RAM ~${gb} GB: alcanza el valor recomendado por Immich (Nextcloud se suma aparte)."
  elif [ "$gb" -ge 6 ]; then aviso "RAM ~${gb} GB: es el mínimo de Immich; con Nextcloud queda justo."
  elif [ "$gb" -ge 4 ]; then aviso "RAM ~${gb} GB: Immich solo sin reconocimiento facial, y Nextcloud muy justo."
  else error "RAM ~${gb} GB: insuficiente para Immich y Nextcloud juntos."; fi
  [ "$(awk '/^SwapTotal/ {print $2}' /proc/meminfo)" -eq 0 ] && aviso "No hay memoria de intercambio (swap)."
}

discos() {
  titulo "DISCOS Y PARTICIONES"
  lsblk -o NAME,TYPE,SIZE,FSTYPE,MOUNTPOINTS,MODEL,ROTA,TRAN 2>/dev/null || lsblk
  echo "(ROTA: 1 = disco mecánico, 0 = SSD/NVMe)"
  titulo "ESPACIO EN USO"
  df -hT -x tmpfs -x devtmpfs -x squashfs -x overlay -x efivarfs
  local libre n
  libre=$(df -BG --output=avail / | tail -1 | tr -dc 0-9)
  if [ "$libre" -ge 40 ]; then ok "Partición del sistema con ${libre} GB libres."
  else aviso "Partición del sistema con solo ${libre} GB libres."; fi
  n=$(lsblk -dno NAME,TYPE | awk '$2=="disk" && $1 !~ /^(zram|loop|ram)/' | wc -l)
  if [ "$n" -ge 2 ]; then info "$n discos físicos: revisar cuál sirve para datos y cuál para respaldo."
  else aviso "Un solo disco: el respaldo debe ir a otro disco o equipo; en este mismo no protege."; fi

  titulo "LVM (espacio sin asignar)"
  if ! existe vgs; then echo "LVM no está instalado."
  elif [ "$ES_ROOT" -eq 0 ]; then
    echo "Requiere sudo."
    aviso "Sin sudo no pude ver si LVM tiene espacio sin asignar."
  else
    pvs 2>/dev/null; echo; vgs 2>/dev/null; echo; lvs 2>/dev/null
    local vg gl
    while read -r vg gl; do
      [ -z "$vg" ] && continue
      gl=${gl%%.*}
      [ "${gl:-0}" -ge 5 ] && info "El grupo LVM '$vg' tiene ${gl} GB SIN ASIGNAR: se pueden usar sin formatear."
    done < <(vgs --noheadings --units g --nosuffix -o vg_name,vg_free 2>/dev/null)
  fi

  titulo "RAID"
  if [ -r /proc/mdstat ]; then cat /proc/mdstat; else echo "Sin RAID por software."; fi

  titulo "SALUD DE DISCOS (SMART)"
  if ! existe smartctl; then echo "smartctl no está instalado (no se instala nada)."; info "Salud de los discos sin comprobar: falta smartmontools."
  elif [ "$ES_ROOT" -eq 0 ]; then echo "Requiere sudo."
  else
    local d salida
    for d in $(lsblk -dno NAME,TYPE | awk '$2=="disk" && $1 !~ /^(zram|loop|ram)/{print $1}'); do
      salida=$(smartctl -H -A "/dev/$d" 2>/dev/null)
      echo "--- /dev/$d"
      echo "$salida" | grep -Ei 'overall-health|SMART Health|Reallocated_Sector|Current_Pending|Offline_Uncorrect|Power_On_Hours|Power On Hours|Percentage Used|Media and Data' || echo "  sin datos SMART"
      echo "$salida" | grep -Eqi 'FAILED' && error "El disco /dev/$d informa FALLO SMART: no usarlo para datos."
    done
  fi
}

docker_info() {
  titulo "DOCKER"
  local p encontrados=""
  if existe docker; then
    docker --version
    docker compose version 2>/dev/null || echo "Sin plugin docker compose"
    if docker info >/dev/null 2>&1; then
      docker info --format 'Raíz: {{.DockerRootDir}} | Almacenamiento: {{.Driver}} | Cgroup: {{.CgroupVersion}}' 2>/dev/null
      echo "Contenedores existentes:"
      docker ps -a --format '  {{.Names}} | {{.Image}} | {{.Status}} | {{.Ports}}'
      echo "Volúmenes: $(docker volume ls -q | wc -l)"
    else echo "El servicio Docker no responde (o falta sudo)."; fi
    info "Docker ya está instalado: no se reinstalará sin revisar qué lo usa."
  else echo "Docker no está instalado."; info "Docker no está instalado: corresponde a la FASE 2."; fi
  for p in docker.io docker-compose docker-compose-v2 docker-doc docker-buildx podman-docker containerd runc; do
    dpkg-query -W -f='${Status}' "$p" 2>/dev/null | grep -q 'install ok installed' && encontrados="$encontrados $p"
  done
  if existe snap && snap list docker >/dev/null 2>&1; then encontrados="$encontrados snap:docker"; fi
  if [ -n "$encontrados" ]; then
    echo "Paquetes que chocan con Docker oficial:$encontrados"
    aviso "Hay paquetes que chocan con Docker oficial:$encontrados."
  else echo "Sin paquetes en conflicto."; fi
}

red() {
  titulo "RED LOCAL"
  ip -br -4 addr 2>/dev/null
  echo; ip route show default 2>/dev/null
  local dev vel codigo url nombre
  dev=$(ip route show default 2>/dev/null | awk '{for(i=1;i<NF;i++) if($i=="dev"){print $(i+1); exit}}')
  if [ -n "$dev" ]; then
    vel=$(cat "/sys/class/net/$dev/speed" 2>/dev/null || echo "")
    echo "Interfaz principal: $dev, velocidad: ${vel:-desconocida} Mb/s"
    [ "${vel:-0}" -gt 0 ] 2>/dev/null && [ "$vel" -lt 1000 ] && aviso "Ethernet a ${vel} Mb/s: limita las transferencias locales."
    if ip route show default | grep -q 'proto dhcp'; then
      aviso "La IP llega por DHCP y puede cambiar: conviene reservarla en el router."
    else ok "La IP parece fija (no viene de DHCP)."; fi
  fi

  titulo "PUERTOS EN ESCUCHA"
  if [ "$ES_ROOT" -eq 1 ]; then ss -Hltnp; else ss -Hltn; fi 2>/dev/null | awk '{print $4, $6}' | sort -u
  local puerto
  for puerto in 80 443 2283 8080 5432 6379; do
    [ -n "$(ss -Hltn "sport = :$puerto" 2>/dev/null)" ] && aviso "El puerto $puerto ya está en uso."
  done

  titulo "ACCESO A LAS FUENTES DE SOFTWARE"
  if ! existe curl; then echo "curl no está instalado."; aviso "Falta curl: no pude comprobar las fuentes de software."; return; fi
  while read -r nombre url; do
    codigo=$(curl -s -o /dev/null -m 15 -w '%{http_code}' "$url" 2>/dev/null)
    echo "  $nombre: HTTP $codigo"
    # 401 es normal en los registros: responden, pero piden token
    case "$codigo" in 200|401) ;; *) aviso "No llego a $nombre (HTTP $codigo)." ;; esac
  done <<LISTA
Docker-para-${CODENAME:-ubuntu} https://download.docker.com/linux/ubuntu/dists/${CODENAME:-noble}/Release
Docker-Hub https://registry-1.docker.io/v2/
GitHub-Registry https://ghcr.io/v2/
LISTA

  titulo "SALIDA A INTERNET"
  local publica saltos
  publica=$(curl -4 -s -m 10 https://one.one.one.one/cdn-cgi/trace 2>/dev/null | sed -n 's/^ip=//p')
  echo "IPv4 pública: $(echo "${publica:-desconocida}" | ocultar)  (oculta a propósito)"
  if ip -6 addr show scope global 2>/dev/null | grep -q 'inet6 [23]'; then echo "IPv6 global: sí"; else echo "IPv6 global: no"; fi
  if existe tracepath; then
    saltos=$(timeout 25 tracepath -4 -n -m 4 1.1.1.1 2>/dev/null | grep -oE '[0-9]+(\.[0-9]+){3}' | sort -u)
    if echo "$saltos" | grep -qE '^100\.(6[4-9]|[7-9][0-9]|1[01][0-9]|12[0-7])\.'; then
      aviso "Indicios de CGNAT del proveedor: no se podrían recibir conexiones directas desde fuera."
    else info "Sin indicios de CGNAT en la ruta; se confirma comparando con la IP WAN del router."; fi
  else info "Sin tracepath: CGNAT se comprueba comparando con la IP WAN del router."; fi
  if [ "$VELOCIDAD" -eq 1 ]; then
    echo "Midiendo subida (25 MB hacia speed.cloudflare.com)..."
    local bps
    bps=$(head -c 25000000 /dev/zero | curl -s -m 120 -o /dev/null -w '%{speed_upload}' --data-binary @- https://speed.cloudflare.com/__up 2>/dev/null)
    # %.0f: curl puede devolver decimales según la versión
    if [ "$(awk -v b="${bps:-0}" 'BEGIN{printf "%.0f", b}')" -gt 0 ]; then
      awk -v b="$bps" 'BEGIN{printf "Subida: %.1f Mb/s\n", b*8/1000000}'
    else echo "Subida: no se pudo medir"; fi
  fi
}

ssh_firewall() {
  titulo "SSH Y FIREWALL"
  if [ -n "$(ss -Hltn 'sport = :22' 2>/dev/null)" ]; then
    ok "SSH escucha en el puerto 22; falta probarlo desde otro equipo."
  else aviso "Nada escucha en el puerto 22: SSH no está activo o usa otro puerto."; fi
  if existe systemctl; then
    echo "ssh.service: $(systemctl is-active ssh 2>/dev/null)  ssh.socket: $(systemctl is-active ssh.socket 2>/dev/null)"
  fi
  if [ "$ES_ROOT" -eq 1 ]; then
    existe sshd && sshd -T 2>/dev/null | grep -Ei '^(port|permitrootlogin|passwordauthentication|pubkeyauthentication) '
    if existe ufw; then ufw status; else echo "ufw no está instalado."; fi
  else echo "Configuración de SSH y ufw: requiere sudo."; fi
}

herramientas() {
  titulo "HERRAMIENTAS"
  local h
  for h in git curl openssl restic rclone cloudflared tailscale wg smartctl; do
    if existe "$h"; then echo "  $h: instalado"; else echo "  $h: no"; fi
  done
}

resumen() {
  titulo "RESUMEN"
  printf '%s\n' "${RESUMEN[@]}"
  echo
  echo "Errores: $N_ERR   Avisos: $N_AVISO"
  [ "$ES_ROOT" -eq 0 ] && echo "Ejecutado SIN sudo: faltan datos de LVM, SMART, SSH y firewall."
  return 0
}

CODENAME=""
principal() {
  echo "NexumID Cloud · diagnóstico (solo lectura) · $(date '+%Y-%m-%d %H:%M %Z')"
  sistema; procesador; memoria; discos; docker_info; red; ssh_firewall; herramientas; resumen
}
principal 2>&1 | tee "$INFORME"
echo
echo "Informe guardado en: $(pwd)/$INFORME"
