# DJ Chany IPTV (app del cliente, celular + Android TV)

Proyecto **APKTool** decodificado el 16-12-2026 desde `djchany-iptv-1.4.0.apk`
(código fuente original perdido). Se edita y recompila igual que con APKTool.

| | |
|---|---|
| Paquete | `com.djchany.iptv` |
| Versión publicada antes | 1.4.0 (versionCode 6) |
| Llave | `djchany`, SHA-256 `33:47:0C:3F:…:F4:A8` (la misma del Panel) |
| Splash | `res/raw/splash.mp4` (máx. 12 s, «Saltar» a los 1,2 s; se apaga en Ajustes) |
| TV | `LEANBACK_LAUNCHER`, banner, sin pantalla táctil obligatoria |
| Activaciones | `gerardogalazveliz26-cloud/djchany-activaciones` |
| Auto-update | lee `NexumID/main/djchany/updates/djchany-iptv.json` (compara con el versionCode instalado; `enabled: false` apaga el aviso) |

## Qué editar
- Video del splash: reemplaza `res/raw/splash.mp4` (mismo nombre).
- Textos: `res/values/strings.xml`. Pantallas: `res/layout/activity_*.xml`.
- Lógica: `smali*/com/djchany/iptv/` (las clases internas están ofuscadas).
- **Siempre** sube `versionCode` y `versionName` en `apktool.yml`.

## Compilar
Push a `main` → «Compilar DJ Chany IPTV (cliente)» deja el APK sin firma en la rama
`djchany-build`. Se firma (v1 + v2) con la llave de DJ Chany fuera de GitHub y
«Verificar firma DJ Chany» lo valida con apksigner. La llave nunca se sube.
