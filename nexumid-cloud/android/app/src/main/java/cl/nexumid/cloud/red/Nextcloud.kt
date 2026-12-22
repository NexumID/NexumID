package cl.nexumid.cloud.red

import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import okhttp3.Credentials
import okhttp3.FormBody
import okhttp3.HttpUrl
import okhttp3.HttpUrl.Companion.toHttpUrlOrNull
import okhttp3.Interceptor
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.OkHttpClient
import okhttp3.Request
import okhttp3.RequestBody
import okhttp3.RequestBody.Companion.toRequestBody
import okhttp3.Response
import okio.BufferedSink
import org.json.JSONException
import org.json.JSONObject
import org.w3c.dom.Element
import java.io.IOException
import java.io.InputStream
import java.time.ZonedDateTime
import java.time.format.DateTimeFormatter
import java.util.concurrent.TimeUnit
import javax.xml.parsers.DocumentBuilderFactory

/** La clave es una contraseña de aplicación de Nextcloud: se puede revocar y no es la del usuario. */
data class CuentaNube(val servidor: HttpUrl, val usuario: String, val clave: String)

data class Archivo(
    /** Ruta desde la raíz del usuario, sin barra inicial ni final. */
    val ruta: String, val carpeta: Boolean, val tamano: Long, val modificado: Long,
    val mime: String?, val id: String?, val conVista: Boolean,
) {
    val nombre get() = ruta.substringAfterLast('/')
    val padre get() = ruta.substringBeforeLast('/', "")
}

class Solicitud(val paginaEntrada: String, internal val sondeo: HttpUrl, internal val ficha: String, internal val servidor: HttpUrl)

/** Cliente de las API documentadas de Nextcloud: Login Flow v2, WebDAV, subida por partes y OCS. */
class Nextcloud(base: OkHttpClient, private val cuenta: () -> CuentaNube?) {

    /** Agrega las credenciales solo a peticiones dirigidas al Nextcloud configurado. */
    val credenciales = Interceptor { cadena ->
        val r = cadena.request()
        val c = cuenta()
        if (!r.url.isHttps && !Direccion.esPrivado(r.url.host)) throw IOException("Conexión sin cifrar bloqueada fuera de la red local.")
        val mismo = c != null && r.url.scheme == c.servidor.scheme && r.url.host == c.servidor.host && r.url.port == c.servidor.port
        cadena.proceed(
            if (mismo) r.newBuilder().header("Authorization", Credentials.basic(c!!.usuario, c.clave, Charsets.UTF_8)).build() else r,
        )
    }

    private val http = base.newBuilder()
        .connectTimeout(10, TimeUnit.SECONDS).readTimeout(5, TimeUnit.MINUTES).writeTimeout(2, TimeUnit.MINUTES)
        .followSslRedirects(false).followRedirects(false)
        .addNetworkInterceptor(credenciales)
        .build()

    private fun actual() = cuenta() ?: throw IOException("Nextcloud no está conectado.")

    // ---------- Conexión ----------

    suspend fun solicitar(servidor: HttpUrl): Solicitud {
        val estado = json(Request.Builder().url(servidor.con("status.php")).build())
        if (!estado.optBoolean("installed")) throw ErrorServidor(200, "Nextcloud todavía no termina su instalación.")
        val j = json(
            Request.Builder().url(servidor.con("index.php/login/v2")).header("User-Agent", "NexumID Cloud (Android)")
                .post(ByteArray(0).toRequestBody()).build(),
        )
        val p = j.getJSONObject("poll")
        val sondeo = p.getString("endpoint").toHttpUrlOrNull()
        val pagina = j.getString("login").toHttpUrlOrNull()
        // La respuesta no puede desviarnos a otro equipo
        if (sondeo == null || pagina == null || sondeo.host != servidor.host || pagina.host != servidor.host) {
            throw ErrorServidor(200, "Nextcloud respondió con otra dirección. Revisa sus dominios de confianza.")
        }
        return Solicitud(pagina.toString(), sondeo, p.getString("token"), servidor)
    }

    /** null mientras la persona no haya autorizado en el navegador. */
    suspend fun consultar(s: Solicitud): CuentaNube? {
        val r = Request.Builder().url(s.sondeo).post(FormBody.Builder().add("token", s.ficha).build()).build()
        val j = try {
            json(r)
        } catch (e: ErrorServidor) {
            if (e.codigo == 404) return null else throw e
        }
        val provisoria = CuentaNube(s.servidor, j.getString("loginName"), j.getString("appPassword"))
        return provisoria.copy(usuario = identificador(provisoria))
    }

    /** WebDAV necesita el identificador real, que puede no ser el nombre con que se entró. */
    private suspend fun identificador(c: CuentaNube): String {
        val r = Request.Builder().url(c.servidor.con("ocs/v2.php/cloud/user")).header("OCS-APIRequest", "true").header("Accept", "application/json")
            .header("Authorization", Credentials.basic(c.usuario, c.clave, Charsets.UTF_8)).build()
        return json(r).getJSONObject("ocs").getJSONObject("data").getString("id")
    }

    suspend fun revocar() {
        texto(Request.Builder().url(actual().servidor.con("ocs/v2.php/core/apppassword")).header("OCS-APIRequest", "true").delete().build())
    }

    // ---------- Archivos ----------

    private fun url(ruta: String): HttpUrl = actual().let { c ->
        c.servidor.con("remote.php/dav/files").newBuilder().addPathSegment(c.usuario)
            .apply { ruta.split('/').filter { it.isNotEmpty() }.forEach { addPathSegment(it) } }.build()
    }

    suspend fun listar(ruta: String): List<Archivo> {
        val base = url(ruta)
        val xml = texto(Request.Builder().url(base).header("Depth", "1").method("PROPFIND", PROPIEDADES.toRequestBody(XML)).build())
        return leerLista(xml, url("")).filter { it.ruta != ruta.trim('/') }
            .sortedWith(compareBy<Archivo> { !it.carpeta }.thenBy(String.CASE_INSENSITIVE_ORDER) { it.nombre })
    }

    /** null si no existe. */
    suspend fun datos(ruta: String): Archivo? = try {
        leerLista(texto(Request.Builder().url(url(ruta)).header("Depth", "0").method("PROPFIND", PROPIEDADES.toRequestBody(XML)).build()), url("")).firstOrNull()
    } catch (e: ErrorServidor) {
        if (e.codigo == 404) null else throw e
    }

    suspend fun crearCarpeta(ruta: String) {
        texto(Request.Builder().url(url(ruta)).method("MKCOL", null).build())
    }

    suspend fun mover(de: String, a: String) = trasladar("MOVE", de, a)
    suspend fun copiar(de: String, a: String) = trasladar("COPY", de, a)

    /** Nunca reemplaza: si el destino existe, Nextcloud responde 412. */
    private suspend fun trasladar(metodo: String, de: String, a: String) {
        texto(Request.Builder().url(url(de)).header("Destination", url(a).toString()).header("Overwrite", "F").method(metodo, null).build())
    }

    /** Va a la papelera de Nextcloud. */
    suspend fun eliminar(ruta: String) {
        texto(Request.Builder().url(url(ruta)).delete().build())
    }

    suspend fun abrir(ruta: String): Response = withContext(Dispatchers.IO) {
        val r = http.newCall(Request.Builder().url(url(ruta)).build()).esperar()
        if (!r.isSuccessful) r.use { throw fallo(it.code, it.body?.string()) }
        r
    }

    fun vista(id: String) = actual().servidor.con("index.php/core/preview").newBuilder()
        .addQueryParameter("fileId", id).addQueryParameter("x", "256").addQueryParameter("y", "256").addQueryParameter("a", "0").build().toString()

    /** Nombre libre en la carpeta: «informe.pdf», «informe (2).pdf»… */
    suspend fun nombreLibre(carpeta: String, nombre: String): String {
        val usados = listar(carpeta).map { it.nombre.lowercase() }.toSet()
        if (nombre.lowercase() !in usados) return nombre
        val punto = nombre.lastIndexOf('.').takeIf { it > 0 } ?: nombre.length
        return generateSequence(2) { it + 1 }.map { "${nombre.substring(0, punto)} ($it)${nombre.substring(punto)}" }.first { it.lowercase() !in usados }
    }

    /**
     * Sube por partes. Con el mismo [transferencia] continúa donde quedó, mientras Nextcloud
     * conserve la carpeta temporal (24 horas sin actividad).
     */
    suspend fun subir(
        destino: String, tamano: Long, modificado: Long, transferencia: String,
        abrir: () -> InputStream, seguir: () -> Boolean = { true }, parte: Long = PARTE, avance: suspend (Long) -> Unit,
    ) {
        val c = actual()
        // Si la respuesta final se perdió, el archivo ya está completo en su destino
        datos(destino)?.let { if (it.tamano == tamano) return else throw ErrorServidor(412, "Ya existe un archivo con ese nombre.") }
        if (tamano <= parte) {
            val r = Request.Builder().url(url(destino)).header("X-OC-Mtime", "${modificado / 1000}").header("If-None-Match", "*")
                .put(Trozo(abrir, 0, tamano)).build()
            texto(r)
            avance(tamano)
            return
        }
        val carpeta = c.servidor.con("remote.php/dav/uploads").newBuilder().addPathSegment(c.usuario).addPathSegment(transferencia).build()
        val final = url(destino).toString()
        val hechas = try {
            partes(texto(Request.Builder().url(carpeta).header("Depth", "1").method("PROPFIND", PROPIEDADES.toRequestBody(XML)).build()))
        } catch (e: ErrorServidor) {
            if (e.codigo != 404) throw e
            texto(Request.Builder().url(carpeta).header("Destination", final).method("MKCOL", null).build())
            emptyMap()
        }
        var n = 1
        var desde = 0L
        while (desde < tamano) {
            if (!seguir()) throw IOException("Transferencia detenida.")
            val largo = minOf(parte, tamano - desde)
            val nombre = "%05d".format(java.util.Locale.ROOT, n)
            if (hechas[nombre] != largo) {
                texto(
                    Request.Builder().url(carpeta.newBuilder().addPathSegment(nombre).build()).header("Destination", final)
                        .header("OC-Total-Length", "$tamano").put(Trozo(abrir, desde, largo)).build(),
                )
            }
            desde += largo
            n++
            avance(desde)
        }
        texto(
            Request.Builder().url(carpeta.newBuilder().addPathSegment(".file").build()).header("Destination", final).header("Overwrite", "F")
                .header("OC-Total-Length", "$tamano").header("X-OC-Mtime", "${modificado / 1000}").method("MOVE", null).build(),
        )
    }

    suspend fun descartar(transferencia: String) {
        val c = actual()
        texto(Request.Builder().url(c.servidor.con("remote.php/dav/uploads").newBuilder().addPathSegment(c.usuario).addPathSegment(transferencia).build()).delete().build())
    }

    /** Enlace público protegido con clave y con fecha de término. */
    suspend fun compartir(ruta: String, clave: String, hasta: String): String {
        val f = FormBody.Builder().add("path", "/$ruta").add("shareType", "3").add("permissions", "1").add("password", clave).add("expireDate", hasta).build()
        val r = Request.Builder().url(actual().servidor.con("ocs/v2.php/apps/files_sharing/api/v1/shares"))
            .header("OCS-APIRequest", "true").header("Accept", "application/json").post(f).build()
        return json(r).getJSONObject("ocs").getJSONObject("data").getString("url")
    }

    // ---------- Interno ----------

    private class Trozo(val abrir: () -> InputStream, val desde: Long, val largo: Long) : RequestBody() {
        override fun contentType() = "application/octet-stream".toMediaType()
        override fun contentLength() = largo
        override fun writeTo(sink: BufferedSink) {
            abrir().use { e ->
                var salto = desde
                while (salto > 0) {
                    val n = e.skip(salto)
                    if (n > 0) salto -= n else if (e.read() < 0) throw IOException("El archivo cambió durante la subida.") else salto--
                }
                val b = ByteArray(64 * 1024)
                var quedan = largo
                while (quedan > 0) {
                    val n = e.read(b, 0, minOf(quedan, b.size.toLong()).toInt())
                    if (n < 0) throw IOException("El archivo cambió durante la subida.")
                    sink.write(b, 0, n)
                    quedan -= n
                }
            }
        }
    }

    private suspend fun texto(r: Request): String = withContext(Dispatchers.IO) {
        http.newCall(r).esperar().use {
            val t = it.body?.string().orEmpty()
            if (!it.isSuccessful) throw fallo(it.code, t)
            t
        }
    }

    private suspend fun json(r: Request) = try {
        JSONObject(texto(r))
    } catch (_: JSONException) {
        throw ErrorServidor(200, "La respuesta no parece ser de Nextcloud.")
    }

    companion object {
        const val PARTE = 10L * 1024 * 1024
        private val XML = "application/xml; charset=utf-8".toMediaType()
        private const val PROPIEDADES = """<?xml version="1.0"?><d:propfind xmlns:d="DAV:" xmlns:oc="http://owncloud.org/ns" xmlns:nc="http://nextcloud.org/ns"><d:prop><d:resourcetype/><d:getcontentlength/><d:getlastmodified/><d:getcontenttype/><oc:size/><oc:fileid/><nc:has-preview/></d:prop></d:propfind>"""

        private fun HttpUrl.con(ruta: String) = newBuilder().addPathSegments(ruta).build()

        private fun respuestas(xml: String): List<Element> {
            val f = DocumentBuilderFactory.newInstance().apply { isNamespaceAware = true }
            // Un DTD no tiene lugar en WebDAV: se rechaza antes de interpretar entidades
            if (xml.contains("<!DOCTYPE", ignoreCase = true)) throw ErrorServidor(200, "Respuesta no válida de Nextcloud.")
            val d = try {
                f.newDocumentBuilder().parse(xml.byteInputStream())
            } catch (_: org.xml.sax.SAXException) {
                throw ErrorServidor(200, "La respuesta no parece ser de Nextcloud.")
            }
            val l = d.getElementsByTagNameNS("DAV:", "response")
            return (0 until l.length).map { l.item(it) as Element }
        }

        private fun Element.valor(espacio: String, nombre: String) =
            getElementsByTagNameNS(espacio, nombre).item(0)?.textContent?.trim()?.takeIf { it.isNotEmpty() }

        private const val OC = "http://owncloud.org/ns"
        private const val NC = "http://nextcloud.org/ns"

        fun leerLista(xml: String, raiz: HttpUrl): List<Archivo> {
            val base = raiz.pathSegments.filter { it.isNotEmpty() }
            return respuestas(xml).mapNotNull { r ->
                val href = r.valor("DAV:", "href") ?: return@mapNotNull null
                val u = raiz.resolve(href) ?: return@mapNotNull null
                val seg = u.pathSegments.filter { it.isNotEmpty() }
                if (seg.size < base.size || seg.take(base.size) != base) return@mapNotNull null
                val carpeta = r.getElementsByTagNameNS("DAV:", "collection").length > 0
                Archivo(
                    ruta = seg.drop(base.size).joinToString("/"), carpeta = carpeta,
                    tamano = (r.valor("DAV:", "getcontentlength") ?: r.valor(OC, "size"))?.toLongOrNull() ?: 0,
                    modificado = r.valor("DAV:", "getlastmodified")?.let { f ->
                        runCatching { ZonedDateTime.parse(f, DateTimeFormatter.RFC_1123_DATE_TIME).toInstant().toEpochMilli() }.getOrNull()
                    } ?: 0,
                    mime = r.valor("DAV:", "getcontenttype"), id = r.valor(OC, "fileid"), conVista = r.valor(NC, "has-preview") == "true",
                )
            }
        }

        private fun partes(xml: String): Map<String, Long> = respuestas(xml).mapNotNull { r ->
            val n = r.valor("DAV:", "href")?.trimEnd('/')?.substringAfterLast('/') ?: return@mapNotNull null
            val t = r.valor("DAV:", "getcontentlength")?.toLongOrNull() ?: return@mapNotNull null
            if (n.length == 5 && n.all { it.isDigit() }) n to t else null
        }.toMap()

        private fun fallo(codigo: Int, cuerpo: String?): ErrorServidor {
            val c = cuerpo.orEmpty()
            val detalle = Regex("\"message\"\\s*:\\s*(\"(?:[^\"\\\\]|\\\\.)*\")").find(c)?.groupValues?.get(1)?.let { runCatching { JSONObject("{\"m\":$it}").getString("m") }.getOrNull() }
                ?: Regex("<s:message>(.*?)</s:message>").find(c)?.groupValues?.get(1)
            return ErrorServidor(
                codigo,
                when (codigo) {
                    401 -> "Nextcloud ya no acepta esta conexión. Desconéctala y vuelve a conectar."
                    404 -> "Ese archivo o carpeta ya no existe."
                    405, 412 -> "Ya existe algo con ese nombre."
                    423 -> "El archivo está en uso. Intenta de nuevo en un momento."
                    507 -> "No queda espacio en el servidor."
                    in 500..599 -> "Nextcloud tuvo un problema ($codigo)."
                    in 300..399 -> "Nextcloud redirige a otra dirección. Revisa la dirección del servidor."
                    else -> detalle?.take(200) ?: "Nextcloud respondió $codigo."
                },
            )
        }
    }
}
