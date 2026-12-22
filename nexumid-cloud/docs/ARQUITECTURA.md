# Arquitectura propuesta

Fecha: 22-12-2026. Es una propuesta: se confirma con el informe de la Fase 1. Nada de esto está instalado ni probado.

## Vista general

```text
 App Android (cl.nexumid.cloud)
        |  HTTPS, por red local o VPN
        v
 Traefik (certificados de nexumid.cl)
   |-- fotos.nexumid.cl ----> Immich ----> PostgreSQL propio + Valkey
   |                             '-------> reconocimiento facial (opcional)
   '-- archivos.nexumid.cl -> Nextcloud -> PostgreSQL propio + Redis

 Restic, cada noche: originales + volcados de bases -> otro disco -> copia fuera de casa
```

## Decisiones

| Tema | Decisión | Motivo |
|---|---|---|
| Módulos | Un Compose por servicio: `proxy`, `immich`, `nextcloud`, `respaldo` | Cada uno se actualiza o detiene sin afectar al resto |
| Immich | Serie 4, versión exacta fijada | Es una instalación nueva: partir en la 3 obligaría a migrar base y API al poco tiempo |
| Nextcloud | Serie 35, imagen Docker mantenida por la comunidad | Se integra en Compose; la alternativa All-in-One administra Docker por su cuenta |
| Bases de datos | Una por servicio, sin puertos publicados | Immich necesita su propia imagen con búsqueda vectorial |
| Proxy | Traefik | Obtiene certificados por DNS de Cloudflare, sin abrir puertos 80 ni 443 |
| Duplicados | Fotos y videos solo en Immich; Nextcloud solo archivos | La app decide el destino y no se copia la galería a Nextcloud |
| Actualizaciones | Manuales, con respaldo previo | Immich publica cambios incompatibles entre versiones mayores |

Se fijó Immich 4.0.1, publicada el 21-12-2026 con correcciones de la 4.0.0. Con 4 GB de RAM parte sin reconocimiento facial, y Nextcloud espera a medir el consumo.

## Acceso remoto

Cloudflare Tunnel público **no sirve como vía principal** en el plan gratuito:

- Limita cada petición a 100 MB. Un video mayor subido en una sola petición falla.
- Sus condiciones restringen servir video y muchos archivos grandes por ese camino.

| Opción | Archivos grandes | Condición |
|---|---|---|
| WireGuard propio | Sí | Requiere IP pública y abrir un puerto UDP |
| Tailscale | Sí | Gratis hasta 6 usuarios y **solo uso no comercial** |
| Cloudflare, rutas de red privada | La restricción de video no se aplica | Límites del plan gratuito por verificar |
| Cloudflare Tunnel público | No | Solo como complemento para enlaces compartidos de Nextcloud |

El diagnóstico mostró indicios de CGNAT y no hay IPv6. Si se confirma, WireGuard directo queda descartado salvo que el proveedor entregue una IP pública. Se cierra en la Fase 7.

## Aplicación Android

- Kotlin, Jetpack Compose, Material 3, `minSdk 26` (Android 8.0).
- Módulos: `app`, `core-ui`, `core-red`, `core-datos`, `immich`, `nextcloud`, `respaldo`.
- Immich y Nextcloud tienen **cuentas separadas**. La app guarda ambas sesiones; al principio serán dos inicios de sesión.
- Nextcloud: Login Flow v2, que entrega una contraseña de aplicación revocable. La app nunca guarda la contraseña principal.
- Credenciales cifradas con una llave de Android Keystore.
- Cola en Room y ejecución con WorkManager.
- Duplicados: se compara la huella del archivo con el servidor antes de subir.
- La app no borra originales del teléfono.

### Reanudación de subidas

| Servicio | Situación |
|---|---|
| Nextcloud | API oficial por partes de 5 MB a 5 GB. La carpeta temporal caduca tras 24 h sin actividad |
| Immich | La versión 4 anuncia subidas reanudables. Falta comprobar que su API documentada las ofrezca a apps externas |

## Respaldo

Un solo servidor no es un respaldo. El mínimo es:

1. Datos en el servidor.
2. Copia nocturna con Restic en **otro disco físico**.
3. Copia fuera de casa: disco USB rotado o equipo de un familiar, cifrada por Restic.

Cada copia incluye volcado de ambas bases de datos. Restaurar se prueba en una carpeta aparte antes de cargar fotos reales. La clave de Restic debe guardarse fuera del servidor: sin ella no hay recuperación.

FUTO Backups, incluido en Immich 4, pasará a ser de pago en enero de 2027. No se usará.

## Repositorio

- Es público y `main` se publica en nexumid.cl. El trabajo va en la rama `nexumid-cloud-dev`.
- Ya pesa cerca de 2,6 GB, en gran parte por binarios. Los APK de NexumID Cloud irán en GitHub Releases y no como commits.
- La llave de firma será propia, `NEXUMID_CLOUD_KEYSTORE_B64`, sin reutilizar las de otras apps. Sin ella el workflow debe fallar en versiones oficiales, porque una llave temporal rompería las actualizaciones.

## Fuentes

- Immich: https://docs.immich.app/install/requirements, https://immich.app/blog/v4.0.0-release y https://immich.app/blog/v4-migration
- Nextcloud: https://nextcloud.com/changelog y https://docs.nextcloud.com/server/latest/developer_manual/client_apis/WebDAV/chunking.html
- Docker: https://docs.docker.com/engine/install/ubuntu.md
- Cloudflare: https://developers.cloudflare.com/fundamentals/reference/policies-compliances/delivering-videos-with-cloudflare/index.md
- Tailscale: https://tailscale.com/pricing
