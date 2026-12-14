# Servidor Tienda SBC

Worker de Cloudflare + base D1 que hace que cada código de acceso sirva para un solo equipo.

## Activarlo (una sola vez)

1. Cloudflare → My Profile → API Tokens → Create Token → plantilla **Edit Cloudflare Workers**. Agrega el permiso **Account · D1 · Edit**. Crea el token y cópialo.
2. Cloudflare → Workers & Pages: copia tu **Account ID** (columna derecha).
3. GitHub → NexumID/NexumID → Settings → Secrets and variables → Actions → New repository secret:
   - `CLOUDFLARE_API_TOKEN` = el token del paso 1
   - `CLOUDFLARE_ACCOUNT_ID` = el Account ID
   - `TIENDA_ADMIN_KEY` = una clave larga inventada por ti (la usarás en el panel)
4. GitHub → Actions → **Servidor Tienda SBC** → Run workflow.

El flujo crea la base, publica el Worker y escribe su dirección en `tienda/api.json`.
La tienda y el panel la leen de ahí; no hay que recompilar nada.

## Después

- Panel → Configuración → **Clave de administración del servidor** = el mismo `TIENDA_ADMIN_KEY`.
- Panel → Códigos de acceso → **Pasar códigos antiguos al servidor** (una vez).
- Los clientes que ya usaban la tienda quedan activados automáticamente en su equipo al abrirla.

## Pruebas

`worker.js` se probó con una imitación local de D1: activar, rechazo en otro equipo, reactivar en el mismo equipo,
liberar equipo, desactivar, vencer, importar, descargas protegidas y freno a fuerza bruta.
