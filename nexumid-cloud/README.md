# NexumID Cloud · by Smartboxconnect

Nube privada en servidor propio: fotos y videos con Immich, archivos con Nextcloud y aplicación Android `cl.nexumid.cloud`.

**Estado: FASE 3.** Immich 4.0.1 funciona en el servidor, sube fotos y vuelve solo tras reiniciar. Instalador de Nextcloud listo, pendiente de ejecutar. App Android 0.2.0 de pruebas; la 0.1.0 ya se conectó al servidor real desde un teléfono. Sin respaldo del servidor ni acceso remoto todavía.

| Carpeta | Contenido | Estado |
|---|---|---|
| `scripts/` | `diagnostico.sh`, `instalar-fase2.sh`, `instalar-nextcloud.sh` | Los dos primeros ejecutados; el tercero probado solo con simulación |
| `docs/` | [Fase 1](docs/FASE-1-DIAGNOSTICO.md), [Fase 2](docs/FASE-2-INSTALACION.md), [Fase 3](docs/FASE-3-NEXTCLOUD.md) y [arquitectura](docs/ARQUITECTURA.md) | Arquitectura propuesta |
| `server/` | Docker Compose, `.env.example` | Immich en uso; Nextcloud listo para instalar |
| `android/` | [Aplicación Kotlin](docs/APP-ANDROID.md) | 0.2.0 de pruebas |

Este repositorio es público y `main` se publica en nexumid.cl. Aquí no se suben contraseñas, llaves de firma, archivos `.env` ni informes del servidor.
