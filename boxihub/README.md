# BoxiHub · by Smartboxconnect

App maestra del negocio, GitHub propio (Forgejo) y cerebro de Boxi.

| Carpeta | Qué es |
|---|---|
| `app/` | App Android `cl.nexumid.boxihub`: Java + WebView, sin Gradle |
| `puente/` | Conexión desde cualquier parte: Tailscale (tsnet) dentro de la app |
| `servidor/` | Instalador de Forgejo y del cerebro para el servidor "nube" |
| `notebook/` | Instalador de Ollama para el notebook con Windows |
| `pruebas/` | Prueba completa en un Android emulado |

Servidor, por SSH:

```bash
cd ~ && git clone --depth 1 --filter=blob:none --sparse --branch boxihub https://github.com/NexumID/nexumid boxihub-instalador
cd boxihub-instalador && git sparse-checkout set boxihub && sudo bash boxihub/servidor/instalar.sh
```

Notebook, en PowerShell como administrador:

```powershell
irm https://raw.githubusercontent.com/NexumID/nexumid/boxihub/boxihub/notebook/instalar-cerebro.ps1 | iex
```

**Conexión desde cualquier parte** (`Conexion.java`, `puente/`): si está activada y no encuentra Forgejo directo, `Red.java` manda las peticiones a un proxy local con clave
que las lleva por Tailscale hasta el servidor. No usa la VPN de Android, se apaga sola a los 90 segundos sin uso y nunca lleva tráfico de internet. Forgejo, Fotos y Archivos se ven dentro de la app (`NubeWeb.java`) por ese mismo camino.
`pruebas/red.sh` arma una red privada con Headscale para probarlo de verdad.

**Respaldos** (`CopiaService.java`): copia proyectos de GitHub a Forgejo en segundo plano, de a uno y del más liviano al más pesado. La descarga la hace el servidor. Los públicos van
sin clave; los privados usan la guardada en Ajustes, y Forgejo la conserva para la copia diaria: si vence, hay que volver a copiarlos.

**Preparar equipo** (`Adb.java`, `Preparador.java`, y `CajaService.java`, que lo hace en segundo plano): busca TV Box con ADB por red (puerto 5555) y, desde el celular, instala el
launcher y la tienda publicados, borra las apps elegidas, instala las que marques de la tienda (`Bajada.java`), desactiva el inicio original, deja la hora de Santiago y español de Chile,
corre los comandos extra, reinicia y revisa. Al final permite cerrar ADB, y también volver al inicio original. Android 7 en adelante. `pruebas/preparar.py` lo hace de verdad en un emulador.

Este repositorio es público: aquí no van contraseñas, llaves de firma ni archivos `.env`.
La app se firma con la misma llave de los paneles; `main` y las apps de los clientes no se tocan.
