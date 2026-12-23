package cl.nexumid.cloud.red

import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withContext
import okhttp3.Call
import okhttp3.Callback
import okhttp3.HttpUrl
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.MediaType.Companion.toMediaTypeOrNull
import okhttp3.MultipartBody
import okhttp3.OkHttpClient
import okhttp3.Request
import okhttp3.RequestBody
import okhttp3.RequestBody.Companion.toRequestBody
import okhttp3.Response
import okio.BufferedSink
import okio.source
import org.json.JSONArray
import org.json.JSONException
import org.json.JSONObject
import java.io.IOException
import java.io.InputStream
import java.time.Instant
import java.util.concurrent.TimeUnit
import kotlin.coroutines.resume
import kotlin.coroutines.resumeWithException

data class Sesion(val servidor: HttpUrl, val token: String, val usuarioId: String, val nombre: String, val correo: String)

data class Elemento(
    val id: String,
    val nombre: String,
    val esVideo: Boolean,
    /** Fecha local de la toma, AAAA-MM-DD */
    val dia: String,
    val duracionMs: Long?,
    val favorito: Boolean,
    val mime: String?,
    /** Hora local de la toma, HH:MM */
    val hora: String = "",
)

data class Album(val id: String, val nombre: String, val cantidad: Int, val portada: String?, val propio: Boolean)
data class Ficha(val tamano: Long?, val lugar: String?, val camara: String?, val ancho: Int?, val alto: Int?)
data class Perfil(val id: String, val nombre: String, val correo: String, val admin: Boolean, val conFoto: Boolean)
data class Recuerdo(val anio: Int, val elementos: List<Elemento>)
data class Pagina(val elementos: List<Elemento>, val siguiente: String?)
data class Almacenamiento(val total: Long, val usado: Long, val libre: Long)
data class Conteo(val fotos: Int, val videos: Int)
enum class Filtro { TODO, VIDEOS, FAVORITOS }

/** Error con respuesta del servidor. Los fallos de conexión son IOException. */
class ErrorServidor(val codigo: Int, mensaje: String) : Exception(mensaje)

/**
 * Cliente de la API de Immich 4. Usa solo interfaces que Immich marca como estables:
 * no usa /timeline (interna) ni /uploads (alfa en 4.0).
 */
class Immich(base: OkHttpClient, private val sesion: () -> Sesion?) {

    /** Agrega el token únicamente a peticiones dirigidas al servidor configurado. */
    val http: OkHttpClient = base.newBuilder()
        .connectTimeout(10, TimeUnit.SECONDS)
        .readTimeout(60, TimeUnit.SECONDS)
        .writeTimeout(60, TimeUnit.SECONDS)
        .followSslRedirects(false)
        .addNetworkInterceptor { cadena ->
            val r = cadena.request()
            val s = sesion()
            val mismo = s != null && r.url.scheme == s.servidor.scheme &&
                r.url.host == s.servidor.host && r.url.port == s.servidor.port
            if (!r.url.isHttps && !Direccion.esPrivado(r.url.host)) {
                throw IOException("Conexión sin cifrar bloqueada fuera de la red local.")
            }
            cadena.proceed(
                if (mismo && r.header(SIN_TOKEN) == null) {
                    r.newBuilder().header("Authorization", "Bearer ${s!!.token}").build()
                } else {
                    r.newBuilder().removeHeader(SIN_TOKEN).build()
                },
            )
        }
        .build()

    private val httpSubida = http.newBuilder()
        .readTimeout(5, TimeUnit.MINUTES)
        .writeTimeout(2, TimeUnit.MINUTES)
        .build()

    private fun raiz() = sesion()?.servidor ?: throw IOException("No hay sesión iniciada.")

    /** Comprueba que haya un Immich al otro lado, sin enviar credenciales. */
    suspend fun responde(servidor: HttpUrl = raiz()): Boolean = try {
        val r = Request.Builder().url(servidor.ruta("api/server/ping")).header(SIN_TOKEN, "1").build()
        json(r).optString("res") == "pong"
    } catch (e: CancellationException) {
        throw e
    } catch (_: Exception) {
        false
    }

    suspend fun entrar(servidor: HttpUrl, correo: String, clave: String): Sesion {
        val cuerpo = JSONObject().put("email", correo.trim()).put("password", clave)
        val r = Request.Builder().url(servidor.ruta("api/auth/login")).header(SIN_TOKEN, "1").post(cuerpo.cuerpo()).build()
        val j = json(r)
        return Sesion(servidor, j.getString("accessToken"), j.getString("userId"), j.optString("name"), j.optString("userEmail"))
    }

    suspend fun salir() {
        json(Request.Builder().url(raiz().ruta("api/auth/logout")).post(JSONObject().cuerpo()).build())
    }

    suspend fun version(): String {
        val j = json(get("api/server/version"))
        return "${j.getInt("major")}.${j.getInt("minor")}.${j.getInt("patch")}"
    }

    suspend fun almacenamiento(): Almacenamiento {
        val j = json(get("api/server/storage"))
        return Almacenamiento(j.getLong("diskSizeRaw"), j.getLong("diskUseRaw"), j.getLong("diskAvailableRaw"))
    }

    suspend fun conteo(): Conteo {
        val j = json(get("api/assets/statistics"))
        return Conteo(j.getInt("images"), j.getInt("videos"))
    }

    suspend fun perfil(): Perfil = leerPerfil(json(get("api/users/me")))

    /** Solo administradores. */
    suspend fun personas(): List<Perfil> {
        val a = JSONArray(texto(get("api/admin/users")))
        return (0 until a.length()).map { leerPerfil(a.getJSONObject(it)) }
    }

    /** Solo administradores. Crea una cuenta normal, con su espacio propio. */
    suspend fun crearPersona(nombre: String, correo: String, clave: String) {
        val j = JSONObject().put("name", nombre.trim()).put("email", correo.trim()).put("password", clave).put("isAdmin", false)
        json(Request.Builder().url(raiz().ruta("api/admin/users")).post(j.cuerpo()).build())
    }

    suspend fun cambiarClave(actual: String, nueva: String) {
        val j = JSONObject().put("password", actual).put("newPassword", nueva)
        json(Request.Builder().url(raiz().ruta("api/auth/change-password")).post(j.cuerpo()).build())
    }

    /** Recuerdos de "un día como hoy" que prepara Immich cada noche. */
    suspend fun recuerdos(dia: String): List<Recuerdo> {
        val u = raiz().ruta("api/memories").newBuilder().addQueryParameter("for", dia).build()
        val a = JSONArray(texto(Request.Builder().url(u).build()))
        return (0 until a.length()).mapNotNull { i ->
            val m = a.getJSONObject(i)
            val anio = m.optJSONObject("data")?.optInt("year") ?: 0
            val lista = m.getJSONArray("assets")
            val e = (0 until lista.length()).map { leerElemento(lista.getJSONObject(it)) }
            if (m.optString("type") != "on_this_day" || anio == 0 || e.isEmpty()) null else Recuerdo(anio, e)
        }.sortedByDescending { it.anio }
    }

    fun fotoPerfil(id: String) = raiz().ruta("api/users/$id/profile-image").toString()

    suspend fun pagina(filtro: Filtro, texto: String, cursor: String?, cantidad: Int = 200, album: String? = null): Pagina {
        val r = Request.Builder().url(raiz().ruta("api/search/metadata"))
            .post(consulta(filtro, texto, cursor, cantidad, album).cuerpo()).build()
        return leerPagina(json(r))
    }

    suspend fun favorito(id: String, valor: Boolean) {
        json(Request.Builder().url(raiz().ruta("api/assets/$id")).patch(JSONObject().put("isFavorite", valor).cuerpo()).build())
    }

    /** Tamaño, lugar y cámara. Immich los completa un rato después de subir la foto. */
    suspend fun ficha(id: String): Ficha {
        val x = json(get("api/assets/$id")).optJSONObject("exifInfo") ?: return Ficha(null, null, null, null, null)
        fun t(k: String) = if (x.isNull(k)) null else x.optString(k).trim().ifEmpty { null }
        fun n(k: String) = if (x.isNull(k)) null else x.optInt(k).takeIf { it > 0 }
        return Ficha(
            if (x.isNull("fileSizeInByte")) null else x.optLong("fileSizeInByte"),
            listOfNotNull(t("city"), t("country")).joinToString(", ").ifEmpty { null },
            listOfNotNull(t("make"), t("model")).joinToString(" ").ifEmpty { null },
            n("exifImageWidth"), n("exifImageHeight"),
        )
    }

    // ---------- Álbumes ----------

    suspend fun albumes(): List<Album> {
        val a = JSONArray(texto(get("api/albums")))
        val yo = sesion()?.usuarioId
        return (0 until a.length()).map { leerAlbum(a.getJSONObject(it), yo) }.sortedBy { it.nombre.lowercase() }
    }

    suspend fun crearAlbum(nombre: String, fotos: List<String> = emptyList()): Album {
        val j = JSONObject().put("albumName", nombre.trim()).put("assetIds", JSONArray(fotos))
        return leerAlbum(json(Request.Builder().url(raiz().ruta("api/albums")).post(j.cuerpo()).build()), sesion()?.usuarioId)
    }

    /** Devuelve false si la foto ya estaba en el álbum. */
    suspend fun agregarAlAlbum(album: String, foto: String): Boolean {
        val r = JSONArray(texto(Request.Builder().url(raiz().ruta("api/albums/$album/assets")).put(ids(foto)).build())).getJSONObject(0)
        if (r.optBoolean("success")) return true
        if (r.optString("error") == "duplicate") return false
        throw ErrorServidor(400, "El servidor no pudo agregar la foto al álbum.")
    }

    suspend fun quitarDelAlbum(album: String, foto: String) {
        val r = JSONArray(texto(Request.Builder().url(raiz().ruta("api/albums/$album/assets")).delete(ids(foto)).build())).getJSONObject(0)
        if (!r.optBoolean("success")) throw ErrorServidor(400, "El servidor no pudo quitar la foto del álbum.")
    }

    /** Borra solo el álbum: las fotos siguen en la galería. */
    suspend fun eliminarAlbum(id: String) {
        texto(Request.Builder().url(raiz().ruta("api/albums/$id")).delete().build())
    }

    private fun ids(foto: String) = JSONObject().put("ids", JSONArray().put(foto)).cuerpo()

    fun miniatura(id: String) = raiz().ruta("api/assets/$id/thumbnail").newBuilder().addQueryParameter("size", "thumbnail").build().toString()
    fun vista(id: String) = raiz().ruta("api/assets/$id/thumbnail").newBuilder().addQueryParameter("size", "preview").build().toString()
    fun video(id: String) = raiz().ruta("api/assets/$id/video/playback").toString()

    suspend fun original(id: String): Response {
        val r = httpSubida.newCall(get("api/assets/$id/original")).esperar()
        if (!r.isSuccessful) r.use { throw error(it.code, it.body?.string()) }
        return r
    }

    /** true si el archivo ya está en el servidor (incluye la papelera). */
    suspend fun yaExiste(sha1: String): Boolean {
        val cuerpo = JSONObject().put("assets", JSONArray().put(JSONObject().put("id", "0").put("checksum", sha1)))
        val r = json(Request.Builder().url(raiz().ruta("api/assets/bulk-upload-check")).post(cuerpo.cuerpo()).build())
            .getJSONArray("results").getJSONObject(0)
        if (r.getString("action") == "accept") return false
        if (r.optString("reason") == "duplicate") return true
        throw ErrorServidor(415, "Immich no admite este formato de archivo.")
    }

    suspend fun subir(
        nombre: String, mime: String?, tamano: Long, sha1: String,
        creado: Instant, modificado: Instant,
        abrir: () -> InputStream, avance: (Long) -> Unit,
    ) {
        val archivo = object : RequestBody() {
            override fun contentType() = mime?.toMediaTypeOrNull()
            override fun contentLength() = tamano
            override fun writeTo(sink: BufferedSink) {
                abrir().source().use { origen ->
                    var enviado = 0L
                    while (true) {
                        val n = origen.read(sink.buffer, 64 * 1024)
                        if (n == -1L) break
                        sink.emitCompleteSegments()
                        enviado += n
                        avance(enviado)
                    }
                }
            }
        }
        val cuerpo = MultipartBody.Builder().setType(MultipartBody.FORM)
            .addFormDataPart("fileCreatedAt", creado.toString())
            .addFormDataPart("fileModifiedAt", modificado.toString())
            .addFormDataPart("filename", nombre)
            .addFormDataPart("assetData", nombre, archivo)
            .build()
        val r = Request.Builder().url(raiz().ruta("api/assets")).header("x-immich-checksum", sha1).post(cuerpo).build()
        val estado = json(r, httpSubida).optString("status")
        if (estado != "created" && estado != "duplicate") throw ErrorServidor(500, "Respuesta inesperada del servidor.")
    }

    private fun get(ruta: String) = Request.Builder().url(raiz().ruta(ruta)).build()

    private suspend fun texto(r: Request, cliente: OkHttpClient = http): String = withContext(Dispatchers.IO) {
        cliente.newCall(r).esperar().use {
            val t = it.body?.string().orEmpty()
            if (!it.isSuccessful) throw error(it.code, t)
            t
        }
    }

    private suspend fun json(r: Request, cliente: OkHttpClient = http): JSONObject {
        val t = texto(r, cliente)
        return try {
            if (t.isBlank()) JSONObject() else JSONObject(t)
        } catch (_: JSONException) {
            throw ErrorServidor(200, "La respuesta no parece ser de Immich.")
        }
    }

    companion object {
        private const val SIN_TOKEN = "X-NexumID-Sin-Token"
        private val JSON = "application/json; charset=utf-8".toMediaType()

        private fun JSONObject.cuerpo() = toString().toRequestBody(JSON)
        private fun HttpUrl.ruta(r: String) = newBuilder().addPathSegments(r).build()

        fun consulta(filtro: Filtro, texto: String, cursor: String?, cantidad: Int = 200, album: String? = null): JSONObject {
            val f = JSONObject()
                .put("visibility", JSONObject().put("eq", "timeline"))
                .put("trashedAt", JSONObject().put("eq", JSONObject.NULL))
            when (filtro) {
                Filtro.TODO -> Unit
                Filtro.VIDEOS -> f.put("type", JSONObject().put("eq", "VIDEO"))
                Filtro.FAVORITOS -> f.put("isFavorite", JSONObject().put("eq", true))
            }
            if (album != null) f.put("albumIds", JSONObject().put("any", JSONArray().put(album)))
            if (texto.isNotBlank()) f.put("originalFileName", JSONObject().put("like", texto.trim()))
            val j = JSONObject()
                .put("filter", f)
                .put("orderBy", JSONObject().put("field", "localDateTime").put("direction", "desc"))
                .put("size", cantidad)
            if (cursor != null) j.put("cursor", cursor)
            return j
        }

        fun leerPagina(j: JSONObject): Pagina {
            val a = j.getJSONObject("assets")
            val lista = a.getJSONArray("items")
            val elementos = (0 until lista.length()).map { leerElemento(lista.getJSONObject(it)) }
            return Pagina(elementos, if (a.isNull("nextCursor")) null else a.getString("nextCursor"))
        }

        fun leerElemento(e: JSONObject) = Elemento(
            id = e.getString("id"),
            nombre = e.getString("originalFileName"),
            esVideo = e.getString("type") == "VIDEO",
            dia = e.getString("localDateTime").take(10),
            duracionMs = if (e.isNull("duration")) null else e.getLong("duration"),
            favorito = e.optBoolean("isFavorite"),
            mime = if (e.isNull("originalMimeType")) null else e.getString("originalMimeType"),
            hora = e.getString("localDateTime").drop(11).take(5),
        )

        fun leerAlbum(j: JSONObject, yo: String?) = Album(
            j.getString("id"), j.getString("albumName"), j.optInt("assetCount"),
            if (j.isNull("albumThumbnailAssetId")) null else j.getString("albumThumbnailAssetId"),
            // Immich pone siempre primero a quien creó el álbum
            j.optJSONArray("albumUsers")?.optJSONObject(0)?.optJSONObject("user")?.optString("id") == yo,
        )

        private fun leerPerfil(j: JSONObject) = Perfil(
            j.getString("id"), j.optString("name"), j.optString("email"), j.optBoolean("isAdmin"),
            !j.isNull("profileImagePath") && j.optString("profileImagePath").isNotBlank(),
        )

        private fun error(codigo: Int, cuerpo: String?): ErrorServidor {
            val detalle = try {
                JSONObject(cuerpo.orEmpty()).optString("message")
            } catch (_: JSONException) {
                ""
            }
            val mensaje = when (codigo) {
                401 -> "Correo o clave incorrectos, o la sesión venció."
                403 -> "Tu cuenta no tiene permiso para esto."
                413 -> "El servidor rechazó el archivo por tamaño."
                507 -> "El servidor no tiene espacio."
                in 500..599 -> "El servidor tuvo un problema ($codigo)."
                else -> "El servidor respondió $codigo. ${detalle.take(160)}".trim()
            }
            return ErrorServidor(codigo, mensaje)
        }
    }
}

internal suspend fun Call.esperar(): Response = suspendCancellableCoroutine { c ->
    c.invokeOnCancellation { cancel() }
    enqueue(object : Callback {
        override fun onFailure(call: Call, e: IOException) {
            if (c.isActive) c.resumeWithException(e)
        }

        override fun onResponse(call: Call, response: Response) {
            if (c.isActive) c.resume(response) else response.close()
        }
    })
}
