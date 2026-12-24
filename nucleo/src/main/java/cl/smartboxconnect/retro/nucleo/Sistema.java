package cl.smartboxconnect.retro.nucleo;

public enum Sistema {
    NEOGEO("neogeo", "Neo Geo", 0xFFFFC23D),
    ARCADE("arcade", "Arcade", 0xFFFF5A4F),
    SNES("snes", "Super Nintendo", 0xFF35E0B0);

    public final String id, nombre; public final int color;
    Sistema(String id, String nombre, int color) { this.id = id; this.nombre = nombre; this.color = color; }
    public boolean esArcade() { return this != SNES; }
    public static Sistema de(String id) {
        for (Sistema s : values()) if (s.id.equalsIgnoreCase(id)) return s;
        return null;
    }
}
