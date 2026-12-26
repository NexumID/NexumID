package cl.smartboxconnect.panel;
import java.io.*;
import cl.smartboxconnect.retro.nucleo.Publicador;
import java.nio.file.Files;
import java.util.zip.*;

public final class PruebaPaquetes {
    static void exige(boolean b) { if (!b) throw new AssertionError("Pack ZIP"); }
    static void entrada(ZipOutputStream z, String nombre, byte[] datos) throws IOException {
        z.putNextEntry(new ZipEntry(nombre)); z.write(datos); z.closeEntry();
    }
    public static void main(String[] args) throws Exception {
        File dir = Files.createTempDirectory("prueba-packs").toFile();
        try {
            ByteArrayOutputStream interno = new ByteArrayOutputStream(), datos = new ByteArrayOutputStream();
            try (ZipOutputStream z = new ZipOutputStream(interno)) { entrada(z, "demo.SMC", new byte[]{3,4}); }
            try (ZipOutputStream z = new ZipOutputStream(datos)) {
                entrada(z, "SNES/propio.sfc", new byte[]{1,2});
                entrada(z, "otro.zip", interno.toByteArray());
                entrada(z, "../escape.sfc", new byte[]{9});
                entrada(z, "docs/README.txt", new byte[]{9});
            }
            try (Paquetes p = new Paquetes(dir)) {
                File f = p.preparar(new ByteArrayInputStream(datos.toByteArray())); p.zip(f,0);
                exige(p.roms.size()==2);
                File rom = p.roms.get(0).archivo;
                exige(Publicador.impedimento("propio.sfc", Publicador.PACK, rom)==null);
                exige(Publicador.impedimento("neogeo.zip", Publicador.PACK, rom)!=null);
                exige(Publicador.impedimento("propio.sfc", "", rom)!=null);
                exige(p.roms.get(0).nombre.equals("propio.sfc"));
                exige(p.roms.get(1).nombre.equals("demo.SMC"));
                exige(Files.readAllBytes(p.roms.get(0).archivo.toPath())[0]==1);
                exige(p.roms.get(0).archivo.getParentFile().equals(dir));
                exige(!p.acepta("roms\\..\\mal.sfc",0));
                exige(!p.acepta("C:/mal.sfc",0));
                exige(Paquetes.esPack("PACK.RAR") && Paquetes.esPack("pack.ZIP"));
                try { p.entrada("grande.sfc", Paquetes.MAX_ROM+1, new ByteArrayInputStream(new byte[0]), 0); throw new AssertionError("límite"); } catch (IOException esperado) {}
            }
            exige(dir.list().length==0);
            System.out.println("Packs: ZIP, ZIP anidado, rutas y límites OK");
        } finally { for (File f : dir.listFiles()) f.delete(); dir.delete(); }
    }
}
