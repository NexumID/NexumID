package cl.nexumid.boxihub;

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
import java.io.IOException;
import java.net.ConnectException;
import java.net.InetSocketAddress;
import java.net.Socket;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/**
 * Prepara una TV Box en segundo plano: sigue aunque cambies de app, apagues la pantalla o cierres BoxiHub.
 * El avance queda guardado; la pantalla solo lo muestra.
 */
public class CajaService extends Service {
    private static final int CURSO = 43, FIN = 44;
    private static JSONObject trabajo;
    private static boolean corriendo;
    static volatile Principal pantalla;

    private PowerManager.WakeLock cpu;
    private WifiManager.WifiLock wifi;
    private Datos datos;

    /** Último trabajo, o "null". Si Android cerró BoxiHub a la mitad, lo dice. */
    static synchronized String estado(Context c) {
        if (trabajo == null) try {
            trabajo = new JSONObject(new Datos(c).leer("caja"));
            if (!corriendo && (!trabajo.optBoolean("fin") || trabajo.optBoolean("cierra"))) {
                if (!trabajo.optBoolean("fin")) trabajo.put("error", "Se cerró BoxiHub a la mitad. Puedes repetir: no se pierde nada.");
                else trabajo.put("adb", "duda");
                trabajo.put("fin", true).put("cierra", false);
            }
        } catch (JSONException e) { return "null"; }
        return trabajo.toString();
    }

    static synchronized void olvidar(Context c) {
        if (corriendo) return;
        trabajo = null;
        new Datos(c).guardar("caja", "");
    }

    /** Devuelve un error, o vacío si partió. "pedido" nulo = cerrar ADB de la caja recién preparada. */
    static synchronized String partir(Context c, String ip, String modelo, String pedido) {
        if (corriendo) return "Ya hay una caja preparándose.";
        try {
            if (pedido != null) trabajo = new JSONObject().put("ip", ip).put("m", modelo).put("p", new JSONArray()).put("fin", false).put("error", "");
            else if (trabajo == null) return "No hay una caja que cerrar.";
            else trabajo.put("cierra", true);
            corriendo = true;
            c.startForegroundService(new Intent(c, CajaService.class).putExtra("pedido", pedido));
            return "";
        } catch (Exception e) {
            corriendo = false;
            trabajo = null;
            return "Android no dejó empezar. Intenta otra vez.";
        }
    }

    @Override
    public int onStartCommand(Intent i, int f, int id) {
        primerPlano(aviso("Empezando…"));
        String pedido = i == null ? null : i.getStringExtra("pedido");
        String ip;
        synchronized (CajaService.class) {
            if (!corriendo || trabajo == null) { stopSelf(); return START_NOT_STICKY; }
            ip = trabajo.optString("ip");
        }
        datos = new Datos(this);
        sujetar();
        new Thread(() -> {
            String error = "";
            try { if (pedido == null) cerrar(ip); else preparar(ip, new JSONObject(pedido)); }
            catch (IOException e) { error = Cajas.falla(e); }
            catch (Throwable e) { error = e.getMessage() == null ? "No se pudo completar." : e.getMessage(); }
            terminar(error, pedido == null);
        }, "caja").start();
        return START_NOT_STICKY;
    }

    private Cajas cajas() {
        return new Cajas(this, datos, () -> {
            avisar(aviso("Mira la tele y acepta el aviso con el control"));
            Principal p = pantalla;
            if (p != null) p.js("_permiso()");
        });
    }

    private void preparar(String ip, JSONObject d) throws Exception {
        Preparador.Pedido p = new Preparador.Pedido();
        JSONArray l = d.getJSONArray("borrar");
        for (int i = 0; i < l.length(); i++) p.borrar.add(l.getString(i));
        p.extras.addAll(Preparador.comandos(d.getString("extras")));
        p.permisos = d.getBoolean("permisos");
        Cajas c = cajas();
        // Se bajan antes de tocar la caja: sin internet no queda nada a medias
        paso("bajar", "Bajando lo último de tu tienda", "va", "");
        java.util.Set<String> usados = new java.util.HashSet<>(java.util.Arrays.asList(Preparador.LAUNCHER, Preparador.TIENDA));
        JSONArray m = d.optJSONArray("instalar");
        for (int i = 0; m != null && i < m.length(); i++) {
            JSONObject o = c.app(m.getString(i));
            if (o != null && usados.add(m.getString(i))) p.apps.add(new Preparador.App(m.getString(i), o.optString("nombre"), o.optLong("versionCode")));
        }
        c.limpiar(usados);
        p.bajador = c::bajar;
        try {
            p.launcher = c.bajar(Preparador.LAUNCHER, null);
            p.tienda = c.bajar(Preparador.TIENDA, null);
        } catch (Exception e) { throw new Exception("Launcher y tienda: " + e.getMessage() + ". No se tocó la caja."); }
        paso("bajar", "Últimas versiones listas", "ok", "");
        try (Adb a = c.conectar(ip)) {
            Preparador.preparar(a, p, this::paso);
            // Android guarda en el disco qué apps se quitaron recién unos 10 segundos después:
            // reiniciar antes, o de golpe, las trae de vuelta
            paso("reinicio", "Guardando los cambios", "va", "");
            a.shell("sleep 13; sync");
            paso("reinicio", "Reiniciando la caja", "va", "");
            a.espera(50000);
            try { a.shell("svc power reboot; sleep 30; reboot"); } catch (IOException e) { }
        }
        revisar(c, ip);
    }

    /** Espera que la caja vuelva y confirma que los cambios quedaron. */
    private void revisar(Cajas c, String ip) throws Exception {
        long fin = System.currentTimeMillis() + 150000;
        Thread.sleep(15000);
        while (System.currentTimeMillis() < fin) {
            try (Adb a = Adb.abrir(ip, 5555, c.llave(), 2000, null)) {
                if (a.shell("getprop sys.boot_completed").trim().equals("1")) {
                    Thread.sleep(4000);
                    String mal = Preparador.revisar(a);
                    paso("reinicio", mal == null ? "Reiniciada y revisada" : "Reiniciada, pero no quedó: " + mal, mal == null ? "ok" : "aviso", mal == null ? "" : "Cámbialo en los ajustes de la caja");
                    return;
                }
            } catch (Adb.SinPermiso e) { break; }
            catch (IOException e) { }
            Thread.sleep(3000);
        }
        paso("reinicio", "Reiniciada, sin poder revisarla", "aviso", "La caja no volvió a abrir su conexión. Mírala en la tele.");
    }

    private void cerrar(String ip) throws Exception {
        avisar(aviso("Cerrando ADB y revisando"));
        try (Adb a = cajas().conectar(ip)) { Preparador.cerrarAdb(a); }
        Thread.sleep(25000);
        int cerrado = 0;
        String r = "duda";
        // Al encender rechaza un rato aunque después abra: tiene que rechazar 40 segundos seguidos
        for (int i = 0; i < 40 && cerrado < 8; i++) {
            try (Socket s = new Socket()) { s.connect(new InetSocketAddress(ip, 5555), 3000); r = "abierto"; break; }
            catch (ConnectException e) { cerrado = String.valueOf(e.getMessage()).contains("ECONNREFUSED") ? cerrado + 1 : 0; }
            catch (IOException e) { cerrado = 0; }
            Thread.sleep(5000);
        }
        synchronized (CajaService.class) { trabajo.put("adb", cerrado >= 8 ? "cerrado" : r); }
    }

    private void paso(String k, String t, String e, String d) {
        synchronized (CajaService.class) {
            try {
                JSONArray l = trabajo.getJSONArray("p");
                JSONObject x = new JSONObject().put("k", k).put("t", t).put("e", e).put("d", d);
                int i = 0;
                while (i < l.length() && !k.equals(l.getJSONObject(i).getString("k"))) i++;
                l.put(i, x);
            } catch (JSONException x) { }
        }
        mostrar(!d.endsWith(" %"));
        avisar(aviso(d.isEmpty() || !"va".equals(e) ? t : t + ", " + d));
    }

    private void mostrar(boolean guardar) {
        String s;
        synchronized (CajaService.class) { s = trabajo.toString(); }
        if (guardar) datos.guardar("caja", s);
        Principal p = pantalla;
        if (p != null) p.js("_prep(" + s + ")");
    }

    private void terminar(String error, boolean cierre) {
        String titulo, texto, modelo;
        synchronized (CajaService.class) {
            boolean detalles = false;
            JSONArray l = trabajo.optJSONArray("p");
            for (int i = 0; l != null && i < l.length(); i++) detalles |= l.optJSONObject(i).optString("e").matches("mal|aviso");
            modelo = trabajo.optString("m") + ", " + trabajo.optString("ip");
            String adb = trabajo.optString("adb");
            try { trabajo.put("fin", true).put("cierra", false).put(cierre ? "aviso" : "error", error); } catch (JSONException e) { }
            titulo = !error.isEmpty() ? cierre ? "No se pudo cerrar ADB" : "La caja no terminó"
                : cierre ? adb.equals("cerrado") ? "ADB cerrado" : "Revisa ADB en la caja" : detalles ? "Caja lista, con detalles" : "Caja lista";
            texto = error.isEmpty() ? modelo : error;
            corriendo = false;
        }
        mostrar(true);
        soltar();
        stopForeground(STOP_FOREGROUND_REMOVE);
        avisar(FIN, base("cajas-listas").setContentTitle(titulo).setContentText(texto).setStyle(new Notification.BigTextStyle().bigText(texto)).setAutoCancel(true).build());
        stopSelf();
    }

    private void primerPlano(Notification n) {
        if (Build.VERSION.SDK_INT >= 29) startForeground(CURSO, n, 1 /* dataSync */); else startForeground(CURSO, n);
    }
    private void avisar(Notification n) { avisar(CURSO, n); }
    private void avisar(int id, Notification n) { ((NotificationManager) getSystemService(NOTIFICATION_SERVICE)).notify(id, n); }
    private Notification aviso(String t) {
        Notification.Builder b = base("cajas").setContentTitle("Preparando una caja").setContentText(t).setProgress(0, 0, true).setOngoing(true).setOnlyAlertOnce(true);
        // Android 12 en adelante la mostraría recién a los 10 segundos
        if (Build.VERSION.SDK_INT >= 31) b.setForegroundServiceBehavior(Notification.FOREGROUND_SERVICE_IMMEDIATE);
        return b.build();
    }
    private Notification.Builder base(String canal) {
        NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
        nm.createNotificationChannel(new NotificationChannel("cajas", "Avance de las cajas", NotificationManager.IMPORTANCE_LOW));
        nm.createNotificationChannel(new NotificationChannel("cajas-listas", "Cajas listas", NotificationManager.IMPORTANCE_DEFAULT));
        Intent i = new Intent(this, Principal.class).putExtra("ir", "preparar").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        return new Notification.Builder(this, canal).setSmallIcon(R.drawable.ic_mono)
            .setContentIntent(PendingIntent.getActivity(this, 43, i, PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE));
    }

    /** Sin esto, con la pantalla apagada el teléfono puede dormir el procesador o el Wi-Fi. */
    private void sujetar() {
        cpu = ((PowerManager) getSystemService(POWER_SERVICE)).newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "BoxiHub:caja");
        cpu.acquire(2 * 60 * 60 * 1000L);
        try {
            wifi = ((WifiManager) getApplicationContext().getSystemService(WIFI_SERVICE)).createWifiLock(WifiManager.WIFI_MODE_FULL_HIGH_PERF, "BoxiHub:caja");
            wifi.acquire();
        } catch (RuntimeException e) { }
    }
    private void soltar() {
        if (cpu != null && cpu.isHeld()) cpu.release();
        if (wifi != null && wifi.isHeld()) wifi.release();
    }

    @Override public void onDestroy() { soltar(); super.onDestroy(); }
    @Override public IBinder onBind(Intent i) { return null; }
}
