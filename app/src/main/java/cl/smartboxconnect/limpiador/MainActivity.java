package cl.smartboxconnect.limpiador;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.os.Build;
import android.os.Bundle;
import android.provider.Settings;
import android.view.View;
import android.view.WindowManager;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;

import java.io.IOException;
import java.math.BigInteger;
import java.security.KeyPair;
import java.security.KeyPairGenerator;
import java.security.interfaces.RSAPrivateKey;
import java.security.interfaces.RSAPublicKey;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

public class MainActivity extends Activity {
    private interface Tarea { String hacer(Consola c) throws IOException; }

    private SharedPreferences datos;
    private List<Apps.App> apps = new ArrayList<>();
    private ListView lista;
    private TextView estado;
    private Button limpiar, restaurar, depuracion;

    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        datos = getSharedPreferences("limpiador", MODE_PRIVATE);

        LinearLayout raiz = new LinearLayout(this);
        raiz.setOrientation(LinearLayout.VERTICAL);
        raiz.setPadding(dp(40), dp(24), dp(40), dp(24));

        TextView titulo = new TextView(this);
        titulo.setText("SBC LIMPIADOR");
        titulo.setTextSize(26);
        titulo.setTextColor(Color.parseColor("#00B4FF"));
        titulo.setLetterSpacing(0.12f);
        raiz.addView(titulo);

        estado = new TextView(this);
        estado.setTextSize(16);
        estado.setTextColor(Color.parseColor("#D5E6F5"));
        estado.setPadding(0, dp(6), 0, dp(12));
        raiz.addView(estado);

        LinearLayout fila = new LinearLayout(this);
        limpiar = boton("LIMPIAR", v -> limpiar());
        restaurar = boton("RESTAURAR", v -> restaurar());
        depuracion = boton("ABRIR AJUSTES", v -> abrirDepuracion());
        depuracion.setVisibility(View.GONE);
        fila.addView(limpiar);
        fila.addView(restaurar);
        fila.addView(depuracion);
        raiz.addView(fila);

        lista = new ListView(this);
        lista.setChoiceMode(ListView.CHOICE_MODE_MULTIPLE);
        raiz.addView(lista, new LinearLayout.LayoutParams(-1, 0, 1));

        setContentView(raiz);
        cargar();
        estado.setText(apps.isEmpty()
                ? "No hay apps para quitar."
                : "Se quitarán las apps marcadas. Presiona OK en LIMPIAR, o baja para desmarcar alguna.");
        limpiar.requestFocus();
    }

    @Override public void onWindowFocusChanged(boolean foco) {
        super.onWindowFocusChanged(foco);
        if (foco) getWindow().getDecorView().setSystemUiVisibility(
                View.SYSTEM_UI_FLAG_FULLSCREEN | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                        | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);
    }

    private void cargar() {
        apps = Apps.listar(this);
        List<String> textos = new ArrayList<>();
        for (Apps.App a : apps) {
            textos.add(a.nombre + (a.fabrica ? "" : "  (instalada, no se puede restaurar)")
                    + "\n" + a.paquete);
        }
        lista.setAdapter(new ArrayAdapter<>(this,
                android.R.layout.simple_list_item_multiple_choice, textos));
        // Solo las de fabrica vienen marcadas.
        for (int i = 0; i < apps.size(); i++) lista.setItemChecked(i, apps.get(i).fabrica);
        limpiar.setEnabled(!apps.isEmpty());
        restaurar.setEnabled(!borradas().isEmpty());
    }

    private void limpiar() {
        List<Apps.App> elegidas = new ArrayList<>();
        for (int i = 0; i < apps.size(); i++) if (lista.isItemChecked(i)) elegidas.add(apps.get(i));
        if (elegidas.isEmpty()) {
            estado.setText("No hay ninguna app marcada.");
            return;
        }
        correr(c -> {
            int bien = 0, mal = 0;
            for (Apps.App a : elegidas) {
                avisar("Quitando " + a.nombre + "...");
                if (quitar(c, a)) bien++; else mal++;
            }
            return "Listo: " + bien + " apps quitadas"
                    + (mal > 0 ? ", " + mal + " no se pudieron" : "") + ". Reinicia el TV Box.";
        });
    }

    private boolean quitar(Consola c, Apps.App a) throws IOException {
        // Se anota antes, para poder restaurar aunque se corte a la mitad.
        if (a.fabrica) registrar(a.paquete, true);
        // Antes de Android 8 las de fabrica solo se desactivan, para que siempre se puedan recuperar.
        if (!a.fabrica || Build.VERSION.SDK_INT >= 26) {
            if (c.ejecutar("pm uninstall --user 0 " + a.paquete).contains("Success")) return true;
        }
        if (a.fabrica && c.ejecutar("pm disable-user --user 0 " + a.paquete).contains("disabled")) return true;
        if (a.fabrica) registrar(a.paquete, false);
        return false;
    }

    private void restaurar() {
        correr(c -> {
            int bien = 0, mal = 0;
            for (String p : borradas()) {
                avisar("Restaurando " + p + "...");
                if (Build.VERSION.SDK_INT >= 26) c.ejecutar("cmd package install-existing --user 0 " + p);
                c.ejecutar("pm enable --user 0 " + p);
                boolean activa = false;
                for (String l : c.ejecutar("pm list packages -e --user 0").split("\\s+")) {
                    if (l.equals("package:" + p)) activa = true;
                }
                if (activa) { registrar(p, false); bien++; } else mal++;
            }
            return "Restauradas: " + bien + (mal > 0 ? ". No se pudieron: " + mal : "") + ".";
        });
    }

    private void correr(Tarea t) {
        limpiar.setEnabled(false);
        restaurar.setEnabled(false);
        depuracion.setVisibility(View.GONE);
        estado.setText("Buscando permisos (puede tardar 30 segundos)...");
        new Thread(() -> {
            String fin;
            boolean ayuda = false;
            try (Consola c = abrirConsola()) {
                fin = t.hacer(c);
            } catch (ConsolaAdb.SinDepuracion e) {
                ayuda = true;
                fin = "Falta un permiso. En Opciones de desarrollador activa \"Depuración USB\" "
                        + "(y \"Depuración de red\" si aparece). Luego vuelve y presiona LIMPIAR.\n"
                        + "Detalle: " + e.getMessage();
            } catch (Exception e) {
                fin = "No se pudo terminar: " + e.getMessage()
                        + ". Si apareció el aviso de depuración, acéptalo e intenta otra vez.";
            }
            final String texto = fin;
            final boolean mostrar = ayuda;
            runOnUiThread(() -> {
                if (isFinishing() || isDestroyed()) return;
                cargar();
                estado.setText(texto);
                depuracion.setVisibility(mostrar ? View.VISIBLE : View.GONE);
                if (mostrar) depuracion.requestFocus();
                else if (limpiar.isEnabled()) limpiar.requestFocus();
                else restaurar.requestFocus();
            });
        }).start();
    }

    private Consola abrirConsola() throws Exception {
        Consola root = ConsolaRoot.abrir();
        if (root != null) return root;
        if (!datos.contains("d")) {
            KeyPairGenerator g = KeyPairGenerator.getInstance("RSA");
            g.initialize(2048);
            KeyPair k = g.generateKeyPair();
            RSAPublicKey pub = (RSAPublicKey) k.getPublic();
            datos.edit().putString("n", pub.getModulus().toString(16))
                    .putString("e", pub.getPublicExponent().toString(16))
                    .putString("d", ((RSAPrivateKey) k.getPrivate()).getPrivateExponent().toString(16))
                    .commit();
        }
        return ConsolaAdb.abrir(5555, clave("n"), clave("e"), clave("d"), () -> avisar(
                "Acepta el aviso \"¿Permitir depuración?\" (marca \"Permitir siempre\")."));
    }

    private BigInteger clave(String k) { return new BigInteger(datos.getString(k, "0"), 16); }

    private Set<String> borradas() { return new HashSet<>(datos.getStringSet("borradas", new HashSet<>())); }

    private void registrar(String p, boolean agregar) {
        Set<String> s = borradas();
        if (agregar) s.add(p); else s.remove(p);
        datos.edit().putStringSet("borradas", s).commit();
    }

    private void avisar(String s) { runOnUiThread(() -> estado.setText(s)); }

    private void abrirDepuracion() {
        try {
            startActivity(new Intent(Settings.ACTION_APPLICATION_DEVELOPMENT_SETTINGS));
        } catch (ActivityNotFoundException | SecurityException e) {
            startActivity(new Intent(Settings.ACTION_SETTINGS));
        }
    }

    private Button boton(String t, View.OnClickListener l) {
        Button b = new Button(this);
        b.setText(t);
        b.setTextSize(18);
        b.setTextColor(Color.WHITE);
        b.setBackgroundResource(R.drawable.boton);
        b.setPadding(dp(28), dp(12), dp(28), dp(12));
        LinearLayout.LayoutParams p = new LinearLayout.LayoutParams(-2, -2);
        p.setMargins(0, 0, dp(14), dp(14));
        b.setLayoutParams(p);
        b.setOnClickListener(l);
        return b;
    }

    private int dp(int v) { return Math.round(v * getResources().getDisplayMetrics().density); }
}
