#!/usr/bin/env bash
# Red privada de prueba con Headscale (servidor de control libre) y un nodo que hace de
# "servidor de casa" en 192.168.77.6, una IP a la que no se llega por ningún otro camino.
set -euo pipefail
cd "$(dirname "$0")"
D=$(mktemp -d); chmod 755 "$D"
cat > "$D/config.yaml" <<'Y'
server_url: http://10.0.2.2:8085
listen_addr: 0.0.0.0:8085
metrics_listen_addr: 127.0.0.1:9090
grpc_listen_addr: 127.0.0.1:50443
noise: {private_key_path: /var/lib/headscale/noise_private.key}
prefixes: {v4: 100.64.0.0/10, v6: "fd7a:115c:a1e0::/48", allocation: sequential}
derp: {server: {enabled: false}, urls: ["https://controlplane.tailscale.com/derpmap/default"], auto_update_enabled: false}
database: {type: sqlite, sqlite: {path: /var/lib/headscale/db.sqlite}}
dns: {magic_dns: false, base_domain: prueba.interno, override_local_dns: false}
unix_socket: /var/run/headscale/headscale.sock
Y
docker run -d --name headscale -p 8085:8085 -v "$D:/etc/headscale:ro" --tmpfs /var/lib/headscale --tmpfs /var/run/headscale headscale/headscale:0.29.9 serve
sleep 6; docker logs headscale | tail -5
docker exec headscale headscale users create casa
K=$(docker exec headscale headscale preauthkeys create --user 1 --reusable | tail -1 | tr -d '[:space:]')
docker run -d --name nodo --cap-add NET_ADMIN --device /dev/net/tun --add-host host.docker.internal:host-gateway \
  -e TS_AUTHKEY="$K" -e TS_USERSPACE=false -e TS_ROUTES=192.168.77.6/32 -e TS_HOSTNAME=nube \
  -e TS_EXTRA_ARGS="--login-server=http://host.docker.internal:8085" tailscale/tailscale:v1.106.8
sleep 12
docker exec nodo ip addr add 192.168.77.6/32 dev lo
docker run -d --name fotos --network container:nodo -v "$PWD:/h:ro" python:3.13-slim sh -c 'pip install -q pillow && python -u /h/servidor.py 2283'
docker exec headscale headscale nodes list
docker exec headscale headscale nodes approve-routes --identifier 1 --routes 192.168.77.6/32
for i in $(seq 30); do docker exec nodo wget -qO- http://192.168.77.6:2283/api/server/ping && break; sleep 2; done
if curl -s -m 4 http://192.168.77.6:2283/ >/dev/null; then echo "La IP de prueba es accesible sin la red privada"; exit 1; fi
echo; echo "Red privada de prueba lista"
