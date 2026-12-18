package cl.nexumid.tiendapanel;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.net.wifi.WifiManager;
import android.os.Build;
import android.os.IBinder;
import android.os.PowerManager;

/**
 * Mantiene vivo el panel mientras sube un APK: la subida la hace la página web del
 * WebView, y este servicio en primer plano evita que Android pause o cierre la app
 * cuando cambias de app o apagas la pantalla. Muestra el avance en una notificación.
 */
public class SubidaService extends Service {
    static final String CANAL = "subidas";
    static final int ID_CURSO = 41, ID_FIN = 42;
    static final String ACCION = "accion", TEXTO = "texto";
    static final long MAX_MS = 3 * 60 * 60 * 1000L; // tope de seguridad: 3 horas

    PowerManager.WakeLock cpu;
    WifiManager.WifiLock wifi;
    String titulo = "Subiendo a la tienda";
    int ultimo = -1;
    boolean activo;
    static SubidaService yo;
    // Por si la subida termina antes de que el servicio alcance a arrancar
    static boolean pedido, finPendiente, finOk;
    static String finTexto;

    @Override
    public void onCreate() {
        super.onCreate();
        yo = this;
    }

    static void inicio(Context c, String texto) {
        pedido = true; finPendiente = false;
        Intent i = new Intent(c, SubidaService.class).putExtra(ACCION, "inicio").putExtra(TEXTO, texto);
        if (Build.VERSION.SDK_INT >= 26) c.startForegroundService(i); else c.startService(i);
    }

    // Se llaman en el hilo principal; hablan con el servicio ya iniciado
    static void progreso(int p) {
        if (yo != null && yo.activo) yo.actualizar(p);
    }

    static void fin(Context c, boolean ok, String texto) {
        if (yo != null && yo.activo) yo.terminar(ok, texto);
        else if (pedido) { finPendiente = true; finOk = ok; finTexto = texto; }
    }

    @Override
    public int onStartCommand(Intent i, int flags, int startId) {
        String a = i == null ? null : i.getStringExtra(ACCION);
        if ("inicio".equals(a)) {
            String t = i.getStringExtra(TEXTO);
            if (t != null && t.length() > 0) titulo = t;
            ultimo = -1;
            enPrimerPlano(aviso(0, true));
            sujetar();
            activo = true;
            if (finPendiente) { finPendiente = false; terminar(finOk, finTexto); }
        } else {
            // Reinicio del sistema sin datos: no hay subida que continuar
            enPrimerPlano(aviso(0, true));
            stopSelf();
        }
        return START_NOT_STICKY;
    }

    void sujetar() {
        try {
            if (cpu == null) {
                PowerManager pm = (PowerManager) getSystemService(POWER_SERVICE);
                cpu = pm.newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "NexumID:subida");
                cpu.setReferenceCounted(false);
            }
            cpu.acquire(MAX_MS);
        } catch (Exception e) { }
        try {
            if (wifi == null) {
                WifiManager wm = (WifiManager) getApplicationContext().getSystemService(WIFI_SERVICE);
                if (wm != null) {
                    wifi = wm.createWifiLock(WifiManager.WIFI_MODE_FULL_HIGH_PERF, "NexumID:subida");
                    wifi.setReferenceCounted(false);
                }
            }
            if (wifi != null) wifi.acquire();
        } catch (Exception e) { }
    }

    void actualizar(int p) {
        p = Math.max(0, Math.min(100, p));
        if (p == ultimo) return;
        ultimo = p;
        NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
        if (nm != null) nm.notify(ID_CURSO, aviso(p, false));
    }

    void soltar() {
        try { if (cpu != null && cpu.isHeld()) cpu.release(); } catch (Exception e) { }
        try { if (wifi != null && wifi.isHeld()) wifi.release(); } catch (Exception e) { }
    }

    void terminar(boolean ok, String t) {
        activo = false; pedido = false;
        soltar();
        if (Build.VERSION.SDK_INT >= 24) stopForeground(STOP_FOREGROUND_REMOVE); else stopForeground(true);
        NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
        if (nm != null) {
            Notification.Builder b = base()
                .setContentTitle(ok ? "Listo ✓" : "No se pudo completar")
                .setContentText(t == null || t.length() == 0 ? titulo : t)
                .setAutoCancel(true)
                .setOngoing(false);
            nm.notify(ID_FIN, b.build());
        }
        stopSelf();
    }

    void enPrimerPlano(Notification n) {
        if (Build.VERSION.SDK_INT >= 29) startForeground(ID_CURSO, n, 1 /* FOREGROUND_SERVICE_TYPE_DATA_SYNC */);
        else startForeground(ID_CURSO, n);
    }

    Notification aviso(int p, boolean indeterminado) {
        return base()
            .setContentTitle(titulo)
            .setContentText(indeterminado ? "Sigue subiendo aunque salgas de la app" : p + "% · sigue aunque salgas de la app")
            .setProgress(100, p, indeterminado)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .build();
    }

    @SuppressWarnings("deprecation")
    Notification.Builder base() {
        NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
        Notification.Builder b;
        if (Build.VERSION.SDK_INT >= 26) {
            if (nm != null && nm.getNotificationChannel(CANAL) == null) {
                NotificationChannel ch = new NotificationChannel(CANAL, "Subidas a la tienda", NotificationManager.IMPORTANCE_LOW);
                ch.setDescription("Avance de los APK que subes desde el panel");
                nm.createNotificationChannel(ch);
            }
            b = new Notification.Builder(this, CANAL);
        } else {
            b = new Notification.Builder(this);
        }
        Intent abrir = new Intent(this, MainActivity.class)
            .setAction(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER)
            .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
        int fl = PendingIntent.FLAG_UPDATE_CURRENT | (Build.VERSION.SDK_INT >= 23 ? PendingIntent.FLAG_IMMUTABLE : 0);
        return b.setSmallIcon(android.R.drawable.stat_sys_upload)
            .setContentIntent(PendingIntent.getActivity(this, 0, abrir, fl));
    }

    // Android 15: límite de tiempo de dataSync (sin @Override para compilar con SDK más viejos)
    public void onTimeout(int startId) {
        terminar(false, "Se acabó el tiempo permitido por Android");
    }

    public void onTimeout(int startId, int tipo) {
        terminar(false, "Se acabó el tiempo permitido por Android");
    }

    @Override
    public void onDestroy() {
        activo = false;
        soltar();
        if (yo == this) yo = null;
        super.onDestroy();
    }

    @Override
    public IBinder onBind(Intent i) { return null; }
}
