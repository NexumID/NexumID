# BoxiHub · by Smartboxconnect

App maestra del negocio, GitHub propio (Forgejo) y cerebro de Boxi.

| Carpeta | Qué es |
|---|---|
| `app/` | App Android `cl.nexumid.boxihub`: Java + WebView, sin Gradle |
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

Este repositorio es público: aquí no van contraseñas, llaves de firma ni archivos `.env`.
La app se firma con la misma llave de los paneles; `main` y las apps de los clientes no se tocan.
