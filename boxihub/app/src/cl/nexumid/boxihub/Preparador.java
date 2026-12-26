package cl.nexumid.boxihub;

import java.io.File;
import java.io.IOException;
import java.net.Inet4Address;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.net.InterfaceAddress;
import java.net.NetworkInterface;
import java.net.Socket;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Deja una TV Box lista para el cliente. No usa nada de Android para poder probarse en un PC. */
final class Preparador {
    static final String LAUNCHER = "com.smartboxconnect.launcher", TIENDA = "cl.smartboxconnect.tienda", ZONA = "America/Santiago", IDIOMA = "es-CL";
    private static final String INICIO = "-a android.intent.action.MAIN -c android.intent.category.HOME", PERMISO = "android.permission.WRITE_SECURE_SETTINGS";
    private static final Pattern ACTIVIDAD = Pattern.compile("^\\s*([A-Za-z][\\w.]*)/[\\w.$]+\\s*$", Pattern.MULTILINE), PAQUETE = Pattern.compile("^package:([\\w.]+)\\s*$", Pattern.MULTILINE);
    /** Nunca se ofrecen para borrar: sin ellas la caja puede quedar inutilizable. */
    private static final String[] CUIDAR = {"packageinstaller", "permissioncontroller", "webview", "documentsui", "settings", "setup", "provision", "bluetooth", "systemui",
        "com.google.android.gsf", "com.google.android.gms", "com.android.vending", "com.google.android.katniss", "com.google.android.tvrecommendations", "com.droidlogic.", "supersu", "superuser", "magisk"};

    /** I96: esta app de fábrica apagaba el control del soporte remoto. */
    private static final String I96 = "com.master.accessibility", ASISTENTE = "com.google.android.tungsten.setupwraith", APAGADAS = "sbc_apagadas";
    /** Del mismo I96, sin aclarar todavía si son peligrosas: solo se avisa. */
    private static final List<String> DUDOSAS = java.util.Arrays.asList(I96, "com.master.apps", "com.fb", "com.define.shellservice", "com.koushikdutta.superuser");

    static final class Caja {
        String modelo, android;
        int sdk;
        /** paquete -> venía de fábrica */
        final TreeMap<String, Boolean> apps = new TreeMap<>();
        final Set<String> inicios = new TreeSet<>(), dudosas = new TreeSet<>();
        boolean preparada;
    }

    /** estado: va, ok, mal, aviso */
    interface Aviso { void paso(String clave, String texto, String estado, String detalle); }

    static final class App {
        final String paquete, nombre;
        final long version;
        App(String paquete, String nombre, long version) { this.paquete = paquete; this.nombre = nombre; this.version = version; }
    }
    interface Bajador { File bajar(String paquete, Adb.Avance v) throws Exception; }

    static final class Pedido {
        /** Apps de la tienda elegidas. Si una falla, se anota y se sigue con la próxima. */
        final List<App> apps = new ArrayList<>();
        Bajador bajador;
        final List<String> borrar = new ArrayList<>(), extras = new ArrayList<>();
        File launcher, tienda;
        boolean permisos = true;
    }

    /** Direcciones de la red local, sin contar VPN, datos móviles ni este teléfono. */
    static List<String> red() throws IOException {
        Set<String> r = new TreeSet<>(), propias = new TreeSet<>();
        for (NetworkInterface i : Collections.list(NetworkInterface.getNetworkInterfaces())) {
            if (!i.isUp() || i.isLoopback()) continue;
            for (InterfaceAddress a : i.getInterfaceAddresses()) {
                InetAddress d = a.getAddress();
                if (!(d instanceof Inet4Address)) continue;
                propias.add(d.getHostAddress());
                if (!d.isSiteLocalAddress() || i.isPointToPoint() || i.getName().matches("(tun|ppp|rmnet|ccmni|clat|v4-).*")) continue;
                String base = d.getHostAddress().replaceAll("\\d+$", "");
                for (int n = 1; n < 255; n++) r.add(base + n);
            }
        }
        r.removeAll(propias);
        return new ArrayList<>(r);
    }

    static List<String> buscar(List<String> ips, int puerto) throws InterruptedException {
        List<String> hay = Collections.synchronizedList(new ArrayList<>());
        ExecutorService h = Executors.newFixedThreadPool(48);
        for (String ip : ips) h.execute(() -> {
            // Dos intentos: una caja con Wi-Fi en reposo puede tardar en contestar
            for (int t = 0; t < 2; t++) try (Socket s = new Socket()) {
                s.connect(new InetSocketAddress(ip, puerto), 700);
                hay.add(ip);
                return;
            } catch (IOException e) { }
        });
        h.shutdown();
        if (!h.awaitTermination(30, TimeUnit.SECONDS)) h.shutdownNow();
        List<String> r = new ArrayList<>(hay);
        Collections.sort(r, (a, b) -> Integer.compare(ultimo(a), ultimo(b)));
        return r;
    }
    private static int ultimo(String ip) { return Integer.parseInt(ip.substring(ip.lastIndexOf('.') + 1)); }

    static String modelo(Adb a) throws IOException {
        String[] l = a.shell("getprop ro.product.model; getprop ro.build.version.release").trim().split("\n");
        return l[0].trim() + (l.length > 1 ? ", Android " + l[1].trim() : "");
    }

    static Caja leer(Adb a) throws IOException {
        Caja c = new Caja();
        String[] l = a.shell("getprop ro.product.model; getprop ro.build.version.release; getprop ro.build.version.sdk").split("\n");
        if (l.length < 3 || !l[2].trim().matches("\\d+")) throw new IOException("No pude leer los datos de la caja.");
        c.modelo = l[0].trim(); c.android = l[1].trim(); c.sdk = Integer.parseInt(l[2].trim());
        if (c.sdk < 24) return c;
        Set<String> inicio = actividades(a, INICIO), ajustes = actividades(a, "-a android.settings.SETTINGS");
        for (String p : inicio) if (!p.equals(LAUNCHER) && !cuidado(p)) c.inicios.add(p);
        c.dudosas.addAll(paquetes(a, "-e"));
        c.dudosas.retainAll(DUDOSAS);
        c.preparada = !apagadas(a).isEmpty();
        // Sin inicio o Ajustes detectados no es seguro ofrecer nada
        if (inicio.isEmpty() || ajustes.isEmpty()) return c;
        Set<String> no = new TreeSet<>(inicio);
        no.addAll(ajustes);
        no.add(LAUNCHER); no.add(TIENDA); no.add("android");
        for (String t : a.shell("ime list -a -s").split("\n")) if (t.contains("/")) no.add(t.trim().split("/")[0]);
        if (c.sdk < 29) no.add("com.android.chrome"); // puede ser el WebView hasta Android 9
        Set<String> instaladas = paquetes(a, "-3"), ver = new TreeSet<>(instaladas);
        ver.addAll(actividades(a, "-a android.intent.action.MAIN -c android.intent.category.LAUNCHER"));
        ver.addAll(actividades(a, "-a android.intent.action.MAIN -c android.intent.category.LEANBACK_LAUNCHER"));
        for (String p : ver) if (!no.contains(p) && !cuidado(p)) c.apps.put(p, !instaladas.contains(p));
        return c;
    }

    private static boolean cuidado(String p) {
        for (String s : CUIDAR) if (p.contains(s)) return true;
        return false;
    }
    private static Set<String> actividades(Adb a, String q) throws IOException { return sacar(ACTIVIDAD, a.shell("cmd package query-activities --brief --user 0 " + q)); }
    private static Set<String> paquetes(Adb a, String q) throws IOException { return sacar(PAQUETE, a.shell("pm list packages --user 0 " + q)); }
    private static Set<String> sacar(Pattern p, String t) {
        Set<String> r = new TreeSet<>();
        Matcher m = p.matcher(t);
        while (m.find()) r.add(m.group(1));
        return r;
    }

    /**
     * Deja solo los comandos que corren dentro de la caja: "adb -s 192.168.1.5:5555 shell pm list" -> "pm list".
     * Si pegan una guía completa se toman nada más sus líneas "adb shell" o "$A", y nunca la parte de volver atrás.
     */
    static List<String> comandos(String txt) {
        List<String> r = new ArrayList<>();
        boolean guia = Pattern.compile("(?im)^\\s*(\\$A\\s|(\\./)?adb\\b.*\\sshell\\s)").matcher(txt).find();
        for (String s : txt.split("\n")) {
            s = s.trim();
            if (s.matches("(?i)volver (todo )?atr[aá]s.*")) break;
            if (s.isEmpty() || s.startsWith("#") || s.startsWith("//") || s.matches("A=.*") || s.endsWith("{")) continue;
            boolean corto = s.startsWith("$A ");
            if (corto) s = s.substring(3).replaceAll("\\s*;\\s*\\}$", "").trim();
            else if (guia && !s.matches("(?i)(\\./)?adb(\\.exe)?\\s.*")) continue;
            if (s.matches("(?i)(\\./)?adb(\\.exe)?(\\s.*)?")) {
                Matcher m = Pattern.compile("(?i)^(?:\\./)?adb(?:\\.exe)?(?:\\s+-s\\s+\\S+)?\\s+shell\\s+(.+)$").matcher(s);
                if (!m.matches()) continue; // connect, install, disconnect...: BoxiHub ya hace esa parte
                s = m.group(1).trim();
                if (s.length() > 1 && (s.startsWith("\"") && s.endsWith("\"") || s.startsWith("'") && s.endsWith("'")) && s.indexOf(s.charAt(0), 1) == s.length() - 1) s = s.substring(1, s.length() - 1);
            }
            if (!s.matches("(svc power )?reboot\\b.*")) r.add(s); // el reinicio va al final
        }
        return r;
    }

    /** Hace todo en un orden seguro: el inicio original se apaga solo cuando el nuestro ya manda. Se puede repetir sin problema. */
    static void preparar(Adb a, Pedido p, Aviso v) throws IOException {
        Caja c = leer(a);
        if (c.sdk < 24) throw new IOException("Esta caja tiene Android " + c.android + ". Se necesita Android 7 o superior.");
        String reposo = a.shell("settings get global stay_on_while_plugged_in").trim();
        a.shell("input keyevent KEYCODE_WAKEUP; svc power stayon true");
        try {
            instalar(a, p.launcher, LAUNCHER, "launcher", "Launcher", v);
            instalar(a, p.tienda, TIENDA, "tienda", "Tienda", v);

            if (p.permisos) {
                v.paso("permisos", "Permisos de soporte y fluidez", "va", "");
                String e = "";
                for (String x : new String[]{LAUNCHER, TIENDA}) {
                    e += a.shell("pm grant " + x + " " + PERMISO).trim();
                    if (c.sdk >= 26) e += a.shell("appops set " + x + " REQUEST_INSTALL_PACKAGES allow").trim(); // para actualizarse solas
                }
                if (!a.shell("dumpsys deviceidle whitelist +" + TIENDA).contains("Added") && !a.shell("dumpsys deviceidle whitelist").contains(TIENDA)) e += "reposo";
                v.paso("permisos", "Permisos de soporte y fluidez", e.isEmpty() ? "ok" : "aviso", e.isEmpty() ? "" : "La caja no dejó darlos");
            }

            v.paso("inicio", "Launcher como pantalla de inicio", "va", "");
            String error = inicio(a, c);
            v.paso("inicio", "Launcher como pantalla de inicio", error == null ? "ok" : "mal", error == null ? "" : error);

            if (paquetes(a, "-e").contains(I96)) {
                boolean ok = apagar(a, I96);
                v.paso("i96", "App que apagaba el soporte remoto", ok ? "ok" : "mal", ok ? "Desactivada: " + I96 : "No se pudo desactivar " + I96);
            }

            // Solo lo que esta misma lectura considera seguro, aunque la lista haya cambiado
            int n = 0, bien = 0;
            List<String> no = new ArrayList<>(), si = new ArrayList<>();
            for (String x : p.borrar) if (c.apps.containsKey(x)) si.add(x);
            for (String x : si) {
                v.paso("borrar", "Borrando apps", "va", ++n + " de " + si.size() + ": " + x);
                if (quitar(a, x, c.apps.get(x), c.sdk)) bien++; else no.add(x);
            }
            if (!si.isEmpty()) v.paso("borrar", "Apps borradas", no.isEmpty() ? "ok" : "aviso", bien + " de " + si.size() + (no.isEmpty() ? "" : ". No se pudo: " + unir(no)));

            for (App x : p.apps) app(a, x, p.bajador, v);

            v.paso("hora", "Hora de Santiago", "va", "");
            boolean hora = zona(a);
            v.paso("hora", "Hora de Santiago", hora ? "ok" : "mal", hora ? "" : "Esta caja no deja cambiarla por ADB. Ponla en Ajustes.");

            v.paso("idioma", "Español de Chile", "va", "");
            a.shell("settings put system system_locales " + IDIOMA);
            boolean idioma = a.shell("settings get system system_locales").trim().equals(IDIOMA);
            v.paso("idioma", "Español de Chile", idioma ? "ok" : "mal", idioma ? "Se aplica al reiniciar" : "Esta caja no deja cambiarlo por ADB. Ponlo en Ajustes.");

            int i = 0;
            for (String x : p.extras) {
                String k = "x" + i++;
                v.paso(k, x, "va", "");
                String s = a.shell(x + "\necho \"#$?\"").trim();
                boolean ok = s.endsWith("#0") && !s.contains("Failure [") && !s.contains("Exception");
                s = s.replaceAll("#\\d+$", "").trim();
                v.paso(k, x, ok ? "ok" : "mal", s.length() > 160 ? s.substring(0, 160) + "…" : s);
            }
        } finally {
            try { a.shell("settings put global stay_on_while_plugged_in " + (reposo.matches("\\d+") ? reposo : "0")); } catch (IOException e) { }
        }
    }

    private static void app(Adb a, App x, Bajador b, Aviso v) throws IOException {
        String k = "app:" + x.paquete, error;
        v.paso(k, x.nombre, "va", "");
        Matcher m = Pattern.compile("versionCode=(\\d+)").matcher(a.shell("dumpsys package " + x.paquete + " | grep -m1 versionCode="));
        if (x.version > 0 && paquetes(a, x.paquete).contains(x.paquete) && m.find() && Long.parseLong(m.group(1)) >= x.version) { v.paso(k, x.nombre, "ok", "Ya estaba al día"); return; }
        File f;
        try { f = b.bajar(x.paquete, n -> v.paso(k, x.nombre, "va", "Bajando, " + n + " %")); }
        catch (Exception e) { v.paso(k, x.nombre, "mal", e.getMessage() == null ? "No se pudo bajar" : e.getMessage()); return; }
        String r = a.instalar(f, n -> v.paso(k, x.nombre, "va", n < 100 ? "Instalando, " + n + " %" : "Instalando")).trim();
        if (r.contains("Success") && paquetes(a, x.paquete).contains(x.paquete)) { v.paso(k, x.nombre, "ok", "Instalada"); return; }
        m = Pattern.compile("INSTALL_[A-Z_]+").matcher(r);
        error = m.find() ? m.group() : "";
        v.paso(k, x.nombre, "mal", error.contains("UPDATE_INCOMPATIBLE") ? "La caja trae otra copia con distinta firma. Bórrala primero"
            : error.contains("ABI") ? "No es compatible con el procesador de esta caja" : error.contains("OLDER_SDK") ? "Necesita un Android más nuevo"
            : error.contains("STORAGE") ? "La caja no tiene espacio" : error.contains("DOWNGRADE") ? "La caja tiene una versión más nueva" : "No se instaló " + error);
    }

    private static void instalar(Adb a, File apk, String paquete, String k, String nombre, Aviso v) throws IOException {
        v.paso(k, "Instalando " + nombre, "va", "");
        String r = a.instalar(apk, n -> v.paso(k, "Instalando " + nombre, "va", n + " %")).trim();
        // El launcher 0.1.10 tenía otra firma: se quita y se instala el nuevo. La tienda no, porque perdería el código del cliente
        if (r.contains("UPDATE_INCOMPATIBLE") && paquete.equals(LAUNCHER)) {
            v.paso(k, "Quitando el launcher antiguo", "va", "");
            a.shell("pm uninstall " + paquete);
            r = a.instalar(apk, null).trim();
        }
        boolean nueva = r.contains("VERSION_DOWNGRADE");
        if (!r.contains("Success") && !nueva) {
            Matcher m = Pattern.compile("INSTALL_[A-Z_]+").matcher(r);
            String e = m.find() ? m.group() : r.isEmpty() ? "sin respuesta" : r.substring(0, Math.min(140, r.length()));
            v.paso(k, "Instalando " + nombre, "mal", e);
            throw new IOException(e.contains("UPDATE_INCOMPATIBLE") ? nombre + ": la caja tiene una copia con otra firma. Bórrala y prepara de nuevo."
                : e.contains("STORAGE") ? "La caja no tiene espacio para instalar." : "No se pudo instalar " + nombre + " (" + e + "). No se borró nada.");
        }
        if (!paquetes(a, paquete).contains(paquete)) throw new IOException(nombre + " no quedó instalado. No se borró nada.");
        v.paso(k, nombre + (nueva ? " ya estaba" : " en la caja"), "ok", nueva ? "Tenía una versión más nueva" : "");
    }

    private static String inicio(Adb a, Caja c) throws IOException {
        String e = LAUNCHER + "/.MainActivity";
        a.shell("cmd package set-home-activity --user 0 " + e);
        if (c.sdk >= 29) a.shell("cmd role add-role-holder --user 0 android.app.role.HOME " + LAUNCHER);
        if (!actividades(a, INICIO).contains(LAUNCHER)) return "La caja no lo reconoce como inicio. No toqué el original.";
        List<String> no = new ArrayList<>();
        Set<String> fuera = new TreeSet<>(c.inicios);
        if (paquetes(a, "-e").contains(ASISTENTE)) fuera.add(ASISTENTE);
        for (String x : fuera) if (!apagar(a, x)) no.add(x);
        // Lo apagado puede tardar un momento en notarse
        for (int i = 0; i < 5 && !manda(a); i++) a.shell("sleep 1; cmd package set-home-activity --user 0 " + e);
        if (!manda(a)) {
            for (String x : fuera) a.shell("pm enable --user 0 " + x);
            return "La caja insiste con su inicio original y lo dejé activo. Elige Smartboxconnect al apretar Inicio.";
        }
        a.shell("am start " + INICIO);
        return no.isEmpty() ? null : "Quedó puesto, pero no se pudo desactivar: " + unir(no);
    }

    /** Desactiva y lo anota en la propia caja, para poder volver atrás desde cualquier teléfono. */
    private static boolean apagar(Adb a, String p) throws IOException {
        if (!a.shell("pm disable-user --user 0 " + p).contains("new state: disabled")) return false;
        Set<String> s = apagadas(a);
        s.add(p);
        a.shell("settings put global " + APAGADAS + " " + String.join(",", s));
        return true;
    }
    private static Set<String> apagadas(Adb a) throws IOException {
        Set<String> r = new TreeSet<>();
        for (String x : a.shell("settings get global " + APAGADAS).trim().split(",")) if (x.matches("[A-Za-z]\\w*(\\.\\w+)+")) r.add(x);
        return r;
    }

    /** Vuelve a activar el inicio original y lo demás que se desactivó. Las apps borradas no vuelven. */
    static void deshacer(Adb a) throws IOException {
        Set<String> s = apagadas(a), no = new TreeSet<>();
        // También las cajas preparadas a mano con el TXT
        s.add(I96); s.add(ASISTENTE); s.add("com.google.android.tvlauncher");
        s.retainAll(paquetes(a, "-d"));
        for (String x : s) if (!a.shell("pm enable --user 0 " + x).contains("new state: enabled")) no.add(x);
        if (!no.isEmpty()) throw new IOException("No se pudo activar: " + unir(new ArrayList<>(no)));
        a.shell("settings delete global " + APAGADAS);
    }

    static void cerrarAdb(Adb a) throws IOException {
        a.shell("sleep 11; sync"); // que alcance a guardar lo último que se cambió
        a.espera(50000);
        // Apagar la depuración corta esta misma conexión: el reinicio queda andando por su cuenta
        try { a.shell("settings put global development_settings_enabled 0; nohup sh -c 'sleep 3; svc power reboot' >/dev/null 2>&1 & sleep 1; settings put global adb_enabled 0; sleep 20"); } catch (IOException e) { }
    }

    static boolean manda(Adb a) throws IOException { return actividadDeInicio(a).equals(LAUNCHER); }
    private static String actividadDeInicio(Adb a) throws IOException {
        Set<String> r = sacar(ACTIVIDAD, a.shell("cmd package resolve-activity --brief --user 0 " + INICIO));
        return r.size() == 1 ? r.iterator().next() : "";
    }

    private static boolean quitar(Adb a, String p, boolean fabrica, int sdk) throws IOException {
        // En Android 7 las de fábrica solo se desactivan, para poder recuperarlas
        if ((!fabrica || sdk >= 26) && a.shell("pm uninstall --user 0 " + p).contains("Success")) return true;
        return fabrica && a.shell("pm disable-user --user 0 " + p).contains("new state: disabled");
    }

    private static boolean zona(Adb a) throws IOException {
        a.shell("settings put global auto_time 1; settings put global auto_time_zone 0");
        // Cada versión de Android acepta una forma distinta
        for (String s : new String[]{"true", "cmd alarm set-timezone " + ZONA, "cmd time_zone_detector suggest_manual_time_zone --zone_id " + ZONA, "service call alarm 3 s16 " + ZONA, "setprop persist.sys.timezone " + ZONA})
            if (a.shell(s + " >/dev/null 2>&1; sleep 0.5; getprop persist.sys.timezone").trim().equals(ZONA)) return true;
        return false;
    }

    /** Revisión después de reiniciar: null si todo quedó bien. */
    static String revisar(Adb a) throws IOException {
        List<String> m = new ArrayList<>();
        if (!manda(a)) m.add("el inicio");
        if (!a.shell("getprop persist.sys.timezone").trim().equals(ZONA)) m.add("la hora");
        if (!a.shell("am get-config").contains("es-rCL")) m.add("el idioma");
        return m.isEmpty() ? null : unir(m);
    }

    private static String unir(List<String> l) {
        StringBuilder s = new StringBuilder();
        for (String x : l) s.append(s.length() == 0 ? "" : ", ").append(x);
        return s.toString();
    }
}
