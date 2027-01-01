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

    /** Lo que se muestra en el espacio libre del inicio. */
    static final class Space {
        /** Cambia si cambia cualquier cosa de lo que se ve. */
        String key;
        String type;
        String title;
        String text;
        String action;
        File file;
        float ratio;
    }

    static final String BASE = BuildConfig.CONFIG_BASE;
    private static final String SOURCE = BuildConfig.VERSION_CODE + " " + BASE;
    private static final long EVERY = 30 * 60 * 1000L;
    private static final List<String> SEASONS = java.util.Arrays.asList("navidad", "anio-nuevo", "verano",
            "san-valentin", "fiestas-patrias", "halloween", "partido");

    private News() {
    }

    static SharedPreferences prefs(Context c) {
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
        item.text = (news.isEmpty() ? "" : news + "\n\n") + "Presiona Actualizar" + (version.isEmpty() ? "" : " para instalar la " + version)
                + ". Tu inicio queda igual. Si al terminar no vuelve solo, presiona Inicio.";
        item.action = "actualizar";
        item.important = true;
        return item;
    }

    /** La versión sale del mismo catálogo de la tienda: al publicar el launcher ahí, todos se enteran. */
    private static boolean checkVersion(Context c) {
        try {
            JSONArray apps = new JSONObject(new String(get(c, BASE + "tienda/apps.json?t=" + System.currentTimeMillis() / 60000,
                    1024 * 1024), "UTF-8")).optJSONArray("apps");
            int code = 0;
            String version = "";
            String news = "";
            String url = "";
            for (int i = 0; apps != null && i < apps.length(); i++) {
                JSONObject app = apps.optJSONObject(i);
                if (app == null || app.optBoolean("oculta") || !c.getPackageName().equals(app.optString("paquete"))) continue;
                code = app.optInt("versionCode");
                version = cut(app.optString("version"), 20);
                news = cut(app.optString("novedades"), 300);
                url = app.optString("url");
            }
            if (code == prefs(c).getInt("nueva", 0) && url.equals(prefs(c).getString("nueva_url", ""))) return false;
            prefs(c).edit().putInt("nueva", code).putString("nueva_version", version)
                    .putString("nueva_novedades", news).putString("nueva_url", url).apply();
            return true;
        } catch (IOException | JSONException e) {
            android.util.Log.w("SBC", "Sin novedades: " + e);
            return false;
        }
    }

    /** Solo se acepta desde el repositorio propio; si no, se actualiza por la tienda. */
    static String updateUrl(Context c) {
        String url = prefs(c).getString("nueva_url", "");
        return url.startsWith("https://raw.githubusercontent.com/NexumID/NexumID/")
                || url.startsWith("https://github.com/NexumID/NexumID/releases/download/") ? url : null;
    }

    static String cut(String value, int max) {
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

    /** Fondo que eligió el cliente, o "" si usa el automático. */
    static String chosen(Context c) {
        return prefs(c).getString("elegido", "");
    }

    static void choose(Context c, String key) {
        prefs(c).edit().putString("elegido", key).apply();
        File[] files = c.getFilesDir().listFiles();
        for (File old : files == null ? new File[0] : files) {
            if (old.getName().startsWith("elegido-") && !("archivo:" + old.getName()).equals(key)) old.delete();
        }
    }

    /** Devuelve "" (el original), uno incluido, "archivo:nombre" o "propio:archivo.jpg". Lo que eligió el cliente manda. */
    static String background(Context c) {
        String chosen = chosen(c);
        if (chosen.startsWith("archivo:")) {
            if (new File(c.getFilesDir(), chosen.substring(8)).exists()) return chosen;
        } else if (Gallery.included(chosen)) {
            return chosen;
        }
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

    // ---------------------------------------------------------------- espacio del inicio

    /** Imagen, video o mensaje activado desde BoxiHub, o null si no hay nada que mostrar hoy. */
    static Space space(Context c) {
        JSONObject o = config(c).optJSONObject("espacio");
        if (o == null || !o.optBoolean("activo")
                || !current(o.optString("desde"), o.optString("hasta"), today())) return null;
        Space space = new Space();
        space.key = o.toString();
        space.type = o.optString("tipo");
        space.title = cut(o.optString("titulo"), 80);
        space.text = cut(o.optString("texto"), 400);
        space.action = o.optString("accion");
        if ("mensaje".equals(space.type)) return space.title.isEmpty() && space.text.isEmpty() ? null : space;
        String name = spaceName(o);
        if (name == null) return null;
        space.file = spaceFile(c, name);
        double ratio = o.optDouble("forma", 16 / 9.0);
        space.ratio = ratio >= 0.3 && ratio <= 5 ? (float) ratio : 16 / 9f;
        return space.file.exists() ? space : null;
    }

    private static String spaceName(JSONObject o) {
        String type = o.optString("tipo");
        String end = "imagen".equals(type) ? "jpg" : "video".equals(type) ? "mp4" : null;
        String path = o.optString("archivo");
        return end != null && path.matches("launcher/espacio/[A-Za-z0-9_-]{1,60}\\." + end) ? path.substring(17) : null;
    }

    private static File spaceFile(Context c, String name) {
        return new File(c.getFilesDir(), "espacio-" + name);
    }

    /** Baja una sola vez la imagen o el video, y borra el anterior. Fuera del hilo principal. */
    static boolean fetchSpace(Context c) {
        JSONObject o = config(c).optJSONObject("espacio");
        boolean wanted = o != null && o.optBoolean("activo") && current("", o.optString("hasta"), today());
        String name = wanted ? spaceName(o) : null;
        File[] files = c.getFilesDir().listFiles();
        for (File old : files == null ? new File[0] : files) {
            if (old.getName().startsWith("espacio-") && !old.getName().equals("espacio-" + name)) old.delete();
        }
        if (name == null || spaceFile(c, name).exists()) return false;
        // Un equipo casi lleno se pone lento: ahí no se baja nada
        if (c.getFilesDir().getUsableSpace() < 150L * 1024 * 1024) return false;
        try {
            download(c, BASE + "launcher/espacio/" + name, spaceFile(c, name), 20L * 1024 * 1024,
                    name.endsWith(".mp4") ? VIDEO : IMAGE, null);
            return true;
        } catch (IOException e) {
            android.util.Log.w("SBC", "No bajó el espacio: " + e);
            return false; // se reintenta en la próxima consulta
        }
    }

    static final int IMAGE = 0;
    static final int VIDEO = 1;
    static final int APK = 2;

    /** Va directo al disco: un video no cabe en la memoria de un equipo de 1 GB. */
    static void download(Context c, String url, File file, long max, int kind, Updater.Progress progress) throws IOException {
        HttpURLConnection http = (HttpURLConnection) new URL(url).openConnection();
        Roots.apply(c, http);
        http.setConnectTimeout(10000);
        http.setReadTimeout(20000);
        // Sin comprimir, para poder comparar el tamaño anunciado
        http.setRequestProperty("Accept-Encoding", "identity");
        File temp = new File(file.getPath() + ".tmp");
        try {
            if (http.getResponseCode() != 200) throw new IOException("HTTP " + http.getResponseCode());
            long total = 0;
            long expected = http.getContentLength();
            int percent = -1;
            byte[] head = new byte[8];
            try (InputStream in = http.getInputStream(); OutputStream out = new FileOutputStream(temp)) {
                byte[] buffer = new byte[32768];
                int n;
                while ((n = in.read(buffer)) > 0) {
                    for (int i = 0; i < n && total + i < head.length; i++) head[(int) total + i] = buffer[i];
                    out.write(buffer, 0, n);
                    total += n;
                    if (total > max) throw new IOException("Demasiado grande");
                    if (progress != null && expected > 0 && total * 100 / expected != percent) {
                        percent = (int) (total * 100 / expected);
                        progress.at(percent);
                    }
                }
            }
            if (expected > 0 && expected != total) throw new IOException("Descarga cortada");
            boolean good = kind == APK ? head[0] == 'P' && head[1] == 'K' : kind == VIDEO ? head[4] == 'f' && head[5] == 't' && head[6] == 'y' && head[7] == 'p'
                    : (head[0] & 255) == 255 && (head[1] & 255) == 0xD8;
            if (!good || !temp.renameTo(file)) throw new IOException("Archivo inválido");
        } finally {
            temp.delete();
            http.disconnect();
        }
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
            String text = new String(get(c, BASE + "launcher/config.json?t=" + System.currentTimeMillis() / 60000, 65536), "UTF-8");
            JSONObject config = new JSONObject(text);
            JSONObject f = config.optJSONObject("fondo");
            String name = f != null && "propio".equals(f.optString("modo")) ? imageName(f) : null;
            if (name != null && !ownFile(c, name).exists()) {
                try {
                    save(get(c, BASE + "launcher/fondos/" + name, 3 * 1024 * 1024), ownFile(c, name));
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
            android.util.Log.w("SBC", "Sin novedades: " + e);
            return false;
        }
    }

    static byte[] get(Context c, String url, int max) throws IOException {
        HttpURLConnection http = (HttpURLConnection) new URL(url).openConnection();
        Roots.apply(c, http);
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
