package com.smartboxconnect.launcher;

import android.content.Context;
import android.content.SharedPreferences;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/**
 * Avisos y fondo que Smart Box Connect publica desde BoxiHub (panel Launcher).
 * Se leen de un solo archivo, launcher/config.json, y quedan guardados para cuando no hay internet.
 * Solo se consulta con el launcher en pantalla: nunca trabaja en segundo plano.
 */
final class News {
    static final class Item {
        String id;
        String title;
        String text;
        String action;
        boolean important;
    }

    private static final String BASE = BuildConfig.CONFIG_BASE;
    private static final String SOURCE = BuildConfig.VERSION_CODE + " " + BASE;
    private static final long EVERY = 30 * 60 * 1000L;
    private static final List<String> SEASONS = java.util.Arrays.asList("navidad", "anio-nuevo", "verano",
            "san-valentin", "fiestas-patrias", "halloween", "partido");

    private News() {
    }

    private static SharedPreferences prefs(Context c) {
        return c.getSharedPreferences("avisos", Context.MODE_PRIVATE);
    }

    private static JSONObject config(Context c) {
        try {
            return new JSONObject(prefs(c).getString("config", "{}"));
        } catch (JSONException e) {
            return new JSONObject();
        }
    }

    static String today() {
        return new SimpleDateFormat("yyyy-MM-dd", Locale.US).format(new Date());
    }

    /** ¿Hoy está entre las dos fechas? Una fecha vacía no limita. */
    private static boolean current(String from, String to, String today) {
        return (from.isEmpty() || today.compareTo(from) >= 0) && (to.isEmpty() || today.compareTo(to) <= 0);
    }

    // ---------------------------------------------------------------- avisos

    static ArrayList<Item> items(Context c) {
        ArrayList<Item> items = new ArrayList<>();
        Item update = update(c);
        if (update != null) items.add(update);
        JSONArray list = config(c).optJSONArray("avisos");
        String today = today();
        for (int i = 0; list != null && i < list.length() && items.size() < 10; i++) {
            JSONObject o = list.optJSONObject(i);
            if (o == null || !current(o.optString("desde"), o.optString("hasta"), today)) continue;
            Item item = new Item();
            item.id = o.optString("id");
            item.title = cut(o.optString("titulo"), 80);
            item.text = cut(o.optString("texto"), 600);
            item.action = o.optString("accion");
            item.important = o.optBoolean("importante");
            if (!item.title.isEmpty()) items.add(item);
        }
        return items;
    }

    // ---------------------------------------------------------------- versión nueva

    /** Aviso de versión nueva, o null si está al día. Desaparece solo al actualizar. */
    static Item update(Context c) {
        SharedPreferences prefs = prefs(c);
        int code = prefs.getInt("nueva", 0);
        if (code <= BuildConfig.VERSION_CODE) return null;
        String version = prefs.getString("nueva_version", "");
        String news = prefs.getString("nueva_novedades", "");
        Item item = new Item();
        item.id = "version-" + code;
        item.title = "Hay una actualización del launcher";
        item.text = (news.isEmpty() ? "" : news + "\n\n") + "Abre la tienda, busca «Launcher" + (version.isEmpty() ? "" : " " + version)
                + "» y presiona Actualizar. Tu inicio queda igual.";
        item.action = "actualizar";
        item.important = true;
        return item;
    }

    /** La versión sale del mismo catálogo de la tienda: al publicar el launcher ahí, todos se enteran. */
    private static boolean checkVersion(Context c) {
        try {
            JSONArray apps = new JSONObject(new String(get(BASE + "tienda/apps.json?t=" + System.currentTimeMillis() / 60000,
                    1024 * 1024), "UTF-8")).optJSONArray("apps");
            int code = 0;
            String version = "";
            String news = "";
            for (int i = 0; apps != null && i < apps.length(); i++) {
                JSONObject app = apps.optJSONObject(i);
                if (app == null || app.optBoolean("oculta") || !c.getPackageName().equals(app.optString("paquete"))) continue;
                code = app.optInt("versionCode");
                version = cut(app.optString("version"), 20);
                news = cut(app.optString("novedades"), 300);
            }
            if (code == prefs(c).getInt("nueva", 0)) return false;
            prefs(c).edit().putInt("nueva", code).putString("nueva_version", version)
                    .putString("nueva_novedades", news).apply();
            return true;
        } catch (IOException | JSONException e) {
            return false;
        }
    }

    private static String cut(String value, int max) {
        value = value.trim();
        return value.length() > max ? value.substring(0, max) : value;
    }

    static boolean seen(Context c, String id) {
        return prefs(c).getStringSet("vistos", Collections.<String>emptySet()).contains(id);
    }

    static void markSeen(Context c, String id) {
        Set<String> seen = new HashSet<>(prefs(c).getStringSet("vistos", Collections.<String>emptySet()));
        if (seen.size() > 200) seen.clear();
        seen.add(id);
        prefs(c).edit().putStringSet("vistos", seen).apply();
    }

    // ---------------------------------------------------------------- fondo

    static boolean seasonal(Context c) {
        return prefs(c).getBoolean("fondos", true);
    }

    static void setSeasonal(Context c, boolean value) {
        prefs(c).edit().putBoolean("fondos", value).apply();
    }

    /** Devuelve "" (el de siempre), una temporada o "propio:archivo.jpg". */
    static String background(Context c) {
        if (!seasonal(c)) return "";
        String today = today();
        JSONObject f = config(c).optJSONObject("fondo");
        if (f != null && current("", f.optString("hasta"), today)) {
            String mode = f.optString("modo", "auto");
            if ("normal".equals(mode)) return "";
            if (SEASONS.contains(mode)) return mode;
            String name = imageName(f);
            if ("propio".equals(mode) && name != null && ownFile(c, name).exists()) return "propio:" + name;
        }
        return byDate(today.substring(5));
    }

    /** Calendario de Chile, en mes-día. */
    static String byDate(String day) {
        if (day.compareTo("12-01") >= 0 && day.compareTo("12-26") <= 0) return "navidad";
        if (day.compareTo("12-27") >= 0 || day.compareTo("01-04") <= 0) return "anio-nuevo";
        if (day.compareTo("02-10") >= 0 && day.compareTo("02-14") <= 0) return "san-valentin";
        if (day.compareTo("02-28") <= 0) return "verano";
        if (day.compareTo("09-01") >= 0 && day.compareTo("09-20") <= 0) return "fiestas-patrias";
        if (day.compareTo("10-25") >= 0 && day.compareTo("10-31") <= 0) return "halloween";
        return "";
    }

    private static String imageName(JSONObject f) {
        String path = f.optString("imagen");
        return path.matches("launcher/fondos/[A-Za-z0-9_-]{1,60}\\.jpg") ? path.substring(16) : null;
    }

    static File ownFile(Context c, String name) {
        return new File(c.getFilesDir(), "fondo-" + name);
    }

    // ---------------------------------------------------------------- consulta

    static boolean due(Context c, boolean soon) {
        // Recién instalada o actualizada, consulta al tiro
        if (!SOURCE.equals(prefs(c).getString("consultado", ""))) return true;
        long passed = System.currentTimeMillis() - prefs(c).getLong("consulta", 0);
        return passed < 0 || passed > (soon ? 60 * 1000L : EVERY);
    }

    /** Fuera del hilo principal. Devuelve true si llegó algo distinto. Si falla, queda lo último guardado. */
    static boolean refresh(Context c) {
        boolean version = checkVersion(c);
        return refreshConfig(c) || version;
    }

    private static boolean refreshConfig(Context c) {
        try {
            String text = new String(get(BASE + "launcher/config.json?t=" + System.currentTimeMillis() / 60000, 65536), "UTF-8");
            JSONObject config = new JSONObject(text);
            JSONObject f = config.optJSONObject("fondo");
            String name = f != null && "propio".equals(f.optString("modo")) ? imageName(f) : null;
            if (name != null && !ownFile(c, name).exists()) {
                try {
                    save(get(BASE + "launcher/fondos/" + name, 3 * 1024 * 1024), ownFile(c, name));
                } catch (IOException e) {
                    name = null; // los avisos igual sirven; la imagen se reintenta después
                }
            }
            File[] files = c.getFilesDir().listFiles();
            for (File old : files == null ? new File[0] : files) {
                if (old.getName().startsWith("fondo-") && f != null && !old.getName().equals("fondo-" + imageName(f))) old.delete();
            }
            boolean changed = !text.equals(prefs(c).getString("config", "")) || name != null;
            prefs(c).edit().putString("config", text).putLong("consulta", System.currentTimeMillis()).putString("consultado", SOURCE).apply();
            return changed;
        } catch (IOException | JSONException e) {
            return false;
        }
    }

    private static byte[] get(String url, int max) throws IOException {
        HttpURLConnection http = (HttpURLConnection) new URL(url).openConnection();
        http.setConnectTimeout(10000);
        http.setReadTimeout(15000);
        http.setUseCaches(false);
        try {
            if (http.getResponseCode() == 404) return "{}".getBytes("UTF-8"); // todavía no se publica nada
            if (http.getResponseCode() != 200) throw new IOException("HTTP " + http.getResponseCode());
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            try (InputStream in = http.getInputStream()) {
                byte[] buffer = new byte[16384];
                int n;
                while ((n = in.read(buffer)) > 0) {
                    out.write(buffer, 0, n);
                    if (out.size() > max) throw new IOException("Demasiado grande");
                }
            }
            return out.toByteArray();
        } finally {
            http.disconnect();
        }
    }

    private static void save(byte[] data, File file) throws IOException {
        // Un JPG de verdad empieza con FF D8
        if (data.length < 1000 || (data[0] & 255) != 255 || (data[1] & 255) != 0xD8) throw new IOException("No es JPG");
        File temp = new File(file.getPath() + ".tmp");
        try (OutputStream out = new FileOutputStream(temp)) {
            out.write(data);
        }
        if (!temp.renameTo(file)) throw new IOException("No se pudo guardar");
    }
}
