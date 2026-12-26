import cl.smartboxconnect.retro.nucleo.*; import cl.smartboxconnect.retro.ui.*; import cl.smartboxconnect.retro.ui.Pantalla.Tecla;
import java.io.*; import java.nio.file.*; import java.util.*; import java.util.zip.*;
public class Pruebas {
    static int n; static String ult = "";
    static void ok(boolean b, String q) { n++; if (!b) throw new AssertionError("FALLA: " + q); }
    static byte[] zip(Object... kv) throws Exception { ByteArrayOutputStream o = new ByteArrayOutputStream(); ZipOutputStream z = new ZipOutputStream(o); for (int i = 0; i < kv.length; i += 2) { z.putNextEntry(new ZipEntry((String) kv[i])); z.write((byte[]) kv[i + 1]); } z.close(); return o.toByteArray(); }
    static void borrar(File f) { File[] l = f.listFiles(); if (l != null) for (File x : l) borrar(x); f.delete(); }
    static Interfaz.Anfitrion anf = new Interfaz.Anfitrion() {
        public void jugar(Juego j, boolean c) { ult = "jugar " + j.id + c; } public void descargar(Juego j) { ult = "descargar " + j.id; } public void cancelar() { ult = "cancelar"; } public void instalar(Catalogo.Pack p) { ult = "pack"; } public void importar() { ult = "importar"; }
        public void importarUsb() { } public void buscar(String a) { ult = "buscar"; } public void actualizar() { ult = "actualizar"; } public void ajuste(String k, String v) { ult = k + v; } public void licencias() { } public void buscarVersion() { ult = "version"; } public void mapear(int[] t) { ult = "mapa" + Arrays.toString(t); } };
    static void cap(Interfaz u, String n, int w, int h, float s) throws Exception { LienzoPrueba g = new LienzoPrueba(w, h, s); u.medida(w / s, h / s); for (int i = 0; i < 40; i++) u.dibujar(g, 100000 + i * 40); g.guardar(n); }
    public static void main(String[] a) throws Exception {
        new File("/tmp/cap").mkdirs(); File r = new File("/tmp/bib"); borrar(r); Biblioteca b = new Biblioteca(r); byte[] rom = new byte[40000], z = zip("a.bin", new byte[2000]);
        // --- importador
        Importador im = new Importador(b.arcade, b.snes, b.caratulas, null);
        byte[] pack = zip("neogeo/mslug.zip", z, "Arcade/dino.zip", z, "snes/Mi Juego (Homebrew).sfc", rom, "snes/otro.zip", zip("x/Otro.smc", rom), "../../mal.sfc", rom, "caratulas/mslug.png", new byte[50], "raro.zip", z, "leeme.txt", new byte[3]);
        Importador.Resultado q = im.importar(new ByteArrayInputStream(pack), "Pack 1.zip"); ok(q.juegos.size() == 5, "5 juegos " + q.juegos); ok(q.omitidos.size() == 1, "omitido raro.zip " + q.omitidos);
        ok(new File(b.snes, "mal.sfc").isFile() && !new File("/tmp/mal.sfc").exists(), "ruta con .. queda dentro"); ok(new File(b.caratulas, "mslug.img").isFile(), "carátula del pack");
        q = im.importar(new ByteArrayInputStream(pack), "p.zip"); ok(q.juegos.isEmpty() && q.repetidos == 5, "no duplica");
        byte[] legada = new byte[65536]; legada[0x7fd5] = 0x20; legada[0x7fdc] = (byte) 0xed; legada[0x7fdd] = (byte) 0xcb; legada[0x7fde] = 0x12; legada[0x7fdf] = 0x34;
        q = im.importar(new ByteArrayInputStream(zip("caratulas/grande.png", new byte[5 << 20], "juegos/Clasico.fig", legada, "Otro sin extension", legada, "Formato.swc", legada, "archivo", new byte[100], "Despues.sfc", rom)), "legados.zip");
        ok(q.juegos.size() == 4 && q.omitidos.size() == 2, "carátula excesiva no aborta, formatos locales " + q.resumen());
        ok(new File(b.snes, "Clasico.smc").isFile() && new File(b.snes, "Otro sin extension.smc").isFile() && new File(b.snes, "Formato.smc").isFile(), "formatos locales normalizados");
        ok(!new File(b.caratulas, "grande.img.tmp").exists(), "carátula grande no deja temporal");
        q = im.importar(new ByteArrayInputStream(z), "kof98 (1).zip"); ok(new File(b.arcade, "kof98.zip").isFile(), "ROMset suelto con (1)");
        try { im.importar(new ByteArrayInputStream(z), "neogeo.zip"); ok(false, "BIOS mala aceptada"); } catch (IOException e) { ok(!b.tieneBios("neogeo"), "BIOS mala rechazada"); }
        try { im.importar(new ByteArrayInputStream(zip("a.txt", new byte[2])), "nada.zip"); ok(false, "vacío"); } catch (IOException e) { ok(true, ""); }
        File biosReal = new File(System.getProperty("bios", "no")); if (biosReal.isFile()) ok(Importador.errorBiosNeoGeo(biosReal) == null, "reconoce una BIOS válida");
        try { im.importar(new ByteArrayInputStream(zip("grande.sfc", new byte[17 << 20])), "g.zip"); ok(false, "SNES gigante"); } catch (IOException e) { ok(!new File(b.snes, "grande.sfc.tmp").exists(), "sin temporales"); }
        // --- catálogo
        String base = "https://raw.githubusercontent.com/x/y/main/"; String js = "{\"games\":[{\"name\":\"Uno\",\"system\":\"snes\",\"rom\":\"roms/Uno (a).sfc\",\"license\":\"CC0\",\"size\":40000},{\"name\":\"Sin\",\"system\":\"snes\",\"rom\":\"roms/s.sfc\"},{\"system\":\"snes\",\"rom\":\"https://malo.com/a.sfc\",\"license\":\"x\"},{\"system\":\"neogeo\",\"rom\":\"nada.zip\",\"license\":\"x\"}],\"packs\":[{\"name\":\"Pack homebrew\",\"url\":\"https://github.com/x/y/releases/download/v/p.zip\",\"license\":\"CC0\",\"size\":9000000}]}";
        b.usarCatalogo(js, base); ok(b.catalogo.juegos.size() == 1 && b.catalogo.sinLicencia == 1 && b.catalogo.noValidos == 2, "catálogo filtra"); b.cargarCopia(base); ok(b.catalogo.packs.size() == 1, "copia sin conexión");
        { String h = "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef";
          Catalogo auto = Catalogo.leer("{\"games\":[{\"rom\":\"demo.sfc\",\"license\":\"CC0\"},{\"rom\":\"mslug.zip\",\"license\":\"test\"},{\"rom\":\"sf2ce.zip\",\"system\":\"snes\",\"license\":\"test\"},{\"rom\":\"unknown.zip\",\"license\":\"test\"}],\"bios\":{\"neogeo\":{\"url\":\"neogeo.zip\",\"size\":1234,\"sha256\":\""+h+"\",\"license\":\"test\"}}}", base);
          ok(auto.juegos.size() == 3 && auto.juegos.get(0).sistema == Sistema.SNES && auto.juegos.get(1).sistema == Sistema.NEOGEO && auto.juegos.get(2).sistema == Sistema.ARCADE && auto.noValidos == 1, "deteccion remota automatica");
          ok(auto.biosNeoGeo != null && auto.biosNeoGeo.sha256.equals(h), "BIOS autorizada validada en catalogo");
          Catalogo invalida = Catalogo.leer("{\"games\":[],\"bios\":{\"neogeo\":{\"url\":\"neogeo.zip\",\"size\":1234}}}", base);
          ok(invalida.biosNeoGeo == null, "BIOS sin licencia/hash rechazada"); }
        try { Catalogo.leer("{\"a\":1", base); ok(false, "json"); } catch (IllegalArgumentException e) { ok(true, ""); }
        ok(Json.write(Json.parse("{\"a\":[1,2.5,\"\\u00f1\\n\"],\"b\":{}}")).equals(Json.write(Json.parse(Json.write(Json.parse("{\"a\":[1,2.5,\"ñ\\n\"],\"b\":{}}"))))), "json ida y vuelta");
        ok(ArcadeDb.todos().size() > 440 && ArcadeDb.buscar("MSLUG").titulo().equals("Metal Slug - Super Vehicle-001") && ArcadeDb.buscar("dino").qsound && ArcadeDb.buscar("sf2ce").seisBotones && ArcadeDb.buscar("mercs").vertical, "base arcade");
        { String h = "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef", u1 = "https://raw.githubusercontent.com/NexumID/NexumID/x/a.apk"; String f1 = "{\"versionCode\":421,\"version\":\"4.2.1\",\"url\":\"%s\",\"sha256\":\"%s\"}";
          ok(Actualizacion.leer(String.format(f1, u1, h), 420).version.equals("4.2.1"), "detecta versión nueva"); ok(Actualizacion.leer(String.format(f1, u1, h), 421) == null, "misma versión no avisa"); ok(Actualizacion.leer(String.format(f1, u1, h), 500) == null, "nunca baja de versión");
          for (String[] mala : new String[][]{{"https://otro.cl/a.apk", h}, {"http://github.com/a.apk", h}, {u1, ""}}) try { Actualizacion.leer(String.format(f1, mala[0], mala[1]), 1); ok(false, "aceptó aviso malo"); } catch (IllegalArgumentException e) { ok(true, ""); } }
        { Juego local = new Juego(); local.sistema = Sistema.SNES; local.archivo = new File("app/src/main/assets/sbc-diagnostic.sfc");
          b.prepararJuego(local, null, null); ok(local.archivo.isFile(), "juego instalado se prepara sin red");
          Juego neoSinBios = new Juego(); neoSinBios.sistema = Sistema.NEOGEO;
          try { b.prepararJuego(neoSinBios, null, null); ok(false, "BIOS ausente no rechazada"); } catch (IOException e) { ok(e.getMessage().contains("BIOS"), "BIOS no publicada se informa sin pedir archivo al cliente"); }
          Juego sinDatos = new Juego(); sinDatos.sistema = Sistema.SNES;
          try { b.prepararJuego(sinDatos, null, null); ok(false, "archivo sin datos de integridad"); } catch (IOException e) { ok(e.getMessage().contains("verificados"), "exige datos verificados antes de descargar"); } }
        Red2.probar();
        // --- navegación
        for (String s : "mslug2 mslug3 mslugx kof2002 garou samsho2 sf2ce ffight knights captcomm punisher mercs wjammers pulstar blazstar magdrop3 lastblad shocktro turfmast neobombe unsquad strider ghouls willow".split(" ")) Files.write(new File(b.arcade, s + ".zip").toPath(), z);
        b.refrescar(); Interfaz u = new Interfaz(anf, b, new HashMap<>(), true); u.medida(960, 540); u.cambioBiblioteca(); u.foco = "s:INICIO";
        for (Interfaz.Seccion s : Interfaz.Seccion.values()) { ok(u.seccion == s, "menú baja a " + s + " estaba en " + u.seccion); u.tecla(Tecla.ABAJO); }
        for (int i = 0; i < 5; i++) u.tecla(Tecla.ARRIBA); ok(u.seccion == Interfaz.Seccion.INICIO, "sube a inicio"); u.tecla(Tecla.ABAJO); u.tecla(Tecla.DER); ok(u.foco.startsWith("j:"), "entra a la lista " + u.foco);
        Set<String> vistos = new HashSet<>(); for (int f = 0; f < 6; f++) { for (int i = 0; i < 9; i++) { vistos.add(u.foco); u.tecla(Tecla.DER); } vistos.add(u.foco); for (int i = 0; i < 9; i++) { if (u.foco.startsWith("s:")) break; u.tecla(Tecla.IZQ); } ok(u.foco.startsWith("s:"), "vuelve al menú"); u.tecla(Tecla.DER); u.tecla(Tecla.ABAJO); vistos.add(u.foco); }
        long neo = b.de(Sistema.NEOGEO).size(); vistos.removeIf(v -> !v.startsWith("j:")); ok(vistos.size() == neo, "con control se llega a todos: " + vistos.size() + "/" + neo);
        u.tecla(Tecla.OK); ok(u.hoja != null, "abre hoja"); u.tecla(Tecla.OK); ok(ult.startsWith("jugar arcade/"), "sin BIOS solicita preparar juego automáticamente: " + ult); u.tecla(Tecla.ATRAS); ok(u.hoja == null && u.foco.startsWith("j:"), "vuelve al juego");
        Files.write(new File(b.arcade, "neogeo.zip").toPath(), z); u.tecla(Tecla.OK); u.tecla(Tecla.OK); ok(ult.startsWith("jugar arcade/"), "juega: " + ult); u.tecla(Tecla.ATRAS); u.tecla(Tecla.ATRAS); u.tecla(Tecla.ATRAS); ok(!u.tecla(Tecla.ATRAS), "atrás en inicio sale");
        u.mandos = 1; // mapeo
        { int antes = b.todos().size(); Interfaz x = new Interfaz(anf, b, new HashMap<>(), true); x.medida(960, 540); x.buscar("willow"); Juego w = b.buscar("willow").get(0); x.tecla(Tecla.DER); x.foco = "j:b" + w.id; x.tecla(Tecla.OK); ok(x.hoja == w, "abre willow"); x.foco = "h2"; x.tecla(Tecla.OK); ok(w.archivo.isFile(), "el primer toque no borra"); x.tecla(Tecla.OK); ok(b.todos().size() == antes - 1, "el segundo borra"); }
        for (int[] d : new int[][]{{2400, 1080}, {1920, 1080}, {1280, 720}, {1080, 2400}}) for (boolean ver : new boolean[]{false, true}) { int[] v = Video.cuadro(d[0], d[1], ver, "Original", false, 224); ok(v[0] >= 0 && v[1] >= 0 && v[0] + v[2] <= d[0] && v[1] + v[3] <= d[1] && (v[2] == d[0] || v[3] == d[1]), "con mando llena alto o ancho"); int[] c = Video.cuadro(d[0], d[1], ver, "Pantalla completa", false, 224); if (d[0] > d[1]) ok(c[2] == d[0] && c[3] == d[1], "pantalla completa"); }
        // --- capturas
        List<Juego> t = b.todos(); int k = 0; for (Juego j : t) if (j.base().matches("mslug|dino|garou|sf2ce|pulstar|knights")) b.jugado(j, 1000 + k++); for (Juego j : t) if (j.base().matches("mslugx|wjammers")) b.favorito(j, true);
        u = new Interfaz(anf, b, new HashMap<>(), true); u.medida(960, 540); cap(u, "tv_inicio", 1920, 1080, 2);
        u.ir(Interfaz.Seccion.NEOGEO); u.foco = "s:NEOGEO"; u.tecla(Tecla.DER); u.tecla(Tecla.DER); u.tecla(Tecla.DER); cap(u, "tv_neo", 1920, 1080, 2); for (int i = 0; i < 3; i++) u.tecla(Tecla.ABAJO); cap(u, "tv_neo2", 1920, 1080, 2); u.tecla(Tecla.OK); cap(u, "tv_hoja", 1920, 1080, 2);
        u.tecla(Tecla.ATRAS); u.ir(Interfaz.Seccion.AJUSTES); u.foco = "a7"; cap(u, "tv_ajustes", 1920, 1080, 2);
        Interfaz p = new Interfaz(anf, b, new HashMap<>(), false); p.medida(390, 844); cap(p, "cel_inicio", 780, 1688, 2); p.ir(Interfaz.Seccion.ARCADE); cap(p, "cel_arcade", 780, 1688, 2); p.toque(0, 60, 220); p.toque(2, 60, 220); ok(p.hoja != null, "toque abre"); cap(p, "cel_hoja", 780, 1688, 2); p.toque(0, 200, 40); p.toque(2, 200, 40); ok(p.hoja == null, "tocar fuera cierra");
        cap(p, "cel_h", 1688, 780, 2); p.ir(Interfaz.Seccion.AJUSTES); cap(p, "cel_ajustes", 780, 1688, 2);
        File r2 = new File("/tmp/bib2"); borrar(r2); Interfaz v = new Interfaz(anf, new Biblioteca(r2), new HashMap<>(), true); v.medida(960, 540); v.tecla(Tecla.DER); ok(v.foco.equals("v1"), "vacío: llega a Cargar juegos " + v.foco); v.tecla(Tecla.ABAJO); ok(v.foco.equals("v2"), "vacío: baja"); v.tecla(Tecla.IZQ); ok(v.foco.equals("s:INICIO"), "vacío: vuelve"); v.avisar("Conecta un mando USB o Bluetooth", 101000); cap(v, "tv_vacio", 1920, 1080, 2); Interfaz v2 = new Interfaz(anf, new Biblioteca(r2), new HashMap<>(), false); cap(v2, "cel_vacio", 780, 1688, 2);
        // --- mando táctil: cada botón responde al suyo
        for (Sistema s : Sistema.values()) for (boolean seis : new boolean[]{false, true}) for (float[] d : new float[][]{{390, 844}, {844, 390}, {640, 360}, {360, 640}}) { MandoTactil m = new MandoTactil(); m.armar(s, seis, d[0], d[1]); for (MandoTactil.Boton o : m.botones) { float x = o.r > 0 ? o.x : o.x + o.w / 2, y = o.r > 0 ? o.y : o.y + o.h / 2; ok(x > 0 && x < d[0] && y > 0 && y < d[1], "botón dentro"); ok(!m.dedo(1, x, y, true) && (m.bits() & o.bits) != 0 && Integer.bitCount(m.bits()) == 1, s + " " + o.texto + " " + d[0] + " bits " + m.bits()); m.suelta(1); ok(m.bits() == 0, "suelta"); } m.dedo(2, m.cx + m.cr * .7f, m.cy, true); ok(m.bits() == MandoTactil.DER, "derecha"); m.dedo(2, m.cx - m.cr * .5f, m.cy - m.cr * .5f, false); ok(m.bits() == (MandoTactil.IZQ | MandoTactil.ARRIBA), "diagonal"); m.soltarTodo(); ok(m.dedo(3, m.menu.x + 5, m.menu.y + 5, true), "pausa"); }
        Juego ms = null; for (Juego j : b.todos()) if (j.base().equals("mslug")) ms = j; Juego sf = null; for (Juego j : b.todos()) if (j.base().equals("sf2ce")) sf = j;
        juego("jue_h", ms, 1688, 780, 2, false); juego("jue_v", ms, 780, 1688, 2, false); juego("jue_sf", sf, 1688, 780, 2, false); juego("jue_pausa", ms, 1920, 1080, 2, true);
        System.out.println(n + " comprobaciones correctas");
    }
    static void juego(String nom, Juego j, int w, int h, float s, boolean pausa) throws Exception {
        LienzoPrueba g = new LienzoPrueba(w, h, s); int[] v = Video.cuadro(w, h, false, "Original", !pausa, 224); g.rect(v[0] / s, v[1] / s, v[2] / s, v[3] / s, 0xFF20324F); g.texto("[ imagen del juego ]", (v[0] + v[2] / 2) / s, (v[1] + v[3] / 2) / s, 16, 0xFF7F9CC8, false, 1);
        if (pausa) { MenuPausa m = new MenuPausa(new MenuPausa.Acciones() { public void continuar() { } public void guardar() { } public void cargar() { } public void salir() { } public void imagen() { } public void lineas() { } }, j, true); m.puedeGuardar = m.hayPartida = true; m.medida(w / s, h / s); m.abrir(true); for (int i = 0; i < 30; i++) m.tecla(Tecla.ABAJO); m.foco = "guardar"; m.dibujar(g); } else { MandoTactil m = new MandoTactil(); m.armar(j.sistema, j.seisBotones, w / s, h / s); m.dedo(1, m.cx + 40, m.cy, true); m.dibujar(g, .55f); } g.guardar(nom);
    }
}
