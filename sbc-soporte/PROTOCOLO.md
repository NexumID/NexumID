# Protocolo del soporte remoto SBC

Lo hablan los tres lados: la **Tienda SBC** (TV Box del cliente), el **panel web** y la **app de técnico**.
El servidor `sbc-soporte` solo reenvía: lo que manda el técnico llega al TV y viceversa.

## 1. El cliente pide ayuda

```
POST /v1/pedir
{ "token": "<token de la tienda>", "dispositivo": "<Acceso.dispositivo()>",
  "modelo": "Xiaomi MiBox S", "android": "9", "version": "1.0.25" }
→ { "ok": true, "codigo": "482913", "expira": "2026-…", "ws": "wss://…/v1/tv?sala=…&clave=…" }
```

La tienda muestra el código grande y abre el WebSocket `ws`. Si se corta internet, vuelve a conectarse
al mismo `ws` (la solicitud sigue viva hasta que vence o alguien la termina).

## 2. El técnico entra

```
GET  /v1/tecnico/solicitudes           (Authorization: Bearer CLAVE)
POST /v1/tecnico/entrar {codigo}       → { ws: "wss://…/v1/tecnico/ws?sala=…&ticket=…", cliente, modelo, … }
```

El ticket sirve una sola vez y vence en 60 s. Para reconectar se vuelve a llamar a `entrar`.

## 3. Mensajes

Todos son JSON de texto con un campo `t`, salvo las imágenes de pantalla, que son **binarias (JPEG)**.
`id` es opcional: si viene, el TV responde con `{t:"res", id, ok, msg}`.

### Servidor → ambos
| Mensaje | Significado |
|---|---|
| `{t:"bienvenido", codigo, expira}` | Conectado a la sala |
| `{t:"tecnico", conectado}` | (al TV) el técnico entró o salió: con `true` empieza a enviar pantalla, con `false` se detiene |
| `{t:"estado", tv, tecnico}` | (al técnico) quién está conectado |
| `{t:"fin", motivo}` | Sesión terminada (`cliente`, `tecnico`, `tiempo`, `nueva`) |
| `{t:"pong"}` | Respuesta a `{t:"ping"}` (mantener viva la conexión cada 25 s) |

### TV → técnico
| Mensaje | Significado |
|---|---|
| binario JPEG | Una imagen de la pantalla. El TV no manda la siguiente hasta recibir `{t:"ok"}` (o pasen 2 s) |
| `{t:"hola", modelo, android, ancho, alto, control, version}` | Al conectar. `control:false` = la Accesibilidad no está activa (solo se puede ver) |
| `{t:"res", id, ok, msg}` | Resultado de una orden |
| `{t:"apps", id, lista:[{nombre, paquete, version, sistema}]}` | Apps instaladas |
| `{t:"info", id, datos:{…}}` | Información del equipo (texto libre: `Android`, `Modelo`, `Almacenamiento libre`, …) |
| `{t:"aviso", msg}` | Mensaje para mostrar al técnico |
| `{t:"fin"}` | El cliente presionó "Terminar" |

### Técnico → TV
| Mensaje | Qué hace el TV |
|---|---|
| `{t:"ok"}` | Imagen recibida: puede mandar la siguiente |
| `{t:"tecla", k}` | `arriba` `abajo` `izquierda` `derecha` `ok` `atras` `inicio` `recientes` `menu` |
| `{t:"toque", x, y}` | Clic en ese punto (x, y de 0 a 1) |
| `{t:"mantener", x, y}` | Mantener presionado en ese punto |
| `{t:"deslizar", x1, y1, x2, y2}` | Deslizar |
| `{t:"texto", v}` | Escribe el texto en el campo con foco |
| `{t:"ajustes", v}` | Abre un ajuste: `general` `wifi` `red` `apps` `almacenamiento` `fecha` `pantalla` `sonido` `accesibilidad` `fuentes` `desarrollador` |
| `{t:"apps", id}` | Pide la lista de apps |
| `{t:"info", id}` | Pide la información del equipo |
| `{t:"abrir", paquete, id}` | Abre una app |
| `{t:"detalle", paquete, id}` | Abre la ficha de la app (borrar caché, forzar cierre) |
| `{t:"desinstalar", paquete, id}` | Pide desinstalar (Android muestra la confirmación; el técnico la acepta) |
| `{t:"instalar", nombre, url, sha256, paquete, id}` | Descarga e instala un APK de la tienda |
| `{t:"calidad", v}` | `baja` `normal` `alta` |
| `{t:"fin"}` | Termina la sesión |
