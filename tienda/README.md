# Tienda SBC

Datos de la app Tienda SBC. Se administran desde nexumid.cl/tienda-panel/ (o la app Panel Tienda SBC).

- `apps.json`: catálogo de apps (nombre, versión, descripción, icono, enlace al APK en `descargas/`).
- `accesos.json`: solo huellas SHA-256 de los códigos de acceso, su vencimiento y estado. Nunca guardar códigos en texto plano aquí.
- `accesos-privado.json`: códigos y clientes, cifrados (AES-GCM) con la clave del panel.
- `iconos/`: iconos de las apps.

Apps Android: `tienda-app/` (tienda, Kotlin) y `tienda-panel-app/` (panel, WebView). Se compilan solas con GitHub Actions y quedan en `descargas/SBC-Tienda.apk` y `descargas/SBC-Panel.apk`.
