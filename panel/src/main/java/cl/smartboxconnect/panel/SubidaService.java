package cl.smartboxconnect.panel;

import android.app.*;
import android.content.*;
import android.content.pm.ServiceInfo;
import android.os.*;
import cl.smartboxconnect.retro.nucleo.*;
import java.io.File;

/** Sube la cola con la pantalla apagada o el panel cerrado, y muestra el avance en una notificación. */
public final class SubidaService extends Service {
    static final String CANCELAR = "cancelar"; private static final String CANAL = "subidas"; private static final int AVANCE = 1, FINAL = 2;
    static volatile String texto = ""; static volatile boolean activo; static volatile Runnable oyente;
    private volatile boolean sigue, sinTiempo; private Thread hilo; private PowerManager.WakeLock despierto; private NotificationManager avisos; private long ultimo;

    static File carpeta(Context c) { return new File(c.getFilesDir(), "cola"); }
    static void iniciar(Context c) { Intent i = new Intent(c, SubidaService.class); if (Build.VERSION.SDK_INT >= 26) c.startForegroundService(i); else c.startService(i); }
    @Override public IBinder onBind(Intent i) { return null; }
    @Override public void onCreate() { super.onCreate(); avisos = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE); if (Build.VERSION.SDK_INT >= 26) avisos.createNotificationChannel(new NotificationChannel(CANAL, "Subidas", NotificationManager.IMPORTANCE_LOW)); }

    @Override public int onStartCommand(Intent i, int f, int id) {
        if (i != null && CANCELAR.equals(i.getAction())) { sigue = false; if (hilo == null) stopSelf(); else hilo.interrupt(); return START_NOT_STICKY; }
        Notification n = aviso("Preparando subida…", 0, 0, true); if (Build.VERSION.SDK_INT >= 29) startForeground(AVANCE, n, ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC); else startForeground(AVANCE, n);
        if (hilo != null) return START_NOT_STICKY; sigue = true; activo = true;
        despierto = ((PowerManager) getSystemService(Context.POWER_SERVICE)).newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "sbc:subida"); despierto.acquire(6L * 3600000);
        hilo = new Thread(new Runnable() { @Override public void run() { subir(); } }, "subida"); hilo.start(); return START_NOT_STICKY;
    }
    private void subir() {
        String fin; Cola c = new Cola(carpeta(this));
        try {
            SharedPreferences p = getSharedPreferences("panel", MODE_PRIVATE);
            c.procesar(new Publicador(p.getString("repo", ""), p.getString("token", "")), new Cola.Oyente() {
                @Override public void avance(String t, int h, int total, int por) { mostrar((h + 1) + " de " + total + ": " + t + (por > 0 ? "  " + por + "%" : ""), h, total); }
                @Override public boolean sigue() { return sigue; }
                @Override public boolean esperar(int s) { try { Thread.sleep(s * 1000L); } catch (InterruptedException e) { /* cancelado */ } return sigue; }
            });
            fin = c.vacia() ? c.resumen() : sinTiempo ? "Android pausó la subida. Abre el panel y toca Continuar" : "Subida en pausa: faltan " + c.faltan();
        } catch (Exception e) { fin = "Subida en pausa: " + (e instanceof java.net.UnknownHostException ? "sin conexión a internet" : e.getMessage()) + ". Faltan " + c.faltan(); }
        texto = fin; activo = false; if (despierto.isHeld()) despierto.release(); avisos.notify(FINAL, aviso(fin, 0, 0, false)); avisar();
        if (Build.VERSION.SDK_INT >= 24) stopForeground(STOP_FOREGROUND_REMOVE); stopSelf();
    }
    private void mostrar(String t, int h, int total) { texto = t; avisar(); long a = SystemClock.elapsedRealtime(); if (a - ultimo < 1000) return; ultimo = a; avisos.notify(AVANCE, aviso(t, h, total, true)); }
    private static void avisar() { Runnable r = oyente; if (r != null) r.run(); }
    @SuppressWarnings("deprecation") private Notification aviso(String t, int h, int total, boolean fijo) {
        int fl = PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE; Notification.Builder b = Build.VERSION.SDK_INT >= 26 ? new Notification.Builder(this, CANAL) : new Notification.Builder(this);
        b.setSmallIcon(android.R.drawable.stat_sys_upload).setContentTitle("Panel Smart Box Retro").setContentText(t).setStyle(new Notification.BigTextStyle().bigText(t)).setOngoing(fijo).setAutoCancel(!fijo).setContentIntent(PendingIntent.getActivity(this, 0, new Intent(this, PanelActivity.class), fl));
        if (fijo) { b.setProgress(Math.max(1, total), h, total == 0); b.addAction(android.R.drawable.ic_menu_close_clear_cancel, "Pausar", PendingIntent.getService(this, 1, new Intent(this, SubidaService.class).setAction(CANCELAR), fl)); } return b.build();
    }
    /** Android 15 limita estas subidas a 6 horas diarias: se guarda y se retoma después. */
    @Override public void onTimeout(int id, int tipo) { sinTiempo = true; sigue = false; if (hilo != null) hilo.interrupt(); if (Build.VERSION.SDK_INT >= 24) stopForeground(STOP_FOREGROUND_REMOVE); stopSelf(); }
    @Override public void onDestroy() { sigue = false; if (hilo != null) hilo.interrupt(); super.onDestroy(); }
}
