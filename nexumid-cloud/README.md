# NexumID Cloud · by Smartboxconnect

Nube privada en servidor propio: fotos y videos con Immich, archivos con Nextcloud y aplicación Android `cl.nexumid.cloud`.

**Estado: FASE 3.** Immich 4.0.1 funciona en el servidor, sube fotos y vuelve solo tras reiniciar. Nextcloud 35.0.4 instalado. App Android 0.4.0 firmada, con fotos, archivos y conexión desde cualquier parte. Acceso remoto con Tailscale. Sin respaldo del servidor en otro disco todavía.

| Carpeta | Contenido | Estado |
|---|---|---|
| `scripts/` | `diagnostico.sh`, `instalar-fase2.sh`, `instalar-nextcloud.sh`, `crear-firma.sh` | Los tres primeros ejecutados en el servidor |
| `docs/` | [Fase 1](docs/FASE-1-DIAGNOSTICO.md), [Fase 2](docs/FASE-2-INSTALACION.md), [Fase 3](docs/FASE-3-NEXTCLOUD.md) y [arquitectura](docs/ARQUITECTURA.md) | Arquitectura propuesta |
| `server/` | Docker Compose, `.env.example` | Immich y Nextcloud en uso |
| `android/` | [Aplicación Kotlin](docs/APP-ANDROID.md) | 0.4.0 |

Este repositorio es público y `main` se publica en nexumid.cl. Aquí no se suben contraseñas, llaves de firma, archivos `.env` ni informes del servidor.
