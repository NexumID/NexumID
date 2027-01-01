package com.smartboxconnect.launcher;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.net.Uri;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;

/**
 * Fondos que el cliente puede elegir: los incluidos y los que se suben por categoría desde BoxiHub.
 * La lista está en launcher/galeria.json. Solo se consulta al abrir la pantalla de fondos.
 */
final class Gallery {
    static final class Item {
        /** Incluido: nombre del fondo. De la galería: null. */
        String key;
        String name;
        /** De la galería: nombre del archivo, sin la extensión. */
        String id;

        /** Como queda guardado al elegirlo. */
        String saved() {
            return key != null ? key : "archivo:elegido-" + id + ".jpg";
        }
    }

    static final class Category {
        String name;
        final ArrayList<Item> items = new ArrayList<>();
    }

    private static final String[][] CHILE = {{"andes", "Andes"}, {"atacama", "Atacama"}, {"llanquihue", "Llanquihue"},
            {"costa", "Costa"}, {"torres-del-paine", "Torres del Paine"}, {"conguillio", "Conguillío"}};
    private static final String[][] OWN = {{"grafito", "Grafito"}, {"planeta", "Planeta"}};
    private static final String[][] SEASONS = {{"navidad", "Navidad"}, {"anio-nuevo", "Año Nuevo"}, {"verano", "Verano"},
            {"san-valentin", "San Valentín"}, {"fiestas-patrias", "Fiestas Patrias"}, {"halloween", "Halloween"},
            {"partido", "Partido"}};

    private Gallery() {
    }

    static boolean included(String key) {
        for (String[][] group : new String[][][]{CHILE, OWN, SEASONS}) {
            for (String[] item : group) {
                if (item[0].equals(key)) return true;
            }
        }
        return false;
    }

    /** Nombre de la imagen que trae la app para ese fondo. */
    static String resource(String key) {
        if (key.isEmpty()) return "fondo_grafito";
        return "planeta".equals(key) ? "premium_wallpaper" : "fondo_" + key.replace('-', '_');
    }

    static ArrayList<Category> categories(Context c) {
        ArrayList<Category> result = new ArrayList<>();
        addOwn(result, "Chile", CHILE);
        addOwn(result, "Smart Box", OWN);
        addOwn(result, "Temporadas", SEASONS);
        try {
            JSONArray list = new JSONObject(News.prefs(c).getString("galeria", "{}")).optJSONArray("categorias");
            for (int i = 0; list != null && i < list.length() && i < 30; i++) {
                JSONObject o = list.optJSONObject(i);
                JSONArray items = o == null ? null : o.optJSONArray("fondos");
                String name = o == null ? "" : News.cut(o.optString("nombre"), 30);
                if (items == null || name.isEmpty()) continue;
                Category category = null;
                for (Category old : result) {
                    if (old.name.equalsIgnoreCase(name)) category = old;
                }
                boolean fresh = category == null;
                if (fresh) {
                    category = new Category();
                    category.name = name;
                }
                for (int j = 0; j < items.length() && category.items.size() < 60; j++) {
                    JSONObject f = items.optJSONObject(j);
                    if (f == null || !f.optString("id").matches("[A-Za-z0-9_-]{1,60}")) continue;
                    Item item = new Item();
                    item.id = f.optString("id");
                    item.name = News.cut(f.optString("nombre"), 30);
                    category.items.add(item);
                }
                if (fresh && !category.items.isEmpty()) result.add(category);
            }
        } catch (JSONException ignored) {
            // Lista dañada: quedan los incluidos
        }
        return result;
    }

    private static void addOwn(ArrayList<Category> result, String name, String[][] items) {
        Category category = new Category();
        category.name = name;
        for (String[] data : items) {
            Item item = new Item();
            item.key = data[0];
            item.name = data[1];
            category.items.add(item);
        }
        result.add(category);
    }

    /** Fuera del hilo principal. Devuelve true si llegó algo distinto. */
    static boolean refresh(Context c) {
        try {
            String text = new String(News.get(c, News.BASE + "launcher/galeria.json?t=" + System.currentTimeMillis() / 60000,
                    262144), "UTF-8");
            new JSONObject(text);
            if (text.equals(News.prefs(c).getString("galeria", ""))) return false;
            News.prefs(c).edit().putString("galeria", text).apply();
            return true;
        } catch (IOException | JSONException e) {
            android.util.Log.w("SBC", "Sin galería: " + e);
            return false;
        }
    }

    /** Miniatura: se baja una vez y queda en la caché, que Android limpia solo si falta espacio. */
    static Bitmap thumb(Context c, Item item, int width) {
        if (item.key != null) {
            return Pictures.decode(c.getResources(), c.getResources().getIdentifier(resource(item.key),
                    "drawable", c.getPackageName()), width);
        }
        File file = new File(c.getCacheDir(), "mini-" + item.id + ".jpg");
        try {
            if (!file.exists()) {
                News.download(c, News.BASE + "launcher/galeria/" + item.id + "-mini.jpg", file, 300 * 1024, News.IMAGE, null);
            }
            return Pictures.decodeFile(file.getPath(), width);
        } catch (IOException e) {
            return null;
        }
    }

    /** Deja lista la imagen grande. Fuera del hilo principal. */
    static void fetch(Context c, Item item) throws IOException {
        if (item.key != null) return;
        File file = new File(c.getFilesDir(), "elegido-" + item.id + ".jpg");
        if (file.exists()) return;
        if (c.getFilesDir().getUsableSpace() < 50L * 1024 * 1024) throw new IOException("Falta espacio");
        News.download(c, News.BASE + "launcher/galeria/" + item.id + ".jpg", file, 4L * 1024 * 1024, News.IMAGE, null);
    }

    /** Imagen del propio equipo: se recorta a 16:9 y se oscurece apenas para que se lean las letras. */
    static String own(Context c, Uri uri) throws IOException {
        File temp = new File(c.getCacheDir(), "imagen-elegida");
        try {
            try (InputStream in = c.getContentResolver().openInputStream(uri); OutputStream out = new FileOutputStream(temp)) {
                if (in == null) throw new IOException("Sin imagen");
                byte[] buffer = new byte[32768];
                long total = 0;
                int n;
                while ((n = in.read(buffer)) > 0) {
                    total += n;
                    if (total > 40L * 1024 * 1024) throw new IOException("Demasiado grande");
                    out.write(buffer, 0, n);
                }
            }
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inJustDecodeBounds = true;
            BitmapFactory.decodeFile(temp.getPath(), o);
            if (o.outWidth <= 0 || o.outHeight <= 0) throw new IOException("No es una imagen");
            o.inSampleSize = 1;
            while (o.outWidth / (o.inSampleSize * 2) >= 1920 && o.outHeight / (o.inSampleSize * 2) >= 1080) o.inSampleSize *= 2;
            o.inJustDecodeBounds = false;
            Bitmap source = BitmapFactory.decodeFile(temp.getPath(), o);
            if (source == null) throw new IOException("No es una imagen");
            Bitmap result = Bitmap.createBitmap(1920, 1080, Bitmap.Config.RGB_565);
            Canvas canvas = new Canvas(result);
            float scale = Math.max(1920f / source.getWidth(), 1080f / source.getHeight());
            float w = source.getWidth() * scale;
            float h = source.getHeight() * scale;
            canvas.drawBitmap(source, null, new RectF((1920 - w) / 2, (1080 - h) / 2, (1920 + w) / 2, (1080 + h) / 2),
                    new Paint(Paint.FILTER_BITMAP_FLAG));
            Paint shade = new Paint();
            shade.setShader(new LinearGradient(0, 0, 0, 1080, Color.argb(140, 3, 9, 20), Color.argb(64, 3, 9, 20), Shader.TileMode.CLAMP));
            canvas.drawRect(0, 0, 1920, 1080, shade);
            source.recycle();
            String name = "elegido-mio-" + System.currentTimeMillis() + ".jpg";
            File file = new File(c.getFilesDir(), name);
            try (OutputStream out = new FileOutputStream(file)) {
                if (!result.compress(Bitmap.CompressFormat.JPEG, 88, out)) throw new IOException("No se pudo guardar");
            }
            result.recycle();
            return "archivo:" + name;
        } catch (SecurityException | OutOfMemoryError e) {
            throw new IOException(e);
        } finally {
            temp.delete();
        }
    }
}
