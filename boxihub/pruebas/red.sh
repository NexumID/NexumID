#!/usr/bin/env bash
# Red privada de prueba con Headscale (servidor de control libre). El equipo "nube" solo existe
# en su dirección 100.x: el emulador no puede llegar ahí por ningún otro camino.
set -euo pipefail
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
sleep 6
docker exec headscale headscale users create casa
K=$(docker exec headscale headscale preauthkeys create --user 1 --reusable | tail -1 | tr -d '[:space:]')
docker run -d --name nodo --cap-add NET_ADMIN --device /dev/net/tun --add-host host.docker.internal:host-gateway \
  -e TS_AUTHKEY="$K" -e TS_USERSPACE=false -e TS_HOSTNAME=nube \
  -e TS_EXTRA_ARGS="--login-server=http://host.docker.internal:8085" tailscale/tailscale:stable
# Los servicios del servidor, vistos desde su dirección de la red privada
for p in 3000 8090; do docker run -d --name "paso$p" --network container:nodo alpine/socat "TCP-LISTEN:$p,fork,reuseaddr" "TCP:host.docker.internal:$p"; done
for i in $(seq 40); do IP=$(docker exec nodo tailscale ip -4 2>/dev/null || true); [ -n "$IP" ] && docker exec nodo wget -qO- "http://$IP:3000/api/healthz" && break; sleep 2; done
[ -n "$IP" ]
if curl -s -m 4 "http://$IP:3000/" >/dev/null; then echo "La nube de prueba es accesible sin la red privada"; exit 1; fi
echo; echo "Red privada de prueba lista en $IP"
