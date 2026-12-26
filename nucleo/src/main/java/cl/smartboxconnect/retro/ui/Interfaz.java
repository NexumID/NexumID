package cl.smartboxconnect.retro.ui;

import cl.smartboxconnect.retro.nucleo.*;
import java.util.*;

/** Biblioteca de juegos: menú lateral en TV y horizontal, barra inferior en celular vertical. */
public final class Interfaz extends Pantalla {
    public interface Anfitrion {
        void jugar(Juego j, boolean continuar); void descargar(Juego j); void cancelar(); void instalar(Catalogo.Pack p);
        void importar(); void importarUsb(); void buscar(String actual); void actualizar(); void ajuste(String clave, String valor); void licencias(); void buscarVersion(); void mapear(int[] teclas);
    }
    public enum Seccion {
        INICIO("Inicio", Pixel.INICIO, NEON, null), NEOGEO("Neo Geo", Pixel.NEOGEO, Sistema.NEOGEO.color, Sistema.NEOGEO), ARCADE("Arcade", Pixel.ARCADE, Sistema.ARCADE.color, Sistema.ARCADE),
        SNES("SNES", Pixel.SNES, Sistema.SNES.color, Sistema.SNES), FAVORITOS("Favoritos", Pixel.CORAZON, 0xFFFF7A9C, null), AJUSTES("Ajustes", Pixel.AJUSTES, CIAN, null);
        final String nombre, icono; final int color; final Sistema sistema;
        Seccion(String n, String i, int c, Sistema s) { nombre = n; icono = i; color = c; sistema = s; }
    }
    private static final class Grupo { String titulo; float y; Grupo(String t, float y) { titulo = t; this.y = y; } }
    private final Anfitrion a; private final Biblioteca b; public final Map<String, String> ajustes; public boolean tv; public int mandos;
    public String version = "4"; public Seccion seccion = Seccion.INICIO; public Juego hoja; public String busqueda = ""; private final List<Grupo> grupos = new ArrayList<>();
    private String aviso = ""; private long avisoHasta; private String descargaId = ""; private float descarga; private String descargaTexto = ""; public String ocupado = "";
    private String focoLista = "", focoAntes = ""; private boolean vertical; private float riel; private long cambio;
    public static final String[] BOTONES = {"A (abajo)", "B (derecha)", "X (izquierda)", "Y (arriba)", "L", "R", "SELECT / COIN", "START"}; private int[] mapa; private int mapaPaso = -1;

    public Interfaz(Anfitrion a, Biblioteca b, Map<String, String> ajustes, boolean tv) { this.a = a; this.b = b; this.ajustes = ajustes; this.tv = tv; mostrarFoco = tv; }
    public String ajuste(String k, String def) { String v = ajustes.get(k); return v == null ? def : v; }

    // ---------- estado que llega desde la app ----------
    public void avisar(String t, long ahora) { aviso = t; avisoHasta = ahora + 4200; }
    public void progreso(String id, String texto, float p) { descargaId = id; descargaTexto = texto; descarga = p; if (id.isEmpty()) armar(); }
    public boolean descargando(Juego j) { return !descargaId.isEmpty() && j.id.equals(descargaId); }
    public void cambioBiblioteca() { if (hoja != null) for (Juego j : b.todos()) if (j.id.equals(hoja.id)) { hoja = j; break; } armar(); }
    public void buscar(String q) { busqueda = q.trim(); seccion = Seccion.INICIO; hoja = null; desp = 0; foco = ""; armar(); }
    public void ir(Seccion s) { if (seccion == s && busqueda.isEmpty()) return; seccion = s; busqueda = ""; desp = 0; focoLista = ""; cambio = 0; armar(); }

    // ---------- armado ----------
    @Override public void armar() {
        if (W == 0) return; nodos.clear(); grupos.clear(); vertical = H > W;
        if (mapaPaso >= 0) return;
        if (hoja != null) { armarHoja(); return; }
        riel = vertical ? 0 : 84;
        Seccion[] ss = Seccion.values();
        for (int i = 0; i < ss.length; i++) {
            final Seccion s = ss[i]; float p = vertical ? W / ss.length : Math.min(72, (H - 84) / ss.length);
            if (vertical) nodo("s:" + s, i * p + 3, H - 62, p - 6, 56, () -> ir(s)); else nodo("s:" + s, 8, 74 + i * p, 68, p - 8, () -> { ir(s); if (tv) entrar(); });
        }
        topeY = vertical ? 142 : (H < 430 ? 98 : 132); altoVisible = H - topeY - (vertical ? 68 : tv ? 34 : 0); float x = riel + (vertical ? 14 : 22), ancho = W - x - (vertical ? 14 : 24);
        if (vertical) { nodo("buscar", W - 98, 12, 40, 40, () -> a.buscar(busqueda)); nodo("cargar", W - 52, 12, 40, 40, a::importar); }
        else { nodo("buscar", W - 156, 16, 60, 34, () -> a.buscar(busqueda)); nodo("cargar", W - 86, 16, 62, 34, a::importar); }
        if (seccion == Seccion.AJUSTES) armarAjustes(x, ancho); else armarJuegos(x, ancho);
        limitar(); asegurarFoco("s:" + seccion);
    }
    private void entrar() { for (Nodo n : nodos) if (n.movil) { foco = focoLista.isEmpty() ? n.id : focoLista; if (actual() == null) foco = n.id; ver(actual()); return; } }

    private void armarJuegos(float x, float ancho) {
        float y = topeY + 8; int col = vertical ? 3 : Math.max(4, (int) (ancho / (H < 430 ? 112 : 132))); float sep = vertical ? 10 : 16, w = (ancho - sep * (col - 1)) / col, h = w * 1.34f;
        List<Object[]> g = new ArrayList<>();
        if (!busqueda.isEmpty()) g.add(new Object[]{"Resultados de \"" + busqueda + "\"", b.buscar(busqueda), "b"});
        else if (seccion == Seccion.FAVORITOS) g.add(new Object[]{"", b.favoritos(), "f"});
        else if (seccion.sistema != null) g.add(new Object[]{"", b.de(seccion.sistema), "t"});
        else {
            List<Juego> r = b.recientes(col), fav = b.favoritos(); if (!r.isEmpty()) g.add(new Object[]{"Seguir jugando", r, "r"});
            if (!fav.isEmpty()) g.add(new Object[]{"Favoritos", fav.size() > col ? fav.subList(0, col) : fav, "f"});
            if (!b.catalogo.packs.isEmpty()) g.add(new Object[]{"Packs en GitHub", b.catalogo.packs, "p"}); g.add(new Object[]{"Todos los juegos", b.todos(), "t"});
        }
        for (Object[] o : g) {
            List<?> l = (List<?>) o[1]; if (l.isEmpty()) continue; if (!((String) o[0]).isEmpty()) { grupos.add(new Grupo((String) o[0], y + 14)); y += 28; }
            if (o[2].equals("p")) {
                for (Object q : l) { final Catalogo.Pack p = (Catalogo.Pack) q; Nodo n = nodo("p:" + p.url, x, y, ancho, 52, () -> a.instalar(p)); n.movil = true; n.dato = p; y += 60; } y += 10; continue;
            }
            for (int i = 0; i < l.size(); i++) { final Juego j = (Juego) l.get(i); Nodo n = nodo("j:" + o[2] + j.id, x + (i % col) * (w + sep), y + (i / col) * (h + sep), w, h, () -> abrir(j)); n.movil = true; n.dato = j; }
            y += ((l.size() + col - 1) / col) * (h + sep) + 12;
        }
        if (grupos.isEmpty() && y == topeY + 8 || b.todos().isEmpty()) { // vacío
            float cx = x + ancho / 2, bw = Math.min(300, ancho), by = topeY + Math.min(altoVisible * .62f, 230);
            if (busqueda.isEmpty() && seccion != Seccion.FAVORITOS) { nodo("v1", cx - bw / 2, by, bw, 46, a::importar); nodo("v2", cx - bw / 2, by + 54, bw, 46, a::actualizar); }
        }
        despMax = y - topeY - altoVisible + 10;
    }
    private void fila(String id, float x, float w, float[] y, String titulo, String valor, Runnable r) { Nodo n = nodo(id, x, y[0], w, 46, r); n.movil = true; n.dato = new String[]{titulo, valor}; y[0] += 53; }
    private void rotar(String k, String def, String... op) { int i = Arrays.asList(op).indexOf(ajuste(k, def)); String v = op[(i + 1) % op.length]; ajustes.put(k, v); a.ajuste(k, v); armar(); }
    private void armarAjustes(float x, float ancho) {
        final float w = Math.min(ancho, 640); float[] y = {topeY + 8};
        y[0] = titulo("Juegos", y[0]);
        fila("a1", x, w, y, "Actualizar catálogo de GitHub", b.catalogo.juegos.size() + (b.catalogo.juegos.size() == 1 ? " juego" : " juegos"), a::actualizar);
        fila("a2", x, w, y, "Cargar ZIP, juego o BIOS", "Elegir archivo", a::importar);
        fila("a3", x, w, y, "Buscar ZIP en USB y Descargas", "", a::importarUsb);
        fila("a4", x, w, y, "BIOS de Neo Geo", b.tieneBios("neogeo") ? "Lista" : b.catalogo.biosNeoGeo != null ? "Descargar automáticamente" : "Falta: cárgala una vez", () -> { if (b.catalogo.biosNeoGeo != null && !b.tieneBios("neogeo")) a.actualizar(); else a.importar(); });
        fila("a5", x, w, y, "Buscar carátulas en internet", ajuste("caratulas", "Sí"), () -> rotar("caratulas", "Sí", "Sí", "No"));
        y[0] = titulo("Pantalla", y[0] + 8);
        fila("a6", x, w, y, "Modo", ajuste("modo", "Automático"), () -> rotar("modo", "Automático", "Automático", "TV", "Celular"));
        fila("a7", x, w, y, "Imagen del juego", ajuste("imagen", "Original"), () -> rotar("imagen", "Original", "Original", "Píxel exacto", "Pantalla completa"));
        fila("a8", x, w, y, "Líneas de TV antigua", ajuste("lineas", "No"), () -> rotar("lineas", "No", "No", "Suaves", "Marcadas"));
        fila("a9", x, w, y, "Animaciones", ajuste("animar", "Sí"), () -> { rotar("animar", "Sí", "Sí", "No"); animar = ajuste("animar", "Sí").equals("Sí"); });
        y[0] = titulo("Controles", y[0] + 8);
        fila("b1", x, w, y, "Configurar mando", mandos == 0 ? "Conecta uno" : mandos == 1 ? "1 conectado" : mandos + " conectados", () -> { if (mandos == 0) avisar("Conecta un mando USB o Bluetooth", System.currentTimeMillis()); else { mapa = new int[BOTONES.length]; mapaPaso = 0; armar(); } });
        fila("b2", x, w, y, "Transparencia de botones táctiles", ajuste("tactil", "Media"), () -> rotar("tactil", "Media", "Baja", "Media", "Alta"));
        fila("b3", x, w, y, "Vibrar al tocar", ajuste("vibrar", "Sí"), () -> rotar("vibrar", "Sí", "Sí", "No"));
        fila("b5", x, w, y, "Mostrar velocidad del juego", ajuste("velocidad", "No"), () -> rotar("velocidad", "No", "No", "Sí"));
        fila("b6", x, w, y, "Buscar actualización", "Versión " + version, a::buscarVersion);
        fila("b4", x, w, y, "Licencias y código fuente", "", a::licencias);
        despMax = y[0] - topeY - altoVisible + 10;
    }
    private float titulo(String t, float y) { grupos.add(new Grupo(t, y + 14)); return y + 28; }

    private boolean porBorrar;
    private void abrir(Juego j) { porBorrar = false; focoAntes = foco; hoja = j; foco = ""; armar(); }
    private float hx, hy, hw, hh;
    private void armarHoja() {
        final Juego j = hoja; List<Object[]> l = new ArrayList<>(); String bios = b.biosFaltante(j);
        if (descargando(j)) l.add(new Object[]{"Cancelar descarga", null, (Runnable) a::cancelar});
        else if (!j.instalado()) l.add(new Object[]{"Descargar", Pixel.BAJAR, (Runnable) () -> a.descargar(j)});
        else if (bios != null) { if (bios.equals("neogeo") && b.catalogo.biosNeoGeo != null) l.add(new Object[]{"Descargar BIOS de Neo Geo", Pixel.MAS, (Runnable) a::actualizar}); else l.add(new Object[]{bios.equals("neogeo") ? "Cargar BIOS de Neo Geo" : "Cargar qsound.zip", Pixel.MAS, (Runnable) a::importar}); }
        else { if (b.partida(j).isFile()) l.add(new Object[]{"Continuar partida", Pixel.FLECHA, (Runnable) () -> a.jugar(j, true)}); l.add(new Object[]{b.partida(j).isFile() ? "Empezar de nuevo" : "Jugar", Pixel.FLECHA, (Runnable) () -> a.jugar(j, false)}); }
        l.add(new Object[]{j.favorito ? "Quitar de favoritos" : "Agregar a favoritos", Pixel.CORAZON, (Runnable) () -> { b.favorito(j, !j.favorito); armar(); }});
        if (j.instalado()) l.add(new Object[]{porBorrar ? "Toca otra vez para borrar" : "Borrar del equipo", null, (Runnable) () -> { if (!porBorrar) { porBorrar = true; armar(); return; } porBorrar = false; b.borrar(j); hoja = null; for (Juego q : b.todos()) if (q.id.equals(j.id)) hoja = q; foco = hoja == null ? focoAntes : ""; armar(); }});
        float bw, x, y; int n = l.size();
        if (vertical) { hw = W; hh = Math.min(H * .86f, 238 + n * 54); hx = 0; hy = H - hh; x = 18; bw = W - 36; y = hy + 212; }
        else { hw = Math.min(430, W * .52f); hh = H; hx = W - hw; hy = 0; x = hx + 28; bw = hw - 56; float bh = n * 54; y = Math.max(H < 430 ? 150 : 236, H - bh - 24); if (y + bh > H - 6) y = H - bh - 6; }
        for (int i = 0; i < n; i++) { Nodo d = nodo("h" + i, x, y + i * 54, bw, 46, (Runnable) l.get(i)[2]); d.dato = l.get(i); }
        asegurarFoco("h0");
    }

    // ---------- control ----------
    @Override protected boolean volver() {
        if (mapaPaso >= 0) { mapaPaso = -1; armar(); return true; }
        if (hoja != null) { hoja = null; foco = focoAntes; armar(); return true; }
        if (!busqueda.isEmpty()) { buscar(""); return true; }
        Nodo n = actual(); if (tv && n != null && n.movil) { foco = "s:" + seccion; return true; }
        if (seccion != Seccion.INICIO) { ir(Seccion.INICIO); foco = "s:INICIO"; return true; } return false;
    }
    @Override protected Nodo destino(Nodo de, Nodo a, Tecla t) {
        if (de.id.startsWith("v") && !vertical && t == Tecla.IZQ) for (Nodo n : nodos) if (n.id.equals("s:" + seccion)) return n;
        if (de.id.startsWith("s:") && !vertical && t == Tecla.DER) for (Nodo n : nodos) if (n.id.equals("v1")) return n;
        if (a == null) return null;
        if (de.movil && !vertical && t == Tecla.IZQ && a.id.startsWith("s:")) { focoLista = de.id; for (Nodo n : nodos) if (n.id.equals("s:" + seccion)) return n; }
        if (de.id.startsWith("s:") && !vertical && t == Tecla.DER) { Nodo primero = null; for (Nodo n : nodos) if (n.movil) { if (primero == null) primero = n; if (n.id.equals(focoLista)) return n; } if (primero != null) return primero; }
        return a;
    }
    @Override protected void alEnfocar(Nodo n) { if (mostrarFoco && n.id.startsWith("s:")) { String f = n.id; ir(Seccion.valueOf(n.id.substring(2))); foco = f; } }
    @Override protected void extra(Nodo n) { if (n.dato instanceof Juego) { Juego j = (Juego) n.dato; b.favorito(j, !j.favorito); if (seccion == Seccion.FAVORITOS || seccion == Seccion.INICIO) armar(); } }
    @Override protected void fuera() { if (hoja != null) { hoja = null; foco = focoAntes; armar(); } }
    public boolean mapeando() { return mapaPaso >= 0; }
    /** Recibe el código crudo del botón presionado mientras se configura el mando. */
    public void capturar(int codigo) { for (int i = 0; i < mapaPaso; i++) if (mapa[i] == codigo) return; mapa[mapaPaso++] = codigo; if (mapaPaso == BOTONES.length) { mapaPaso = -1; a.mapear(mapa); armar(); } }

    // ---------- dibujo ----------
    public boolean dibujar(Lienzo g, long ahora) {
        boolean sigue = moverFoco(); if (cambio == 0) cambio = ahora; float t = animar ? Math.min(1, (ahora - cambio) / 450f) : 1; if (t < 1) sigue = true;
        fondo(g, 1 - (1 - t) * (1 - t));
        if (mapaPaso >= 0) { dibujarMapa(g); return sigue; }
        dibujarCabecera(g);
        List<Nodo> lista = nodos; Juego h = hoja;
        if (h != null) { // detrás de la hoja se sigue viendo la biblioteca
            String f = foco; hoja = null; armarSinFoco(); dibujarLista(g, false); dibujarMenu(g); hoja = h; foco = f; nodos.clear(); armarHoja(); g.rect(0, 0, W, H, 0xB0030813); dibujarHoja(g, h); marco(g, 8);
        } else { dibujarLista(g, true); dibujarMenu(g); Nodo n = actual(); if (n != null && !n.movil) marco(g, 8); }
        if (!ocupado.isEmpty()) pastilla(g, ocupado, true); else if (ahora < avisoHasta) { pastilla(g, aviso, false); }
        return sigue || !ocupado.isEmpty() && false;
    }
    /** Milisegundos hasta que el aviso deba desaparecer, o 0. */
    public long esperar(long ahora) { return Math.max(0, avisoHasta - ahora); }
    private void armarSinFoco() { String f = foco; float d = desp; armar(); foco = f; desp = d; limitar(); }

    private void fondo(Lienzo g, float t) {
        g.degradado(0, 0, W, H, 0, 0xFF07132B, FONDO, true); int c = seccion.color; float alto = vertical ? 132 : topeY - 6; // barras de barrido con el color de la consola
        for (int i = 0; i < 11; i++) { float k = i / 10f, y = alto * (.12f + k * .88f); float w = W * Math.min(1, t * 1.4f - k * .4f); if (w <= 0) continue; float gr = 1.2f + k * k * 7; g.degradado(0, y - gr, w, gr, 0, Pixel.alfa(c, .04f + k * .13f), Pixel.alfa(c, 0), false); }
    }
    private void dibujarCabecera(Lienzo g) {
        float x = riel + (vertical ? 16 : 22); Nodo n = actual(); Juego j = hoja == null && n != null && mostrarFoco && n.dato instanceof Juego ? (Juego) n.dato : null; boolean bajo = !vertical && H < 430;
        if (vertical) { g.recurso("boxi", 10, 8, 48, 48); Pixel.texto(g, "RETRO", 64, 20, 3.2f, 0xFFFFFFFF, 0xFF9CC9F5, 0xFF0B5FC0); }
        String t = busqueda.isEmpty() ? seccion == Seccion.SNES ? "Super Nintendo" : seccion == Seccion.INICIO && !vertical ? "Smart Box Retro" : seccion.nombre : "Buscar"; float p = vertical ? 3.4f : bajo ? 3.4f : 4.6f; float y = vertical ? 74 : 20;
        while (Pixel.ancho(t, p) > W - x - (vertical ? 16 : 190)) p -= .2f; Pixel.texto(g, t, x, y, p, 0xFFFFFFFF, Pixel.mezcla(0xFFC9DDF5, seccion.color, .55f), Pixel.mezcla(0xFF050B1A, seccion.color, .45f));
        String s; if (j != null) { StringBuilder q = new StringBuilder(j.titulo); if (!j.anio.isEmpty()) q.append("  ·  ").append(j.anio); if (!j.fabricante.isEmpty()) q.append("  ·  ").append(j.fabricante); s = q.toString(); }
        else if (seccion == Seccion.AJUSTES) s = "Versión " + version + "  ·  " + tamano(b.espacioUsado()) + " en juegos";
        else { int total = 0, inst = 0; for (Juego q : busqueda.isEmpty() ? seccion.sistema != null ? b.de(seccion.sistema) : seccion == Seccion.FAVORITOS ? b.favoritos() : b.todos() : b.buscar(busqueda)) { total++; if (q.instalado()) inst++; } s = total == 0 ? "Sin juegos todavía" : (total == 1 ? "1 juego" : total + " juegos") + "  ·  " + inst + (inst == 1 ? " listo para jugar" : " listos para jugar"); }
        g.texto(corta(g, s, j != null && !vertical ? 17 : 14, j != null, W - x - 20), x, vertical ? 122 : bajo ? 74 : 88, j != null && !vertical ? 17 : 14, j != null ? TEXTO : SUAVE, j != null, Lienzo.IZQ);
        if (!vertical && !bajo) { String e = j == null ? "" : estado(j); if (!e.isEmpty()) g.texto(e, x, 110, 14, j.instalado() ? Sistema.SNES.color : CIAN, false, Lienzo.IZQ); }
    }
    private String estado(Juego j) { String f = b.biosFaltante(j); return descargando(j) ? descargaTexto : !j.instalado() ? "En GitHub" + (j.bytes > 0 ? "  ·  " + tamano(j.bytes) : "") : f != null ? "Falta " + (f.equals("neogeo") ? "la BIOS de Neo Geo" : "qsound.zip") : "Listo para jugar"; }
    public static String tamano(long n) { return n < 1 << 20 ? Math.max(1, n >> 10) + " KB" : n < 1 << 30 ? String.format(Locale.ROOT, "%.0f MB", n / 1048576f) : String.format(Locale.ROOT, "%.1f GB", n / 1073741824f).replace('.', ','); }

    private void dibujarMenu(Lienzo g) {
        if (vertical) g.degradado(0, H - 92, W, 92, 0, 0x00040A18, 0xFF040A18, true); else { g.degradado(0, 0, 84, H, 0, 0xFF0A1732, 0xFF060E20, true); g.recurso("boxi", 15, 8, 54, 54); }
        if (vertical) { g.rect(0, H - 66, W, 66, 0xFF081226); g.rect(0, H - 66, W, 1, LINEA); }
        for (Nodo n : nodos) {
            if (n.id.startsWith("s:")) {
                Seccion s = Seccion.valueOf(n.id.substring(2)); boolean si = s == seccion && busqueda.isEmpty(); if (si) g.redondo(n.x, n.y, n.w, n.h, 8, Pixel.alfa(s.color, .20f));
                float ti = Math.min(24, n.h - 24); Pixel.icono(g, s.icono, n.x + n.w / 2 - ti / 2, n.y + (n.h - ti - 15) / 2, ti, si ? s.color : 0xFF6F88B0); g.texto(s.nombre, n.x + n.w / 2, n.y + (n.h - ti - 15) / 2 + ti + 13, vertical ? 10.5f : 11.5f, si ? TEXTO : SUAVE, si, Lienzo.CENTRO);
            } else if (n.id.equals("buscar") || n.id.equals("cargar")) { g.redondo(n.x, n.y, n.w, n.h, 8, 0xC0142A55); Pixel.icono(g, n.id.equals("buscar") ? Pixel.LUPA : Pixel.MAS, n.x + n.w / 2 - 9, n.y + n.h / 2 - 9, 18, CIAN); }
        }
        if (tv && !vertical && hoja == null) { float y = H - 11, x = W - 24; x = pista(g, "Favorito", "Y", x, y); x = pista(g, "Volver", "B", x, y); pista(g, "Abrir", "A", x, y); }
    }
    private float pista(Lienzo g, String t, String bt, float x, float y) { g.texto(t, x, y, 13, SUAVE, false, Lienzo.DER); x -= g.ancho(t, 13, false) + 15; g.circulo(x, y - 4.5f, 9, PANEL2); g.texto(bt, x, y, 12, CIAN, true, Lienzo.CENTRO); return x - 24; }

    private void dibujarLista(Lienzo g, boolean foco) {
        g.guardar(); g.recortar(riel, topeY, W - riel, altoVisible); g.guardar(); g.mover(0, -desp); float a0 = topeY + desp - 40, a1 = topeY + desp + altoVisible + 40;
        for (Grupo q : grupos) if (q.y > a0 && q.y < a1) g.texto(q.titulo, riel + (vertical ? 14 : 22), q.y, 15, TEXTO, true, Lienzo.IZQ);
        for (Nodo n : nodos) {
            if (!n.movil || n.y + n.h < a0 || n.y > a1) continue;
            if (n.dato instanceof Juego) tarjeta(g, n, (Juego) n.dato);
            else if (n.dato instanceof Catalogo.Pack) { Catalogo.Pack p = (Catalogo.Pack) n.dato; boton(g, n, Pixel.BAJAR, p.nombre, p.bytes > 0 ? tamano(p.bytes) : "Instalar", false); }
            else if (n.dato instanceof String[]) { String[] s = (String[]) n.dato; g.redondo(n.x, n.y, n.w, n.h, 8, enfocado(n) ? 0xFF16386F : 0xD00C1C3D); float m = s[1].isEmpty() ? 0 : g.ancho(s[1], 14, false) + 14; g.texto(corta(g, s[0], 15, false, n.w - 32 - m), n.x + 16, n.y + 28, 15, TEXTO, false, Lienzo.IZQ); g.texto(s[1], n.x + n.w - 16, n.y + 28, 14, CIAN, false, Lienzo.DER); }
        }
        g.restaurar(); Nodo n = actual(); if (foco && n != null && n.movil) marco(g, 8);
        if (seccion != Seccion.AJUSTES && !hayMovil()) vacio(g);
        g.restaurar(); for (Nodo v : nodos) if (v.id.equals("v1")) boton(g, v, Pixel.MAS, "Cargar juegos", null, true); else if (v.id.equals("v2")) boton(g, v, Pixel.BAJAR, "Traer catálogo de GitHub", null, false);
    }
    private boolean hayMovil() { for (Nodo n : nodos) if (n.movil) return true; return false; }
    private void vacio(Lienzo g) {
        float cx = riel + (W - riel) / 2, y = topeY + Math.min(altoVisible * .06f, 24), m = Math.min(110, altoVisible * .30f); g.recurso("boxi", cx - m / 2, y, m, m);
        String t = !busqueda.isEmpty() ? "No hay juegos con ese nombre" : seccion == Seccion.FAVORITOS ? "Todavía no tienes favoritos" : "Aquí van tus juegos", s = !busqueda.isEmpty() ? "Prueba con otra palabra." : seccion == Seccion.FAVORITOS ? "Abre un juego y agrégalo a favoritos." : "Carga un ZIP o trae el catálogo.";
        g.texto(t, cx, y + m + 24, 19, TEXTO, true, Lienzo.CENTRO); g.texto(s, cx, y + m + 46, 14, SUAVE, false, Lienzo.CENTRO);
    }
    private void tarjeta(Lienzo g, Nodo n, final Juego j) {
        if (!g.caratula(j, n.x, n.y, n.w, n.h, 8)) g.enCache("p:" + j.id + ":" + (int) n.w, n.x, n.y, n.w, n.h, (q, w, h) -> Portada.pintar(q, j, w, h));
        if (descargando(j)) { g.redondo(n.x, n.y, n.w, n.h, 8, 0xB0040A18); barra(g, n.x + 10, n.y + n.h / 2 - 5, n.w - 20, 10, descarga); }
        else if (!j.instalado()) { g.redondo(n.x, n.y, n.w, n.h, 8, 0x50040A18); g.redondo(n.x + n.w - 28, n.y + 8, 21, 21, 5, 0xE0040A18); Pixel.icono(g, Pixel.BAJAR, n.x + n.w - 24, n.y + 12, 13, CIAN); }
        if (j.favorito) { g.redondo(n.x + 7, n.y + 8, 21, 21, 5, 0xE0040A18); Pixel.icono(g, Pixel.CORAZON, n.x + 11, n.y + 12, 13, Seccion.FAVORITOS.color); }
    }
    /** Barra de carga por bloques, como un medidor de vida. */
    private void barra(Lienzo g, float x, float y, float w, float h, float p) { int n = Math.max(8, (int) (w / 12)); float s = w / n; for (int i = 0; i < n; i++) g.rect(x + i * s, y, s - 2, h, i < p * n ? Pixel.mezcla(NEON, CIAN, i / (float) n) : 0xFF1A2E57); }

    private void dibujarHoja(Lienzo g, Juego j) {
        g.degradado(hx, hy, hw, hh, vertical ? 16 : 0, 0xFF0D1E42, 0xFF070F22, true); g.rect(hx + (vertical ? 16 : 0), hy, vertical ? hw - 32 : 3, vertical ? 3 : hh, j.sistema.color);
        boolean bajo = !vertical && H < 430; float m = vertical ? 18 : 28, cw = vertical ? 122 : bajo ? 86 : 136, ch = cw * 1.34f, x = hx + m, y = hy + (vertical ? 24 : bajo ? 18 : 30); final Juego k = j;
        if (!g.caratula(j, x, y, cw, ch, 8)) g.enCache("p:" + j.id + ":" + (int) cw, x, y, cw, ch, (q, w, h) -> Portada.pintar(q, k, w, h));
        float tx = x + cw + 16, tw = hx + hw - m - tx, ty = y + 10; Pixel.texto(g, j.sistema.nombre, tx, y, Math.min(1.7f, tw / Pixel.ancho(j.sistema.nombre, 1)), j.sistema.color); ty += 26;
        for (String l : lineas(g, j.titulo, bajo ? 18 : 21, true, tw, bajo ? 2 : 3)) { g.texto(l, tx, ty, bajo ? 18 : 21, TEXTO, true, Lienzo.IZQ); ty += bajo ? 21 : 25; }
        String d = j.anio + (j.anio.isEmpty() || j.fabricante.isEmpty() ? "" : " · ") + j.fabricante; if (!d.isEmpty()) { g.texto(corta(g, d, 14, false, tw), tx, ty, 14, SUAVE, false, Lienzo.IZQ); ty += 22; }
        if (descargando(j)) { g.texto(corta(g, descargaTexto, 14, false, tw), tx, ty, 14, CIAN, false, Lienzo.IZQ); barra(g, tx, ty + 10, tw, 10, descarga); }
        else { g.texto(corta(g, estado(j), 14, false, tw), tx, ty, 14, j.instalado() && b.biosFaltante(j) == null ? Sistema.SNES.color : CIAN, false, Lienzo.IZQ); if (!j.licencia.isEmpty() && !bajo) g.texto(corta(g, j.licencia, 13, false, tw), tx, ty + 20, 13, SUAVE, false, Lienzo.IZQ); }
        for (Nodo n : nodos) { Object[] o = (Object[]) n.dato; boton(g, n, (String) o[1], (String) o[0], null, n.id.equals("h0") && !descargando(j)); }
    }
    private void dibujarMapa(Lienzo g) {
        float cx = W / 2, y = H * .24f; Pixel.icono(g, Pixel.MANDO, cx - 48, y - 70, 96, NEON); g.texto("Presiona en tu mando", cx, y + 62, 17, SUAVE, false, Lienzo.CENTRO);
        String t = BOTONES[mapaPaso]; float p = Math.min(5, (W - 40) / Pixel.ancho(t.replace("(", "").replace(")", ""), 1)); t = t.replace("(", "").replace(")", ""); Pixel.texto(g, t, cx - Pixel.ancho(t, p) / 2, y + 88, p, 0xFFFFFFFF, CIAN, 0xFF0B4FA0);
        for (int i = 0; i < BOTONES.length; i++) g.circulo(cx + (i - 3.5f) * 20, y + 158, 5, i < mapaPaso ? NEON : i == mapaPaso ? TEXTO : LINEA); g.texto("Volver del control remoto cancela", cx, y + 196, 14, SUAVE, false, Lienzo.CENTRO);
    }
    private void pastilla(Lienzo g, String t, boolean fija) {
        t = corta(g, t, 15, true, W - 80); float w = g.ancho(t, 15, true) + 40, x = (W + riel - w) / 2, y = H - (vertical ? 122 : 50); g.redondo(x, y, w, 40, 20, 0xFF123B78); g.borde(x, y, w, 40, 20, 1.5f, NEON); g.texto(t, x + w / 2, y + 25.5f, 15, 0xFFFFFFFF, true, Lienzo.CENTRO);
    }
}
