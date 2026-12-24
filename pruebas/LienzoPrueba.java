import cl.smartboxconnect.retro.nucleo.*; import cl.smartboxconnect.retro.ui.*;
import java.awt.*; import java.awt.geom.*; import java.awt.image.*; import java.io.File; import java.util.*; import javax.imageio.ImageIO;
class LienzoPrueba implements Lienzo {
    final BufferedImage im; Graphics2D g; final Deque<Graphics2D> pila = new ArrayDeque<>(); static Font base, fuerte; static BufferedImage boxi;
    static { try { File rf = new File("/usr/share/fonts/truetype/google-fonts/ofl/roboto/Roboto[wdth,wght].ttf"); Font f = rf.isFile() ? Font.createFont(0, rf) : new Font("SansSerif", 0, 12); base = f; Map<java.awt.font.TextAttribute, Object> a = new HashMap<>(); a.put(java.awt.font.TextAttribute.WEIGHT, java.awt.font.TextAttribute.WEIGHT_BOLD); fuerte = f.deriveFont(a); boxi = ImageIO.read(new File("app/src/main/res/drawable-nodpi/boxi.png")); } catch (Exception e) { throw new RuntimeException(e); } }
    LienzoPrueba(int w, int h, float s) { im = new BufferedImage(w, h, 1); g = im.createGraphics(); g.scale(s, s); g.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON); g.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON); g.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BICUBIC); }
    Color c(int c) { return new Color(c, true); }
    public void rect(float x, float y, float w, float h, int c) { g.setColor(c(c)); g.fill(new Rectangle2D.Float(x, y, w, h)); }
    public void degradado(float x, float y, float w, float h, float r, int a, int b, boolean v) { if (w <= 0 || h <= 0) return; g.setPaint(new GradientPaint(x, y, c(a), v ? x : x + w, v ? y + h : y, c(b))); g.fill(new RoundRectangle2D.Float(x, y, w, h, 2 * r, 2 * r)); }
    public void redondo(float x, float y, float w, float h, float r, int c) { g.setColor(c(c)); g.fill(new RoundRectangle2D.Float(x, y, w, h, 2 * r, 2 * r)); }
    public void borde(float x, float y, float w, float h, float r, float gr, int c) { g.setColor(c(c)); g.setStroke(new BasicStroke(gr)); g.draw(new RoundRectangle2D.Float(x, y, w, h, 2 * r, 2 * r)); }
    public void circulo(float x, float y, float r, int c) { g.setColor(c(c)); g.fill(new Ellipse2D.Float(x - r, y - r, 2 * r, 2 * r)); }
    public void aro(float x, float y, float r, float gr, int c) { g.setColor(c(c)); g.setStroke(new BasicStroke(gr)); g.draw(new Ellipse2D.Float(x - r, y - r, 2 * r, 2 * r)); }
    Font f(float t, boolean b) { return (b ? fuerte : base).deriveFont(t); }
    public void texto(String s, float x, float y, float t, int c, boolean b, int al) { g.setFont(f(t, b)); g.setColor(c(c)); float w = ancho(s, t, b); g.drawString(s, al == 0 ? x : al == 1 ? x - w / 2 : x - w, y); }
    public float ancho(String s, float t, boolean b) { return (float) f(t, b).getStringBounds(s, new java.awt.font.FontRenderContext(null, true, true)).getWidth(); }
    public void guardar() { pila.push(g); g = (Graphics2D) g.create(); } public void restaurar() { g = pila.pop(); }
    public void recortar(float x, float y, float w, float h) { g.clip(new Rectangle2D.Float(x, y, w, h)); } public void mover(float x, float y) { g.translate(x, y); }
    public void enCache(String k, float x, float y, float w, float h, Pintor p) { guardar(); g.clip(new RoundRectangle2D.Float(x, y, w, h, 16, 16)); g.translate(x, y); p.pintar(this, w, h); restaurar(); }
    public boolean caratula(Juego j, float x, float y, float w, float h, float r) { return false; }
    public void recurso(String n, float x, float y, float w, float h) { g.drawImage(boxi, new AffineTransform(w / 288, 0, 0, h / 288, x, y), null); }
    void guardar(String n) throws Exception { ImageIO.write(im, "png", new File("/tmp/cap/" + n + ".png")); }
}
