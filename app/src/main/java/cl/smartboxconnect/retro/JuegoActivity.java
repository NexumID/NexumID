package cl.smartboxconnect.retro;

import android.app.Activity;
import android.content.*;
import android.content.pm.ActivityInfo;
import android.content.res.Configuration;
import android.graphics.*;
import android.media.*;
import android.os.*;
import android.view.*;
import android.widget.FrameLayout;
import cl.smartboxconnect.retro.nucleo.*;
import cl.smartboxconnect.retro.ui.*;
import java.io.*;
import java.nio.ByteBuffer;
import java.util.concurrent.locks.LockSupport;
import java.util.zip.*;

/** Ejecuta un juego en su propio proceso: al salir se libera toda la memoria del motor. */
public final class JuegoActivity extends Activity implements SurfaceHolder.Callback, MenuPausa.Acciones {
    private static final int NADA = 0, GUARDAR = 1, CARGAR = 2, CONTINUAR = 3, AL_SALIR = 4;
    private Juego juego; private boolean arcade, tv, vibrar, salidaPedida; private String modo, lineas; private File partida, manual; private float opacidad;
    private SurfaceView video; private Encima encima; private Mandos mandos; private final MandoTactil tactil = new MandoTactil(); private MenuPausa menu; private Thread hilo;
    private boolean conMando, parado, velocidad, limitado; private volatile int porciento; private volatile boolean perdida;
    private volatile boolean corre, pausado, listo, puedeGuardar; private volatile int orden, dedos; private volatile String fallo; private boolean menuAbierto, comboSuelto = true, alFrente;

    @Override protected void onCreate(Bundle s) {
        super.onCreate(s); Intent i = getIntent(); juego = new Juego(); juego.id = i.getStringExtra("id"); juego.sistema = Sistema.de(i.getStringExtra("sistema")); String ruta = i.getStringExtra("ruta");
        if (juego.id == null || juego.sistema == null || ruta == null) { finish(); return; }
        juego.titulo = i.getStringExtra("titulo"); juego.completar(); juego.archivo = new File(ruta); arcade = juego.sistema.esArcade(); tv = i.getBooleanExtra("tv", false); modo = i.getStringExtra("imagen"); lineas = i.getStringExtra("lineas"); vibrar = i.getBooleanExtra("vibrar", true); opacidad = i.getFloatExtra("opacidad", .55f);
        partida = new File(i.getStringExtra("partida")); manual = new File(partida.getPath() + ".manual"); if (i.getBooleanExtra("continuar", false)) orden = CONTINUAR;
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON); setVolumeControlStream(AudioManager.STREAM_MUSIC);
        mandos = new Mandos(this, new Runnable() { @Override public void run() { cambioMando(); } }); conMando = mandos.cantidad() > 0; parado = getResources().getConfiguration().orientation == Configuration.ORIENTATION_PORTRAIT; velocidad = i.getBooleanExtra("velocidad", false); limitado = Equipo.limitado(this); orientar(); mandos.preparar(juego.sistema, juego.seisBotones, i.getIntArrayExtra("mapa"));
        menu = new MenuPausa(this, juego, tv); menu.imagen = modo; menu.lineas = lineas;
        FrameLayout f = new FrameLayout(this); f.setBackgroundColor(Color.BLACK); video = new SurfaceView(this); encima = new Encima(this); f.addView(video, new FrameLayout.LayoutParams(1, 1)); f.addView(encima, new FrameLayout.LayoutParams(-1, -1)); setContentView(f); video.getHolder().addCallback(this); Equipo.inmersivo(getWindow());
    }
    @Override public void onWindowFocusChanged(boolean f) { super.onWindowFocusChanged(f); if (f) Equipo.inmersivo(getWindow()); }
    /** Con mando el celular pasa a horizontal para llenar la pantalla; al quitarlo vuelve a como estaba. */
    private void orientar() { setRequestedOrientation(tv || conMando || !parado ? ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE : ActivityInfo.SCREEN_ORIENTATION_SENSOR_PORTRAIT); }
    private void cambioMando() {
        boolean hay = mandos.cantidad() > 0; if (hay != conMando) { conMando = hay; orientar(); if (!hay && listo) { abrirMenu(); menu.mensaje = "Se desconectó el mando"; } else if (hay) { encima.avisar("Mando conectado"); if (menuAbierto) menu.abrir(true); } }
        ajustar();
    }
    private boolean verTactil() { return !tv && mandos.cantidad() == 0; }
    /** Reubica la imagen y muestra u oculta los controles según haya mando. */
    private void ajustar() {
        int w = encima.getWidth(), h = encima.getHeight(); if (w == 0 || h == 0) return; int[] r = Video.cuadro(w, h, juego.vertical, modo, verTactil(), 224);
        FrameLayout.LayoutParams p = (FrameLayout.LayoutParams) video.getLayoutParams(); if (p.leftMargin != r[0] || p.topMargin != r[1] || p.width != r[2] || p.height != r[3]) { p.gravity = Gravity.TOP | Gravity.LEFT; p.leftMargin = r[0]; p.topMargin = r[1]; p.width = r[2]; p.height = r[3]; video.setLayoutParams(p); }
        if (!verTactil()) { tactil.soltarTodo(); dedos = 0; } encima.marco = r; encima.invalidate();
    }

    // ---------- emulación ----------
    @Override public void surfaceCreated(final SurfaceHolder s) {
        if (hilo != null) return; corre = true; final Surface sup = s.getSurface();
        hilo = new Thread(new Runnable() { @Override public void run() { android.os.Process.setThreadPriority(android.os.Process.THREAD_PRIORITY_URGENT_DISPLAY); emular(sup); } }, "emulador"); hilo.start();
    }
    @Override public void surfaceChanged(SurfaceHolder s, int f, int w, int h) { }
    @Override public void surfaceDestroyed(SurfaceHolder s) { if (alFrente && !salidaPedida && !isFinishing()) perdida = true; terminar(); }

    private void emular(Surface sup) {
        AudioTrack audio = null;
        try {
            String nucleo = getApplicationInfo().nativeLibraryDir + (arcade ? "/libmame2016.so" : "/libsupafaust.so");
            if (!NativeCore.open(juego.archivo.getPath(), getFilesDir().getAbsolutePath(), sup, nucleo, arcade)) throw new IOException(explicar(NativeCore.error()));
            int hz = NativeCore.sampleRate(), min = AudioTrack.getMinBufferSize(hz, AudioFormat.CHANNEL_OUT_STEREO, AudioFormat.ENCODING_PCM_16BIT); if (min <= 0) throw new IOException("El equipo no pudo abrir el audio");
            audio = pista(hz, Math.max(min, limitado ? 16384 : 8192)); audio.play(); ByteBuffer pcm = ByteBuffer.allocateDirect(32768); listo = true; refrescar();
            long marcaTiempo = 0; boolean quieto = false; long siguiente = System.nanoTime(); int cuadros = 0;
            while (corre) {
                if (orden != NADA && (orden == GUARDAR || cuadros > (arcade ? 90 : 10))) { int o = orden; orden = NADA; cumplir(o); siguiente = System.nanoTime(); }
                if (pausado) { if (!quieto) { audio.pause(); audio.flush(); quieto = true; } LockSupport.parkNanos(20000000L); continue; }
                if (quieto) { audio.play(); quieto = false; marcaTiempo = 0; siguiente = System.nanoTime(); }
                int n = NativeCore.run(mandos.bits(0) | dedos, mandos.bits(1), pcm); if (n < 0) throw new IOException(explicar(NativeCore.error())); cuadros++;
                pcm.position(0); pcm.limit(Math.min(n, pcm.capacity()));
                while (corre && !pausado && pcm.hasRemaining()) { int e = audio.write(pcm, pcm.remaining(), AudioTrack.WRITE_NON_BLOCKING); if (e < 0) throw new IOException("Se perdió la salida de audio"); if (e == 0) LockSupport.parkNanos(1000000L); }
                pcm.clear(); if (velocidad && cuadros % 120 == 0) { long t = System.nanoTime(); if (marcaTiempo != 0) { porciento = (int) Math.round(120e11 / NativeCore.fps() / (t - marcaTiempo)); refrescar(); } marcaTiempo = t; }
                if (cuadros == 60) { puedeGuardar = NativeCore.stateSize() > 0; }
                long paso = (long) (1e9 / Math.max(20, NativeCore.fps())), ahora = System.nanoTime(); siguiente += paso; long falta = siguiente - ahora; if (falta > 0) LockSupport.parkNanos(falta); else if (falta < -3 * paso) siguiente = ahora;
            }
            if (cuadros > 300 && NativeCore.stateSize() > 0) cumplir(AL_SALIR); // archivo aparte: nunca pisa el guardado manual
        } catch (Throwable e) { fallo = e.getMessage() == null ? "El motor se detuvo" : e.getMessage(); }
        finally {
            if (audio != null) { try { audio.pause(); audio.flush(); } catch (IllegalStateException ignored) { } audio.release(); }
            try { NativeCore.close(); } catch (Throwable ignored) { }
            runOnUiThread(new Runnable() { @Override public void run() { cerrar(); } });
        }
    }
    private static AudioTrack pista(int hz, int bytes) throws IOException {
        AudioTrack a = new AudioTrack(new AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_GAME).setContentType(AudioAttributes.CONTENT_TYPE_MUSIC).build(), new AudioFormat.Builder().setSampleRate(hz).setEncoding(AudioFormat.ENCODING_PCM_16BIT).setChannelMask(AudioFormat.CHANNEL_OUT_STEREO).build(), bytes, AudioTrack.MODE_STREAM, AudioManager.AUDIO_SESSION_ID_GENERATE);
        if (a.getState() != AudioTrack.STATE_INITIALIZED) { a.release(); throw new IOException("El equipo no pudo abrir el audio"); } return a;
    }
    private String explicar(String e) { return arcade ? "No abrió: el ROMset debe ser de MAME 0.174 y estar completo" : e == null || e.isEmpty() ? "El juego no se pudo abrir" : e; }
    private void cumplir(int o) {
        String m; try { if (o == GUARDAR || o == AL_SALIR) { guardarEstado(o == GUARDAR ? manual : partida); m = "Partida guardada"; } else { cargarEstado(o == CARGAR ? manual : partida); m = "Partida cargada"; } } catch (IOException e) { m = e.getMessage(); } catch (OutOfMemoryError e) { m = "No hay memoria suficiente"; }
        final String t = m; runOnUiThread(new Runnable() { @Override public void run() { menu.mensaje = t; menu.hayPartida = manual.isFile(); if (menuAbierto) menu.armar(); else encima.avisar(t); encima.invalidate(); } });
    }
    private void guardarEstado(File f) throws IOException {
        int n = NativeCore.stateSize(); if (n <= 0) throw new IOException("Este juego no permite guardar"); ByteBuffer b = ByteBuffer.allocateDirect(n); if (!NativeCore.state(b, false)) throw new IOException("No se pudo guardar la partida");
        File t = new File(f.getPath() + ".tmp"); b.clear();
        try (DataOutputStream o = new DataOutputStream(new BufferedOutputStream(new DeflaterOutputStream(new FileOutputStream(t), new Deflater(1)), 65536))) { o.writeUTF("SBC4"); o.writeUTF(NativeCore.identidad(arcade)); o.writeUTF(juego.id); o.writeInt(n); byte[] k = new byte[65536]; while (b.hasRemaining()) { int c = Math.min(k.length, b.remaining()); b.get(k, 0, c); o.write(k, 0, c); } }
        if (!t.renameTo(f)) { t.delete(); throw new IOException("No se pudo guardar la partida"); }
    }
    private void cargarEstado(File f) throws IOException {
        if (!f.isFile()) throw new IOException("No hay partida guardada"); int n = NativeCore.stateSize();
        try (DataInputStream i = new DataInputStream(new BufferedInputStream(new InflaterInputStream(new FileInputStream(f)), 65536))) {
            if (!i.readUTF().equals("SBC4") || !i.readUTF().equals(NativeCore.identidad(arcade)) || !i.readUTF().equals(juego.id) || i.readInt() != n || n <= 0) throw new IOException("La partida es de otra versión"); ByteBuffer b = ByteBuffer.allocateDirect(n); byte[] k = new byte[65536]; while (b.hasRemaining()) { int c = Math.min(k.length, b.remaining()); i.readFully(k, 0, c); b.put(k, 0, c); } b.clear(); if (!NativeCore.state(b, true)) throw new IOException("No se pudo cargar la partida");
        }
    }
    private void refrescar() { runOnUiThread(new Runnable() { @Override public void run() { encima.invalidate(); } }); }

    // ---------- salida ----------
    private void terminar() { corre = false; pausado = false; Thread t = hilo; if (t != null) try { LockSupport.unpark(t); t.join(4000); } catch (InterruptedException ignored) { } }
    private void cerrar() { if (isFinishing()) return; Intent r = new Intent().putExtra("fallo", fallo).putExtra("imagen", modo).putExtra("lineas", lineas).putExtra("reabrir", perdida && fallo == null).putExtra("id", juego.id); setResult(RESULT_OK, r); finish(); }
    @Override protected void onResume() { super.onResume(); alFrente = true; }
    @Override protected void onPause() { super.onPause(); alFrente = false; if (listo && !salidaPedida) abrirMenu(); }
    @Override protected void onDestroy() { if (mandos != null) mandos.cerrar(); terminar(); super.onDestroy(); if (isFinishing()) android.os.Process.killProcess(android.os.Process.myPid()); }

    // ---------- menú ----------
    private void abrirMenu() { if (menuAbierto || !listo) return; menuAbierto = true; pausado = true; mandos.soltar(); tactil.soltarTodo(); dedos = 0; menu.puedeGuardar = puedeGuardar; menu.hayPartida = manual.isFile(); menu.abrir(tv || mandos.cantidad() > 0); encima.invalidate(); }
    @Override public void continuar() { menuAbierto = false; mandos.soltar(); pausado = false; encima.invalidate(); }
    @Override public void guardar() { orden = GUARDAR; } @Override public void cargar() { orden = CARGAR; }
    @Override public void salir() { salidaPedida = true; menu.mensaje = "Guardando…"; encima.invalidate(); corre = false; pausado = false; }
    @Override public void imagen() { modo = modo.equals("Original") ? "Píxel exacto" : modo.equals("Píxel exacto") ? "Pantalla completa" : "Original"; menu.imagen = modo; ajustar(); }
    @Override public void lineas() { lineas = lineas.equals("No") ? "Suaves" : lineas.equals("Suaves") ? "Marcadas" : "No"; menu.lineas = lineas; encima.invalidate(); }

    @Override public boolean dispatchKeyEvent(KeyEvent e) {
        int k = e.getKeyCode(); boolean baja = e.getAction() == KeyEvent.ACTION_DOWN;
        if (menuAbierto) { Pantalla.Tecla t = Teclas.de(k); if (t == null) return super.dispatchKeyEvent(e); if (baja && (e.getRepeatCount() == 0 || t.ordinal() < 4)) { menu.tecla(t); encima.invalidate(); } return true; }
        if (k == KeyEvent.KEYCODE_BACK || k == KeyEvent.KEYCODE_MENU || k == KeyEvent.KEYCODE_BUTTON_MODE || k == KeyEvent.KEYCODE_ESCAPE) { if (!baja && !listo) { salidaPedida = true; corre = false; } else if (!baja) abrirMenu(); return true; }
        if (mandos.tecla(e)) { if (mandos.pausa()) { if (comboSuelto) abrirMenu(); comboSuelto = false; } else comboSuelto = true; return true; } return super.dispatchKeyEvent(e);
    }
    @Override public boolean dispatchGenericMotionEvent(MotionEvent e) { return !menuAbierto && mandos.movimiento(e) || super.dispatchGenericMotionEvent(e); }

    /** Capa sobre el juego: controles, líneas de TV, pausa y avisos. Solo se redibuja cuando algo cambia. */
    private final class Encima extends View {
        LienzoAndroid g; int[] marco; private float k = 1; private String aviso = ""; private long hasta; private final Paint raya = new Paint();
        Encima(Context c) { super(c); setFocusable(true); setFocusableInTouchMode(true); }
        void avisar(String t) { aviso = t; hasta = SystemClock.uptimeMillis() + 2200; invalidate(); postInvalidateDelayed(2300); }
        @Override protected void onSizeChanged(int w, int h, int a, int b) { k = Equipo.escala(w, h, getResources().getDisplayMetrics().density, tv); g = new LienzoAndroid(getContext(), k, null); tactil.armar(juego.sistema, juego.seisBotones, w / k, h / k); menu.medida(w / k, h / k); post(new Runnable() { @Override public void run() { ajustar(); } }); }
        @Override protected void onDraw(Canvas c) {
            if (g == null) return; float w = getWidth() / k, h = getHeight() / k;
            if (listo && marco != null && !lineas.equals("No")) { float paso = marco[3] / 224f; raya.setColor(lineas.equals("Suaves") ? 0x38000000 : 0x70000000); if (paso >= 2) for (int i = 0; i < 224; i++) c.drawRect(marco[0], marco[1] + (i + .55f) * paso, marco[0] + marco[2], marco[1] + (i + 1) * paso, raya); }
            g.en(c); boolean sigue = false;
            if (!listo) { g.rect(0, 0, w, h, Pantalla.FONDO); g.recurso("boxi", w / 2 - 60, h / 2 - 110, 120, 120); g.texto(Pantalla.corta(g, juego.titulo, 19, true, w - 40), w / 2, h / 2 + 44, 19, Pantalla.TEXTO, true, Lienzo.CENTRO); g.texto(arcade ? "Cargando… puede tardar unos segundos" : "Cargando…", w / 2, h / 2 + 70, 14, Pantalla.SUAVE, false, Lienzo.CENTRO); }
            else if (menuAbierto) sigue = menu.dibujar(g); else if (verTactil()) tactil.dibujar(g, opacidad);
            if (velocidad && listo && !menuAbierto && porciento > 0) { String v = porciento + "%"; g.redondo(8, 8, 58, 26, 13, 0xB0040A18); g.texto(v, 37, 26, 14, porciento >= 97 ? 0xFF35E0B0 : porciento >= 85 ? 0xFFFFC23D : 0xFFFF5A4F, true, Lienzo.CENTRO); }
            if (SystemClock.uptimeMillis() < hasta && !menuAbierto) { float a = g.ancho(aviso, 15, true) + 36; g.redondo(w / 2 - a / 2, 52, a, 36, 18, 0xE0123B78); g.texto(aviso, w / 2, 75.5f, 15, 0xFFFFFFFF, true, Lienzo.CENTRO); }
            g.fin(); if (sigue) postInvalidateOnAnimation();
        }
        @Override public boolean onTouchEvent(MotionEvent e) {
            int a = e.getActionMasked(), i = e.getActionIndex(); if (!listo) return true;
            if (menuAbierto) { menu.toque(a == MotionEvent.ACTION_DOWN ? 0 : a == MotionEvent.ACTION_UP ? 2 : a == MotionEvent.ACTION_CANCEL ? 3 : 1, e.getX() / k, e.getY() / k); invalidate(); return true; }
            if (!verTactil()) { if (a == MotionEvent.ACTION_UP) abrirMenu(); return true; } int antes = dedos;
            if (a == MotionEvent.ACTION_DOWN || a == MotionEvent.ACTION_POINTER_DOWN) { if (tactil.dedo(e.getPointerId(i), e.getX(i) / k, e.getY(i) / k, true)) { abrirMenu(); return true; } }
            else if (a == MotionEvent.ACTION_MOVE) for (int n = 0; n < e.getPointerCount(); n++) tactil.dedo(e.getPointerId(n), e.getX(n) / k, e.getY(n) / k, false);
            else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) tactil.soltarTodo(); else if (a == MotionEvent.ACTION_POINTER_UP) tactil.suelta(e.getPointerId(i));
            dedos = tactil.bits(); if (dedos != antes) { invalidate(); if (vibrar && (dedos & ~antes) != 0) performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY); } return true;
        }
    }
}
