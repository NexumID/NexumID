package cl.nexumid.cloud

import cl.nexumid.cloud.red.CuentaNube
import cl.nexumid.cloud.red.Direccion
import cl.nexumid.cloud.red.ErrorServidor
import cl.nexumid.cloud.red.Filtro
import cl.nexumid.cloud.red.Immich
import cl.nexumid.cloud.red.Nextcloud
import cl.nexumid.cloud.red.Sesion
import kotlinx.coroutines.delay
import kotlinx.coroutines.runBlocking
import okhttp3.OkHttpClient
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Assume.assumeTrue
import org.junit.Before
import org.junit.Test
import java.io.File
import java.io.IOException
import java.security.MessageDigest
import java.time.Instant
import kotlin.random.Random

/** Contra Immich y Nextcloud reales. Solo corre en GitHub Actions, con los Compose de nexumid-cloud/server. */
class IntegracionTest {
    private val clave = System.getenv("NXC_CLAVE").orEmpty()

    @Before fun activa() = assumeTrue(System.getenv("NXC_INTEGRACION") == "1")

    private inline fun <reified T : Throwable> espera(f: () -> Unit): T {
        val e = runCatching(f).exceptionOrNull()
        assertTrue("Se esperaba ${T::class.simpleName} y fue $e", e is T)
        return e as T
    }

    @Test fun immich() = runBlocking {
        val url = Direccion.normalizar("127.0.0.1:2283")
        var s: Sesion? = null
        val api = Immich(OkHttpClient()) { s }
        assertTrue(api.responde(url))
        assertEquals(401, espera<ErrorServidor> { runBlocking { api.entrar(url, "admin@nexumid.cl", "mala") } }.codigo)
        s = api.entrar(url, "admin@nexumid.cl", clave)
        assertTrue(api.version().startsWith("4."))
        assertTrue(api.almacenamiento().total > 0)
        assertTrue(api.perfil().admin)

        suspend fun subir(f: File, mime: String) {
            val b = f.readBytes()
            val sha = MessageDigest.getInstance("SHA-1").digest(b).joinToString("") { "%02x".format(it) }
            assertFalse(api.yaExiste(sha))
            api.subir(f.name, mime, b.size.toLong(), sha, Instant.parse("2026-12-20T12:00:00Z"), Instant.now(), { b.inputStream() }) { }
            assertTrue(api.yaExiste(sha))
        }
        val dir = File(System.getenv("NXC_MUESTRAS"))
        subir(File(dir, "foto.jpg"), "image/jpeg")
        subir(File(dir, "video.mp4"), "video/mp4")
        var p = api.pagina(Filtro.TODO, "", null)
        repeat(60) { if (p.elementos.size < 2) { delay(1000); p = api.pagina(Filtro.TODO, "", null) } }
        assertEquals(2, p.elementos.size)
        assertEquals(listOf("video.mp4"), api.pagina(Filtro.VIDEOS, "", null).elementos.map { it.nombre })
        assertEquals(1, api.pagina(Filtro.TODO, "foto", null).elementos.size)
        val uno = api.pagina(Filtro.TODO, "", null, 1)
        assertNotNull(uno.siguiente)
        assertEquals(1, api.pagina(Filtro.TODO, "", uno.siguiente, 1).elementos.size)
        val foto = p.elementos.first { !it.esVideo }
        api.favorito(foto.id, true)
        assertEquals(listOf(foto.id), api.pagina(Filtro.FAVORITOS, "", null).elementos.map { it.id })
        assertArrayEquals(File(dir, "foto.jpg").readBytes(), api.original(foto.id).use { it.body!!.bytes() })
        suspend fun codigo(u: String): Int {
            var c = 0
            repeat(60) { if (c != 200) { c = api.http.newCall(okhttp3.Request.Builder().url(u).build()).execute().use { it.code }; if (c != 200) delay(1000) } }
            return c
        }
        assertEquals(200, codigo(api.miniatura(foto.id)))
        assertEquals(200, codigo(api.vista(foto.id)))
        assertEquals(200, codigo(api.video(p.elementos.first { it.esVideo }.id)))
        assertEquals(1, api.conteo().fotos)
        api.recuerdos("2026-12-22")

        // Álbumes: agregar y quitar nunca borra la foto
        val video = p.elementos.first { it.esVideo }
        val album = api.crearAlbum(" Playa ", listOf(foto.id))
        assertEquals("Playa", album.nombre)
        assertTrue(album.propio)
        assertTrue(api.agregarAlAlbum(album.id, video.id))
        assertFalse("Repetida no es error", api.agregarAlAlbum(album.id, video.id))
        assertEquals(2, api.albumes().single().cantidad)
        assertNotNull(api.albumes().single().portada)
        assertEquals(setOf(foto.id, video.id), api.pagina(Filtro.TODO, "", null, album = album.id).elementos.map { it.id }.toSet())
        api.quitarDelAlbum(album.id, video.id)
        assertEquals(listOf(foto.id), api.pagina(Filtro.TODO, "", null, album = album.id).elementos.map { it.id })
        assertEquals(File(dir, "foto.jpg").length(), api.ficha(foto.id).tamano)
        assertTrue(foto.hora, Regex("\\d\\d:\\d\\d").matches(foto.hora))

        // Espacios separados
        api.crearPersona("Pareja", "pareja@nexumid.cl", "inicial-123")
        assertEquals(2, api.personas().size)
        val admin = s
        s = api.entrar(url, "pareja@nexumid.cl", "inicial-123")
        assertFalse(api.perfil().admin)
        assertEquals(0, api.pagina(Filtro.TODO, "", null).elementos.size)
        assertTrue(espera<ErrorServidor> { runBlocking { api.original(foto.id) } }.codigo in 400..404)
        assertEquals("No ve álbumes ajenos", 0, api.albumes().size)
        assertTrue(espera<ErrorServidor> { runBlocking { api.pagina(Filtro.TODO, "", null, album = album.id) } }.codigo in 400..404)
        assertTrue(espera<ErrorServidor> { runBlocking { api.ficha(foto.id) } }.codigo in 400..404)
        assertEquals(403, espera<ErrorServidor> { runBlocking { api.personas() } }.codigo)
        api.cambiarClave("inicial-123", "definitiva-456")
        s = api.entrar(url, "pareja@nexumid.cl", "definitiva-456")
        api.salir()
        assertEquals(401, espera<ErrorServidor> { runBlocking { api.perfil() } }.codigo)
        s = admin
        api.eliminarAlbum(album.id)
        assertEquals(0, api.albumes().size)
        assertEquals(2, api.pagina(Filtro.TODO, "", null).elementos.size)
    }

    @Test fun nextcloud() = runBlocking {
        val url = Direccion.normalizar("127.0.0.1:8080")
        val c = CuentaNube(url, "admin", clave)
        val api = Nextcloud(OkHttpClient()) { c }
        val s = Nextcloud(OkHttpClient()) { null }.solicitar(url)
        assertTrue(s.paginaEntrada.contains("/login/v2/flow/"))
        assertNull(Nextcloud(OkHttpClient()) { null }.consultar(s))

        api.crearCarpeta("Año ñ & 100%")
        assertEquals(405, espera<ErrorServidor> { runBlocking { api.crearCarpeta("Año ñ & 100%") } }.codigo)
        val chico = Random(1).nextBytes(20_000)
        api.subir("Año ñ & 100%/informe #1.pdf", chico.size.toLong(), 1_700_000_000_000, "t-chico", { chico.inputStream() }) { }
        val a = api.listar("Año ñ & 100%").single()
        assertEquals("informe #1.pdf", a.nombre)
        assertEquals(20_000L, a.tamano)
        assertEquals(1_700_000_000_000, a.modificado)
        assertArrayEquals(chico, api.abrir(a.ruta).use { it.body!!.bytes() })
        assertEquals("informe #1 (2).pdf", api.nombreLibre(a.padre, a.nombre))

        // Subida por partes, cortada a la mitad y retomada
        val grande = Random(2).nextBytes(17 * 1024 * 1024)
        val parte = 5L * 1024 * 1024
        var enviadas = 0
        espera<IOException> { runBlocking { api.subir("copia.zip", grande.size.toLong(), 1_700_000_000_000, "t-grande", { enviadas++; grande.inputStream() }, { enviadas < 2 }, parte) { } } }
        assertNull(api.datos("copia.zip"))
        assertEquals(2, enviadas)
        api.subir("copia.zip", grande.size.toLong(), 1_700_000_000_000, "t-grande", { enviadas++; grande.inputStream() }, { true }, parte) { }
        assertEquals("Debe enviar solo las partes que faltaban", 4, enviadas)
        assertArrayEquals(grande, api.abrir("copia.zip").use { it.body!!.bytes() })
        // Repetir una subida ya terminada no hace nada
        api.subir("copia.zip", grande.size.toLong(), 0, "t-grande", { enviadas++; grande.inputStream() }, { true }, parte) { }
        assertEquals(4, enviadas)

        api.copiar("copia.zip", "Año ñ & 100%/copia.zip")
        assertEquals(412, espera<ErrorServidor> { runBlocking { api.mover("copia.zip", "Año ñ & 100%/copia.zip") } }.codigo)
        api.mover("copia.zip", "renombrada.zip")
        assertNull(api.datos("copia.zip"))
        val enlace = api.compartir("renombrada.zip", "Clave-larga-2026", java.time.LocalDate.now().plusDays(7).toString())
        assertTrue(enlace, enlace.contains("/s/"))
        api.eliminar("renombrada.zip")
        api.eliminar("Año ñ & 100%")
        assertNull(api.datos("Año ñ & 100%"))
    }
}
