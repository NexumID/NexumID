# Soporte remoto SBC

Servidor del soporte remoto: el cliente pide ayuda desde la Tienda SBC y el técnico entra a su TV Box
desde el panel web (PC o celular) o desde la app de técnico.

- Worker de Cloudflare **aparte** de la tienda (`sbc-soporte`), así una falla acá nunca afecta las activaciones.
- Usa la misma base D1 `sbc-tienda`: **lee** los códigos de acceso (para saber qué cliente pide ayuda)
  y solo **escribe** en su tabla propia `soporte`.
- Un Durable Object `Sala` por solicitud hace de puente en vivo (WebSockets con hibernación: barato).
- El panel del técnico es la página principal del Worker.
- Mensajes entre TV y técnico: ver [PROTOCOLO.md](PROTOCOLO.md).

## Publicarlo

Usa los mismos secretos de GitHub que el servidor de la tienda (`CLOUDFLARE_API_TOKEN`, `CLOUDFLARE_ACCOUNT_ID`).
La clave del técnico es `SOPORTE_KEY`; si no la creas, se usa `TIENDA_ADMIN_KEY`.

GitHub → Actions → **Servidor Soporte SBC** → Run workflow (también se publica solo al cambiar `sbc-soporte/`).
Al terminar, el resumen del flujo muestra la dirección del panel (`https://sbc-soporte.<tu-subdominio>.workers.dev`).

La tienda encuentra este servidor sola: toma la dirección de `tienda/api.json` y cambia `sbc-tienda` por `sbc-soporte`.

## Seguridad

- El cliente solo puede pedir soporte con un acceso válido de la tienda (token + equipo).
- Cada sesión tiene un código de 6 dígitos y una clave de sala que solo conoce ese TV.
- El técnico entra con su clave y recibe un ticket de un solo uso que vence en 60 segundos.
- Una solicitud sin técnico vence a los 30 minutos; una sesión dura como máximo 60 minutos.
- El cliente ve un aviso permanente mientras hay un técnico conectado y puede cortar cuando quiera.

## Pruebas

`worker.js` se probó con imitaciones locales de D1, Durable Objects y WebSockets: pedir ayuda (token inválido,
de otro equipo, desactivado), clave de sala, clave de técnico, ticket de un solo uso, imágenes y órdenes en ambos
sentidos, salida y regreso del técnico, corte y reconexión del TV, solicitud nueva que cierra la anterior,
fin por el técnico, por el cliente, por tiempo y desde el panel, y limpieza de solicitudes vencidas.
