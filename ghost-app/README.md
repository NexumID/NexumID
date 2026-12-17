# Nexum Ghost — navegador "dispositivo nuevo"

Cada vez que entras a un sitio distinto, el navegador:
1. Borra cookies, caché, localStorage, IndexedDB, formularios e historial.
2. Elige un teléfono real al azar (Samsung, Xiaomi, Motorola, Pixel) y falsea de forma coherente:
   modelo y versión de Android (client hints), pantalla, densidad, núcleos, RAM, idioma,
   GPU (WebGL), huella de canvas, huella de audio y batería.
3. Quita el encabezado X-Requested-With y bloquea cookies de terceros.

Botón **🎲 Random / 🔒 Fijo**: en Random cada sitio es un dispositivo nuevo; en Fijo se mantiene el dispositivo actual (con sus sesiones) en todos los sitios, incluso al cerrar la app. Un tercer toque pasa a **📱 Normal**: sin disfraz, navegas como tu teléfono real (útil donde no necesitas privacidad). Otro toque vuelve a Random.

Botón **Nuevo**: fuerza otro dispositivo en el sitio actual. Botón **i**: muestra el perfil actual.

## Compilar
- AndroidIDE / Android Studio: abre la carpeta `NexumGhost` y compila `app` (Gradle 8.7, AGP 8.5, compileSdk 34).
- Única dependencia: `androidx.webkit:webkit:1.11.0`.
- Requiere "Android System WebView" actualizado (para inyectar el script antes que el sitio).

## Lo que NO cambia (límites de cualquier navegador WebView)
- **Tu IP**: úsalo con VPN/proxy si quieres que también cambie.
- Huella TLS/HTTP2 y la zona horaria (se deja la real para que coincida con tu IP).
- Web Workers no reciben el parche.
- Sistemas antifraude avanzados pueden notar inconsistencias.
