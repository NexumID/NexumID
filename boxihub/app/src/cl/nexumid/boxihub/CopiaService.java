package cl.nexumid.boxihub;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.net.Uri;
import android.os.Build;
import android.os.IBinder;
import android.os.PowerManager;
import java.io.IOException;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/**
 * Copia proyectos de GitHub a Forgejo en segundo plano, de a uno. La descarga la hace el servidor;
 * aquí se pide cada copia y se pregunta cómo va, así un corte de red no la pierde.
 * La clave de GitHub vive solo en memoria: el avance guardado no la incluye.
 */
public class CopiaService extends Service {
    private static final int CURSO = 45, FIN = 46;
    private static final long SIN_CONTACTO = 30 * 60_000L, MAXIMO = 3 * 60 * 60_000L;
    private static JSONObject trabajo;
    private static boolean corriendo;
    private static volatile boolean parar;
    private static String clave = "";

    private PowerManager.WakeLock cpu;
    private Datos datos;
    private Thread hilo;

    /** Última copia, o "null". Si Android cerró BoxiHub a la mitad, lo dice. */
    static synchronized String estado(Context c) {
        if (trabajo == null) try {
            trabajo = new JSONObject(new Datos(c).leer("copias"));
            if (!corriendo && !trabajo.optBoolean("fin")) {
                trabajo.put("fin", true).put("error", "Se cerró BoxiHub a la mitad. Toca «Copiar los que faltan»: lo ya copiado no se repite.");
                dejarPendientes();
            }
        } catch (JSONException e) { trabajo = null; return "null"; }
        return trabajo.toString();
    }

    static synchronized void olvidar(Context c) {
        if (corriendo) return;
        trabajo = null;
        new Datos(c).guardar("copias", "");
    }

    static void detener() { parar = true; }

    /** Recibe [{n,url,kb,p}]. Devuelve un error, o vacío si partió. */
    static synchronized String partir(Context c, String json, String conClave) {
        if (corriendo) return "Ya hay una copia en curso.";
        try {
            JSONArray q = new JSONArray(json), l = new JSONArray();
            java.util.List<JSONObject> o = new java.util.ArrayList<>();
            for (int i = 0; i < q.length(); i++) {
                JSONObject x = q.getJSONObject(i);
                // La clave solo puede viajar hacia un proyecto de GitHub
                if (!x.getString("url").matches("https://github\\.com/[A-Za-z0-9-]+/[A-Za-z0-9._-]+")) return "Uno de los proyectos no es de GitHub.";
                o.add(new JSONObject().put("n", x.getString("n")).put("url", x.getString("url")).put("kb", x.optLong("kb")).put("p", x.optBoolean("p")).put("e", "espera").put("d", ""));
            }
            if (o.isEmpty()) return "Elige al menos uno.";
            // Primero los livianos: quedan a salvo pronto aunque el grande tarde
            java.util.Collections.sort(o, (a, b) -> Long.compare(a.optLong("kb"), b.optLong("kb")));
            for (JSONObject x : o) l.put(x);
            trabajo = new JSONObject().put("l", l).put("fin", false).put("error", "");
            clave = conClave;
            parar = false;
            corriendo = true;
            c.startForegroundService(new Intent(c, CopiaService.class));
            return "";
        } catch (Exception e) {
            corriendo = false;
            trabajo = null;
            return "Android no dejó empezar. Intenta otra vez.";
        }
    }

    @Override
    public int onStartCommand(Intent i, int f, int id) {
        Notification n = aviso("Empezando…", 0, 0);
        if (Build.VERSION.SDK_INT >= 29) startForeground(CURSO, n, 1 /* dataSync */); else startForeground(CURSO, n);
        synchronized (CopiaService.class) { if (!corriendo || trabajo == null) { stopSelf(); return START_NOT_STICKY; } }
        if (hilo != null) return START_NOT_STICKY;
        datos = new Datos(this);
        cpu = ((PowerManager) getSystemService(POWER_SERVICE)).newWakeLock(PowerManager.PARTIAL_WAKE_LOCK, "BoxiHub:copia");
        cpu.acquire(5 * 60 * 60 * 1000L);
        hilo = new Thread(() -> {
            String error = "";
            try { todos(); }
            catch (InterruptedException e) { error = "Android detuvo la espera. Tu servidor puede seguir copiando: revisa la lista en unos minutos."; }
            catch (Throwable e) { error = e.getMessage() == null ? "No se pudo completar." : e.getMessage(); }
            terminar(error);
        }, "copia");
        hilo.start();
        return START_NOT_STICKY;
    }

    private static final class Corta extends Exception { Corta(String t) { super(t); } }

    private void todos() throws Exception {
        JSONArray l;
        synchronized (CopiaService.class) { l = trabajo.getJSONArray("l"); }
        for (int i = 0; i < l.length(); i++) {
            if (parar) throw new Corta("Detuviste la copia. Lo ya copiado queda guardado.");
            JSONObject x = l.getJSONObject(i);
            poner(x, "va", "");
            avisar(aviso(x.getString("n") + " (" + (i + 1) + " de " + l.length() + ")", i, l.length()));
            try { poner(x, copiar(x, i), ""); }
            catch (Corta | InterruptedException e) { throw e; }
            catch (Exception e) { poner(x, "mal", e.getMessage() == null ? "No se pudo copiar" : e.getMessage()); }
        }
    }

    private String base() { return datos.leer("url") + "/api/v1/repos/"; }
    private String sesion() { return "token " + datos.secreto(Datos.NUBE); }

    /** Pide la copia. Devuelve "ok" o "ya". */
    private String copiar(JSONObject x, int turno) throws Exception {
        String url = x.getString("url"), n = x.getString("n");
        JSONObject q = new JSONObject().put("clone_addr", url).put("repo_name", n).put("repo_owner", datos.leer("usuario")).put("service", "git")
            .put("mirror", true).put("mirror_interval", "24h0m0s").put("private", true);
        // Los públicos van sin clave: así se siguen actualizando aunque la clave venza
        if (x.optBoolean("p")) {
            if (clave.isEmpty()) throw new Exception("Es privado: falta la clave de GitHub");
            q.put("auth_username", url.split("/")[3]).put("auth_password", clave);
        }
        // En las pruebas la primera espera es mínima, para recorrer siempre el camino de una conexión cortada
        boolean prueba = (getApplicationInfo().flags & ApplicationInfo.FLAG_DEBUGGABLE) != 0;
        long limite = System.currentTimeMillis() + SIN_CONTACTO;
        for (int intento = 0; ; intento++) {
            try {
                Red.Respuesta r = Red.pedir("POST", base() + "migrate", sesion(), q.toString(), prueba && turno == 0 && intento == 0 ? 150 : 60000);
                if (r.estado == 201) return "ok";
                if (r.estado == 401) throw new Corta("Tu sesión con el servidor venció. Entra de nuevo y repite.");
                if (r.estado == 409) return intento > 0 ? esperar(n, true) ? "ok" : fallo() : esperar(n, true) ? "ya" : fallo();
                throw new Exception(motivo(r));
            } catch (IOException e) {
                // Una copia grande tarda más que la espera: el servidor sigue solo y aquí se le pregunta
                if (esperar(n, false)) return "ok";
                if (System.currentTimeMillis() > limite || intento > 4) throw new Exception("No llego a tu nube. Enciende Tailscale y repite");
            }
        }
    }

    private static String fallo() throws Exception { throw new Exception("Tu servidor no pudo copiarlo. Revisa el espacio y la clave"); }

    private static String motivo(Red.Respuesta r) {
        String m = "";
        try { m = new JSONObject(r.texto()).optString("message"); } catch (JSONException e) { }
        String b = m.toLowerCase(java.util.Locale.ROOT);
        if (b.contains("auth") || b.contains("could not read username") || b.contains("403")) return "GitHub no aceptó la clave para este proyecto";
        return m.isEmpty() ? "Tu servidor respondió con error " + r.estado : m.length() > 140 ? m.substring(0, 140) : m;
    }

    /** true = copia completa. false = el proyecto no existe en el servidor (nunca partió). */
    private boolean esperar(String n, boolean existia) throws Exception {
        long fin = System.currentTimeMillis() + MAXIMO, contacto = System.currentTimeMillis();
        String u = base() + Uri.encode(datos.leer("usuario")) + "/" + Uri.encode(n);
        boolean visto = existia;
        while (System.currentTimeMillis() < fin) {
            try {
                Red.Respuesta r = Red.pedir("GET", u, sesion(), null, 15000);
                contacto = System.currentTimeMillis();
                if (r.estado == 401) throw new Corta("Tu sesión con el servidor venció. Entra de nuevo y repite.");
                // Si falla, el servidor borra el proyecto a medio copiar
                if (r.estado == 404) { if (visto) fallo(); return false; }
                if (r.estado == 200) {
                    JSONObject j = new JSONObject(r.texto());
                    if (!j.optBoolean("mirror") && !j.optBoolean("empty")) throw new Exception("Ya tienes una app con ese nombre en tu servidor");
                    if (!j.optBoolean("empty")) return true;
                    visto = true;
                }
            } catch (IOException e) {
                if (System.currentTimeMillis() - contacto > SIN_CONTACTO) throw new Exception("Perdí el contacto con tu nube. Puede seguir copiando: revisa más tarde");
            }
            if (parar) throw new Corta("Dejé de esperar. Tu servidor termina solo el que estaba en curso.");
            Thread.sleep(4000);
        }
        throw new Exception("Está tardando demasiado. Tu servidor puede seguir copiando: revisa más tarde");
    }

    private void poner(JSONObject x, String e, String d) throws JSONException {
        synchronized (CopiaService.class) { x.put("e", e).put("d", d); }
        mostrar();
    }

    private void mostrar() {
        String s;
        synchronized (CopiaService.class) { s = trabajo.toString(); }
        datos.guardar("copias", s);
        Principal p = CajaService.pantalla;
        if (p != null) p.js("window._copia&&_copia(" + s + ")");
    }

    /** Lo que no alcanzó a terminar queda listo para retomarse. */
    private static void dejarPendientes() throws JSONException {
        JSONArray l = trabajo.getJSONArray("l");
        for (int i = 0; i < l.length(); i++) if (l.getJSONObject(i).optString("e").equals("va")) l.getJSONObject(i).put("e", "espera");
    }

    private void terminar(String error) {
        int ok = 0, mal = 0, total;
        synchronized (CopiaService.class) {
            JSONArray l = trabajo.optJSONArray("l");
            total = l.length();
            try { dejarPendientes(); trabajo.put("fin", true).put("error", error); } catch (JSONException e) { }
            for (int i = 0; i < total; i++) { String e = l.optJSONObject(i).optString("e"); if (e.equals("ok") || e.equals("ya")) ok++; else mal++; }
            clave = "";
            corriendo = false;
        }
        mostrar();
        soltar();
        stopForeground(STOP_FOREGROUND_REMOVE);
        String t = !error.isEmpty() ? error : mal == 0 ? ok == 1 ? "1 proyecto a salvo en tu servidor" : ok + " proyectos a salvo en tu servidor" : "Copié " + ok + " de " + total + ". Toca para ver qué pasó";
        ((NotificationManager) getSystemService(NOTIFICATION_SERVICE)).notify(FIN, base("copias-listas").setContentTitle(mal == 0 ? "Respaldo listo" : "Respaldo sin terminar")
            .setContentText(t).setStyle(new Notification.BigTextStyle().bigText(t)).setAutoCancel(true).build());
        stopSelf();
    }

    private void avisar(Notification n) { ((NotificationManager) getSystemService(NOTIFICATION_SERVICE)).notify(CURSO, n); }
    private Notification aviso(String t, int va, int total) {
        Notification.Builder b = base("copias").setContentTitle("Copiando a tu servidor").setContentText(t).setProgress(total, va, va == 0).setOngoing(true).setOnlyAlertOnce(true);
        if (Build.VERSION.SDK_INT >= 31) b.setForegroundServiceBehavior(Notification.FOREGROUND_SERVICE_IMMEDIATE);
        return b.build();
    }
    private Notification.Builder base(String canal) {
        NotificationManager nm = (NotificationManager) getSystemService(NOTIFICATION_SERVICE);
        nm.createNotificationChannel(new NotificationChannel("copias", "Avance de los respaldos", NotificationManager.IMPORTANCE_LOW));
        nm.createNotificationChannel(new NotificationChannel("copias-listas", "Respaldos listos", NotificationManager.IMPORTANCE_DEFAULT));
        Intent i = new Intent(this, Principal.class).putExtra("ir", "respaldos").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        return new Notification.Builder(this, canal).setSmallIcon(R.drawable.ic_mono)
            .setContentIntent(PendingIntent.getActivity(this, 45, i, PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE));
    }

    private void soltar() { if (cpu != null && cpu.isHeld()) cpu.release(); }

    /** Android 15 limita a 6 horas diarias este tipo de trabajo: hay que cerrar en segundos. */
    @Override public void onTimeout(int id, int tipo) { if (hilo != null) hilo.interrupt(); stopForeground(STOP_FOREGROUND_REMOVE); stopSelf(); }

    @Override public void onDestroy() { soltar(); super.onDestroy(); }
    @Override public IBinder onBind(Intent i) { return null; }
}
