package cl.smartboxconnect.boxi.red;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.net.ConnectivityManager;
import android.net.LinkProperties;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.RouteInfo;
import android.os.Build;
import android.util.Log;
import cl.nexumid.puente.puente.Puente;
import cl.nexumid.puente.puente.Telefono;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.InetSocketAddress;
import java.net.InterfaceAddress;
import java.net.NetworkInterface;
import java.net.Proxy;
import java.net.URL;
import java.util.Collections;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/**
 * Conexión desde cualquier parte. En casa Boxi habla directo con el servidor; fuera, pasa por
 * la red privada integrada (Tailscale dentro de la app), que solo se enciende cuando hace falta.
 */
public final class Conexion {
    /** Corte de red con una explicación para la persona. */
    public static final class SinRed extends IOException { SinRed(String t) { super(t); } }

    private static final String CLAVES = "red_";

    private final Context c;
    private final Datos datos;
    private final ConnectivityManager cm;
    private final Object candado = new Object(), sondeo = new Object();
    private volatile boolean activada, visible, cargado;
    private volatile String fase = "APAGADA", pagina = "", error = "", interfaz = "", puerta = "";
    private volatile long ultimoUso;
    private boolean vigia, otra, olvidar;
    /** Camino elegido para un equipo: true = directo. Vale un rato y mientras no cambie la red. */
    private Boolean directo;
    private String equipo = "";
    private long hasta;
    private int cambio;

    public Conexion(Context x) {
        c = x.getApplicationContext();
        datos = new Datos(c);
        cm = (ConnectivityManager) c.getSystemService(Context.CONNECTIVITY_SERVICE);
        activada = "1".equals(datos.leer("red"));
        cm.registerDefaultNetworkCallback(new ConnectivityManager.NetworkCallback() {
            private Network red;
            @Override public void onLinkPropertiesChanged(Network n, LinkProperties p) {
                boolean nueva = !n.equals(red);
                red = n;
                String g = "";
                for (RouteInfo r : p.getRoutes()) if (r.isDefaultRoute() && r.getGateway() != null && !r.getGateway().isAnyLocalAddress()) { g = r.getGateway().getHostAddress(); break; }
                interfaz = p.getInterfaceName() == null ? "" : p.getInterfaceName();
                puerta = g;
                if (cargado) new Thread(() -> Puente.cambioRed(interfaz, puerta), "red-cambio").start();
                if (nueva) otraRed();
            }
            @Override public void onLost(Network n) { red = null; otraRed(); }
        });
    }

    private void otraRed() { synchronized (candado) { directo = null; cambio++; } }

    public void enPantalla(boolean si) { visible = si; ultimoUso = System.currentTimeMillis(); }
    public boolean activada() { return activada; }
    String clave() { return Puente.clave(); }

    /** APAGADA, INICIANDO, AUTORIZAR, LISTA o ERROR. */
    public String fase() { return fase; }
    /** Página de Tailscale para autorizar este teléfono, o vacío. */
    public String pagina() { return pagina; }

    public void activar() {
        datos.guardar("red", "1");
        synchronized (candado) { activada = true; olvidar = false; directo = null; cambio++; otra = vigia; }
        fase = "INICIANDO"; pagina = error = "";
        encender();
    }

    public void desactivar(boolean olvida) {
        datos.guardar("red", "");
        synchronized (candado) { activada = false; olvidar = olvida; directo = null; cambio++; otra = false; if (vigia || !olvida) return; vigia = true; }
        new Thread(this::cerrar, "red-olvidar").start();
    }

    /**
     * Por dónde ir a esa dirección: null es directo. Solo se usa la red privada para el servidor
     * de casa, nunca para internet.
     */
    Proxy camino(String url) throws IOException {
        URL u = new URL(url);
        String h = u.getHost();
        if (!activada || !"http".equals(u.getProtocol()) || !Datos.privada(h) || h.startsWith("127.")) return null;
        if (conviene(u)) return null;
        esperar();
        ultimoUso = System.currentTimeMillis();
        return new Proxy(Proxy.Type.HTTP, new InetSocketAddress("127.0.0.1", (int) Puente.puerto()));
    }

    /** Con Wi-Fi, cable u otra VPN se prueba primero el camino directo; con datos móviles no. */
    private boolean conviene(URL u) {
        synchronized (sondeo) {
            int antes;
            synchronized (candado) {
                if (directo != null && equipo.equals(u.getHost()) && System.currentTimeMillis() < hasta) return directo;
                antes = cambio;
            }
            NetworkCapabilities n = cm.getNetworkCapabilities(cm.getActiveNetwork());
            boolean r = false;
            if (n != null && (n.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) || n.hasTransport(NetworkCapabilities.TRANSPORT_ETHERNET) || n.hasTransport(NetworkCapabilities.TRANSPORT_VPN))) {
                r = esBoxi("http://" + u.getHost() + ":" + u.getPort());
            }
            synchronized (candado) {
                if (antes == cambio) { directo = r; equipo = u.getHost(); hasta = System.currentTimeMillis() + (r ? 60_000 : 300_000); }
            }
            return r;
        }
    }

    /** Otra red puede tener un equipo con la misma IP: se confirma que sea el cerebro, sin mandar la clave. */
    private static boolean esBoxi(String base) {
        HttpURLConnection h = null;
        try {
            h = (HttpURLConnection) new URL(base + "/salud").openConnection(Proxy.NO_PROXY);
            h.setConnectTimeout(1500);
            h.setReadTimeout(3000);
            h.setInstanceFollowRedirects(false);
            if (h.getResponseCode() != 200) return false;
            byte[] b = new byte[64];
            try (InputStream i = h.getInputStream()) { int n = i.read(b); return n > 0 && new String(b, 0, n, "UTF-8").replace(" ", "").startsWith("{\"ok\":true"); }
        } catch (IOException e) { return false; }
        finally { if (h != null) h.disconnect(); }
    }

    /** Abre la dirección por el mejor camino. */
    public HttpURLConnection abrir(URL u) throws IOException {
        Proxy x = camino(u.toString());
        HttpURLConnection c = (HttpURLConnection) (x == null ? u.openConnection() : u.openConnection(x));
        if (x != null) c.setRequestProperty("Proxy-Authorization", "Bearer " + clave());
        return c;
    }

    private void esperar() throws IOException {
        // Un error viejo no impide volver a intentarlo
        if ("ERROR".equals(fase)) fase = "INICIANDO";
        long fin = System.currentTimeMillis() + 25_000;
        while (System.currentTimeMillis() < fin) {
            encender(); // si se estaba apagando, parte de nuevo
            switch (fase) {
                case "LISTA": if (Puente.puerto() > 0) return; break;
                case "AUTORIZAR": throw new SinRed("Falta autorizar la conexión integrada");
                case "ERROR": throw new SinRed("La conexión integrada no pudo iniciar");
                default:
            }
            try { Thread.sleep(150); } catch (InterruptedException e) { Thread.currentThread().interrupt(); throw new SinRed("Se detuvo la conexión."); }
        }
        throw new SinRed("La conexión integrada tardó demasiado. Revisa que tengas internet");
    }

    /** Enciende el puente y lo vigila hasta que se apague por falta de uso. */
    private void encender() {
        ultimoUso = System.currentTimeMillis();
        synchronized (candado) { if (vigia) return; vigia = true; }
        new Thread(() -> {
            try {
                cargar();
                Puente.iniciar();
                while (activada) {
                    mirar();
                    long quieto = System.currentTimeMillis() - ultimoUso;
                    // Fuera de pantalla y sin nada en curso se apaga, para cuidar la batería
                    if (Puente.activas() > 0) ultimoUso = System.currentTimeMillis();
                    else if (!visible && quieto > ("AUTORIZAR".equals(fase) ? 15 * 60_000 : 10 * 60_000)) break; // dura lo que una conversación
                    Thread.sleep("LISTA".equals(fase) ? 3000 : 600);
                }
            } catch (Throwable e) { // también si el motor no carga en este teléfono
                Log.w("BoxiBot", "La red integrada no inició", e);
                error = String.valueOf(e.getMessage());
                fase = "ERROR";
            }
            cerrar();
        }, "red-vigia").start();
    }

    private void cerrar() {
        try {
            if (olvidar) {
                cargar();
                try { Puente.iniciar(); Puente.olvidar(); } catch (Exception e) { Log.w("BoxiBot", "No se cerró la sesión de red", e); }
            }
            if (cargado) Puente.detener();
            if (olvidar) datos.borrarSecretos(CLAVES);
        } catch (Throwable e) { Log.w("BoxiBot", "Al apagar la red integrada", e); }
        boolean repetir;
        synchronized (candado) {
            vigia = false;
            olvidar = false;
            repetir = otra && activada;
            otra = false;
            if (!repetir && !"ERROR".equals(fase)) fase = "APAGADA";
        }
        if (!activada) { fase = "APAGADA"; error = ""; }
        pagina = "";
        if (repetir) encender();
    }

    private String control() { return (c.getApplicationInfo().flags & ApplicationInfo.FLAG_DEBUGGABLE) != 0 ? datos.leer("control") : ""; }

    private void mirar() throws JSONException {
        JSONObject j = new JSONObject(Puente.estado());
        String u = j.optString("url"), k = control();
        if (!u.startsWith("https://login.tailscale.com/") && (k.isEmpty() || !u.startsWith(k))) u = "";
        if (!k.isEmpty() && !u.isEmpty()) Log.i("BoxiRed", "pagina " + u); // solo en la prueba automática
        String e = j.optString("estado");
        pagina = u;
        error = j.optString("error");
        fase = "Running".equals(e) ? "LISTA" : "NeedsMachineAuth".equals(e) || "NeedsLogin".equals(e) && !u.isEmpty() ? "AUTORIZAR" : "INICIANDO";
    }

    /** El motor se carga en memoria solo si se usa. */
    private void cargar() {
        synchronized (candado) {
            if (cargado) return;
            File d = new File(c.getFilesDir(), "red");
            d.mkdirs();
            String modelo = Build.MODEL.toLowerCase(Locale.ROOT).replaceAll("[^a-z0-9]+", "-").replaceAll("^-|-$", "");
            Puente.preparar(new Telefono() {
                @Override public String interfaces() throws Exception { return leerInterfaces(); }
                @Override public String leer(String k) { return datos.secreto(CLAVES + k); }
                @Override public void guardar(String k, String v) throws Exception { if (!datos.guardarSecreto(CLAVES + k, v)) throw new IOException("El teléfono no pudo guardar la llave"); }
            }, d.getPath(), "boxibot-" + modelo.substring(0, Math.min(40, modelo.length())), control());
            cargado = true;
        }
        Puente.cambioRed(interfaz, puerta);
    }

    private static String leerInterfaces() throws Exception {
        JSONArray a = new JSONArray();
        java.util.Enumeration<NetworkInterface> l = NetworkInterface.getNetworkInterfaces();
        if (l != null) for (NetworkInterface i : Collections.list(l)) try {
            JSONArray ips = new JSONArray();
            boolean difusion = false;
            for (InterfaceAddress x : i.getInterfaceAddresses()) {
                ips.put(x.getAddress().getHostAddress().split("%")[0] + "/" + x.getNetworkPrefixLength());
                if (x.getBroadcast() != null) difusion = true;
            }
            a.put(new JSONObject().put("nombre", i.getName()).put("indice", i.getIndex()).put("mtu", i.getMTU()).put("activa", i.isUp()).put("difusion", difusion)
                .put("local", i.isLoopback()).put("punto", i.isPointToPoint()).put("multicast", i.supportsMulticast()).put("ips", ips));
        } catch (Exception e) { } // la interfaz desapareció mientras se leía
        return a.toString();
    }
}
