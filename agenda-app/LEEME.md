# Mi agenda (Android)

Agenda con citas, recordatorios y notas. Los avisos llegan como notificaciones del sistema, aunque el teléfono esté bloqueado o la app cerrada, y se vuelven a programar al reiniciar el teléfono.

- Toda la interfaz está en `app/src/main/assets/index.html` (WebView).
- Los avisos nativos están en `Alarms.kt`, `ReminderReceiver.kt` y `BootReceiver.kt`. La página le pasa la lista de avisos a la app con `Android.setAlarms(json)`.
- Sin librerías externas: compila en AndroidIDE.
- Requiere Android 8.0 o superior. Los datos quedan en el teléfono.

## Compilar
`.github/workflows/agenda-app-apk.yml` compila en cada push que toque `agenda-app/`.
- En cualquier rama: el APK queda como artefacto **MiAgenda** del run.
- En `main`: además se publica en `descargas/MiAgenda.apk`.

Firma con `AGENDA_KEYSTORE_B64` / `AGENDA_KEYSTORE_PASS`, si no con la llave de Códigos.
