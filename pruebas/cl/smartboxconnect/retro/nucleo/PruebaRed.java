package cl.smartboxconnect.retro.nucleo;
import com.sun.net.httpserver.*; import java.io.*; import java.net.*; import java.nio.file.*; import java.util.*;
/** GitHub simulado en la propia máquina: descargas con corte y reanudación, y publicación completa. */
public class PruebaRed {
    static void ok(boolean b, String q) { if (!b) throw new AssertionError("FALLA red: " + q); }
    static void r(HttpExchange e, int c, byte[] b) throws IOException { e.sendResponseHeaders(c, b.length == 0 ? -1 : b.length); if (b.length > 0) e.getResponseBody().write(b); e.close(); }
    public static void probar() throws Exception {
        HttpServer s = HttpServer.create(new InetSocketAddress("127.0.0.1", 0), 0); String u = "http://127.0.0.1:" + s.getAddress().getPort(); byte[] d = new byte[300000]; new Random(1).nextBytes(d); String[] rango = {null}; Map<String, byte[]> activos = new LinkedHashMap<>(); String[] cat = {null}; int[] sha = {0}, conflicto = {1}; boolean[] rel = {false};
        s.createContext("/a.zip", e -> { String g = e.getRequestHeaders().getFirst("Range"); rango[0] = g; if (g == null) r(e, 200, d); else r(e, 206, Arrays.copyOfRange(d, Integer.parseInt(g.replaceAll("\\D", "")), d.length)); });
        s.createContext("/salto", e -> { e.getResponseHeaders().add("Location", "https://malo.example/x"); r(e, 302, new byte[0]); });
        s.createContext("/repos/", e -> { String p = e.getRequestURI().toString(), m = e.getRequestMethod(); byte[] q = Red.leer(e.getRequestBody(), 1 << 24);
            if (!"Bearer tok".equals(e.getRequestHeaders().getFirst("Authorization"))) { r(e, 401, "{}".getBytes()); return; }
            if (p.contains("/contents/")) { if (m.equals("GET")) { if (cat[0] == null) r(e, 404, "{}".getBytes()); else r(e, 200, ("{\"sha\":\"" + sha[0] + "\",\"content\":\"" + Base64.getMimeEncoder().encodeToString(cat[0].getBytes("UTF-8")).replace("\r\n", "\\n") + "\"}").getBytes()); }
                else { Map<String, Object> o = Json.obj(Json.parse(new String(q, "UTF-8"))); if (conflicto[0]-- > 0 || cat[0] != null && !("" + sha[0]).equals(Json.text(o, "sha"))) { r(e, 409, "{}".getBytes()); return; } cat[0] = new String(Base64.getDecoder().decode(Json.text(o, "content")), "UTF-8"); sha[0]++; r(e, 200, "{}".getBytes()); } return; }
            if (p.contains("/releases/tags/")) { r(e, rel[0] ? 200 : 404, "{\"id\":7}".getBytes()); return; } if (p.endsWith("/releases")) { rel[0] = true; r(e, 201, "{\"id\":7}".getBytes()); return; }
            if (m.equals("DELETE")) { activos.remove(p.substring(p.lastIndexOf('/') + 1)); r(e, 204, new byte[0]); return; }
            if (m.equals("GET")) { StringBuilder b = new StringBuilder("["); for (String k : activos.keySet()) b.append(b.length() > 1 ? "," : "").append("{\"id\":" + k + ",\"name\":\"Juego.uno.sfc\"}"); r(e, 200, b.append("]").toString().getBytes()); return; }
            activos.put("" + (activos.size() + 10), q); r(e, 201, ("{\"browser_download_url\":\"https://github.com/yo/r/releases/download/juegos-v4/" + p.substring(p.indexOf("name=") + 5) + "\"}").getBytes()); });
        s.start(); Red.servidorDePrueba = u; Publicador.API = Publicador.SUBIDAS = u;
        try {
            File f = new File("/tmp/desc.zip"), par = new File("/tmp/desc.zip.parcial"); f.delete(); par.delete(); File o = new File("/tmp/orig"); Files.write(o.toPath(), d); String h = Red.sha256(o);
            try { Red.archivo(u + "/a.zip", f, d.length, h, (a, t) -> a < 100000); ok(false, "debía cancelar"); } catch (InterruptedIOException e) { ok(par.length() >= 100000 && par.length() < d.length, "queda parcial"); }
            Red.archivo(u + "/a.zip", f, d.length, h, null); ok(rango[0] != null && Arrays.equals(Files.readAllBytes(f.toPath()), d), "reanuda desde el corte");
            try { Red.archivo(u + "/a.zip", f, 0, h.replace(h.charAt(0), h.charAt(0) == 'a' ? 'b' : 'a'), null); ok(false, "hash"); } catch (IOException e) { ok(!par.exists(), "archivo dañado se descarta"); }
            try { Red.bytes(u + "/salto", 100); ok(false, "salto"); } catch (IOException e) { ok(e.getMessage().contains("no permitido"), "redirección ajena bloqueada"); }
            ok(!Red.permitido("https://github.com.malo.cl/a") && !Red.permitido("http://github.com/a") && !Red.permitido("https://x@github.com/a") && Red.permitido("https://github.com/a"), "servidores");
            File rom = new File("/tmp/rom.sfc"); Files.write(rom.toPath(), new byte[40000]); Publicador p = new Publicador("yo/r", "tok"); p.publicar(rom, "Juego uno.sfc", "Mi juego ñ", "Homebrew libre", null, null);
            Catalogo c = Catalogo.leer(cat[0], "https://raw.githubusercontent.com/yo/r/main/"); ok(c.juegos.size() == 1 && c.juegos.get(0).titulo.equals("Mi juego ñ"), "la app lee lo que publica el panel"); p.publicar(rom, "Juego uno.sfc", "Mi juego 2", "Obra propia", null, null); ok(p.juegos().size() == 1 && activos.size() == 1, "reemplaza sin duplicar"); p.quitar(c.juegos.get(0).url); ok(p.juegos().isEmpty(), "quita");
            ok(Publicador.impedimento("mslug.zip", "Homebrew libre") != null && Publicador.impedimento("neogeo.zip", Publicador.TITULAR) != null && Publicador.impedimento("a.sfc", "Obra propia") == null, "bloqueos"); try { new Publicador("yo/r", "malo").juegos(); ok(false, "token"); } catch (IOException e) { ok(e.getMessage().contains("token"), "token malo"); }
        } finally { s.stop(0); Red.servidorDePrueba = null; }
        String[][] c = {{"Chrono Trigger (ESP-USA)", "Chrono Trigger (USA)"}, {"Demon's Crest [Esp]", "Demon's Crest (USA)"}, {"dragon ball z - super saiya densetsu [Esp]", "Dragon Ball Z - Super Saiya Densetsu (Japan)"}, {"Earthbound (S) [!]", "EarthBound (USA)"}, {"E.V.O. Search for Eden [ESP 60] (RPG) v1", "E.V.O. - Search for Eden (USA)"}, {"Donkey Kong Country (USA) (Rev 2) ESP", "Donkey Kong Country (USA)"}, {"Final Fight III (U)", "Final Fight 3 (USA)"}, {"Demon's Crest (Europe)", "Demon's Crest (Europe)"}, {"Mi homebrew inventado xyz", null}, {"Super Mario World 7", null}};
        for (String[] x : c) { String q = Caratulas.snes(x[0]); System.out.println(x[0] + " -> " + q); ok(x[1] == null ? q == null : q != null && q.startsWith("Named_Boxarts/" + x[1].replaceFirst("\\)$", "")), "carátula " + x[0] + " = " + q); }
        ok("Named_Boxarts/Metal Slug - Super Vehicle-001".equals(Caratulas.arcade("mslug")) && Caratulas.arcade("dino").contains("Cadillacs and Dinosaurs"), "carátulas arcade");
        System.out.println("red y publicación correctas");
    }
}
