package cl.nexumid.cloud

import cl.nexumid.cloud.red.Direccion
import cl.nexumid.cloud.red.ErrorServidor
import cl.nexumid.cloud.red.Filtro
import cl.nexumid.cloud.red.Immich
import cl.nexumid.cloud.red.Sesion
import kotlinx.coroutines.runBlocking
import okhttp3.OkHttpClient
import okhttp3.mockwebserver.MockResponse
import okhttp3.mockwebserver.MockWebServer
import org.json.JSONObject
import org.junit.After
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertThrows
import org.junit.Assert.assertTrue
import org.junit.Before
import org.junit.Test
import java.time.Instant

class ImmichTest {
    private val servidor = MockWebServer()
    private var sesion: Sesion? = null
    private val api = Immich(OkHttpClient()) { sesion }

    @Before fun iniciar() {
        servidor.start()
        sesion = Sesion(url(), "TOKEN", "u1", "Gerardo", "a@b.cl")
    }

    @After fun cerrar() = servidor.shutdown()

    private fun url() = Direccion.normalizar("http://127.0.0.1:${servidor.port}")
    private fun responder(codigo: Int, cuerpo: String) = servidor.enqueue(MockResponse().setResponseCode(codigo).setBody(cuerpo))

    @Test fun direcciones() {
        assertEquals("http://192.168.1.6:2283/", Direccion.normalizar("192.168.1.6:2283").toString())
        assertEquals("https://fotos.nexumid.cl/", Direccion.normalizar(" fotos.nexumid.cl/ ").toString())
        assertThrows(Direccion.Invalida::class.java) { Direccion.normalizar("http://fotos.nexumid.cl") }
        assertThrows(Direccion.Invalida::class.java) { Direccion.normalizar("http://8.8.8.8:2283") }
        assertFalse(Direccion.esPrivado("172.32.0.1"))
        assertFalse(Direccion.esPrivado("192.168.1.6.evil.com"))
    }

    @Test fun pingYEntradaNoEnvianToken() = runBlocking {
        responder(200, """{"res":"pong"}""")
        assertTrue(api.responde())
        assertNull(servidor.takeRequest().getHeader("Authorization"))
        responder(201, """{"accessToken":"T2","userId":"u","name":"G","userEmail":"a@b.cl"}""")
        assertEquals("T2", api.entrar(url(), " a@b.cl ", "x").token)
        val r = servidor.takeRequest()
        assertNull(r.getHeader("Authorization"))
        assertEquals("a@b.cl", JSONObject(r.body.readUtf8()).getString("email"))
    }

    @Test fun tokenSoloAlServidorConfigurado() = runBlocking {
        val otro = MockWebServer().apply { start(); enqueue(MockResponse().setBody("{}")) }
        api.http.newCall(okhttp3.Request.Builder().url("http://127.0.0.1:${otro.port}/x").build()).execute().close()
        assertNull(otro.takeRequest().getHeader("Authorization"))
        otro.shutdown()
        responder(200, """{"major":4,"minor":0,"patch":1}""")
        assertEquals("4.0.1", api.version())
        assertEquals("Bearer TOKEN", servidor.takeRequest().getHeader("Authorization"))
    }

    @Test fun consultaDeGaleria() {
        val j = Immich.consulta(Filtro.VIDEOS, " playa ", "abc")
        val f = j.getJSONObject("filter")
        assertEquals("VIDEO", f.getJSONObject("type").getString("eq"))
        assertEquals("playa", f.getJSONObject("originalFileName").getString("like"))
        assertTrue(f.getJSONObject("trashedAt").isNull("eq"))
        assertEquals("abc", j.getString("cursor"))
    }

    @Test fun leePagina() {
        val p = Immich.leerPagina(JSONObject("""{"assets":{"count":1,"nextCursor":null,"items":[{"id":"1","type":"VIDEO","originalFileName":"v.mp4","localDateTime":"2026-12-16T21:00:00.000Z","duration":61000,"isFavorite":true,"originalMimeType":"video/mp4"}]}}"""))
        assertNull(p.siguiente)
        assertEquals("2026-12-16", p.elementos[0].dia)
        assertEquals(61000L, p.elementos[0].duracionMs)
    }

    @Test fun duplicados() = runBlocking {
        responder(200, """{"results":[{"id":"0","action":"accept"}]}""")
        assertFalse(api.yaExiste("aa"))
        responder(200, """{"results":[{"id":"0","action":"reject","reason":"duplicate","assetId":"x"}]}""")
        assertTrue(api.yaExiste("aa"))
        responder(200, """{"results":[{"id":"0","action":"reject","reason":"unsupported-format"}]}""")
        val e = runCatching { api.yaExiste("aa") }.exceptionOrNull()
        assertTrue(e is ErrorServidor)
    }

    @Test fun subidaCompleta() = runBlocking {
        responder(201, """{"id":"x","status":"created"}""")
        val datos = ByteArray(300_000) { (it % 251).toByte() }
        var enviado = 0L
        api.subir("foto ñ.jpg", "image/jpeg", datos.size.toLong(), "abc", Instant.EPOCH, Instant.EPOCH, { datos.inputStream() }) { enviado = it }
        val r = servidor.takeRequest()
        assertEquals("/api/assets", r.path)
        assertEquals("abc", r.getHeader("x-immich-checksum"))
        assertEquals(datos.size.toLong(), enviado)
        val cuerpo = r.body.readByteArray()
        assertTrue(cuerpo.size > datos.size)
        val texto = String(cuerpo, Charsets.UTF_8)
        assertTrue(texto.contains("name=\"assetData\"; filename=\"foto ñ.jpg\""))
        assertTrue(texto.contains("1970-01-01T00:00:00Z"))
    }

    @Test fun sesionVencida() = runBlocking {
        responder(401, """{"message":"Invalid user token"}""")
        val e = runCatching { api.almacenamiento() }.exceptionOrNull() as ErrorServidor
        assertEquals(401, e.codigo)
    }
}
