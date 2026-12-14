package cl.smartboxconnect.tienda

import org.json.JSONObject
import java.io.IOException
import java.net.HttpURLConnection
import java.net.URL

/** Conexiones HTTP que siguen redirecciones (incluido http -> https, que Android no sigue solo). */
object Red {
    private const val AGENTE = "Mozilla/5.0 (Linux; Android) SmartBoxConnectTienda/1.0"

    /** Error HTTP con su código (401, 404…) y el mensaje que mandó el servidor, si vino. */
    class ErrorHttp(val codigo: Int, mensaje: String) : IOException(mensaje)

    fun conectar(urlInicial: String, timeout: Int = 20000, cabeceras: Map<String, String> = emptyMap()): HttpURLConnection {
        var url = urlInicial
        for (i in 0 until 10) {
            val c = URL(url).openConnection() as HttpURLConnection
            c.instanceFollowRedirects = false
            c.connectTimeout = timeout
            c.readTimeout = timeout
            c.setRequestProperty("User-Agent", AGENTE)
            for ((k, v) in cabeceras) c.setRequestProperty(k, v)
            val codigo = c.responseCode
            when {
                codigo in 300..399 -> {
                    val destino = c.getHeaderField("Location")
                    c.disconnect()
                    if (destino.isNullOrBlank()) throw IOException("Redirección sin destino")
                    url = URL(URL(url), destino).toString()
                }
                codigo in 200..299 -> return c
                else -> {
                    val servidor = leerError(c)
                    c.disconnect()
                    throw ErrorHttp(codigo, servidor ?: when (codigo) {
                        401, 403 -> "Tu acceso no es válido. Vuelve a ingresar tu código."
                        404 -> "El enlace ya no existe (404). Avísale a Smart Box Connect."
                        416 -> "Rango no válido"
                        else -> "El servidor respondió con error $codigo"
                    })
                }
            }
        }
        throw IOException("Demasiadas redirecciones")
    }

    fun texto(url: String): String {
        val c = conectar(url)
        try {
            return c.inputStream.bufferedReader().use { it.readText() }
        } finally {
            c.disconnect()
        }
    }

    /** POST con JSON. Devuelve el código HTTP y la respuesta (también cuando es un error). */
    fun postJson(url: String, cuerpo: JSONObject, timeout: Int = 15000): Pair<Int, JSONObject> {
        val c = URL(url).openConnection() as HttpURLConnection
        try {
            c.requestMethod = "POST"
            c.connectTimeout = timeout
            c.readTimeout = timeout
            c.doOutput = true
            c.setRequestProperty("Content-Type", "application/json")
            c.setRequestProperty("User-Agent", AGENTE)
            c.outputStream.use { it.write(cuerpo.toString().toByteArray(Charsets.UTF_8)) }
            val codigo = c.responseCode
            val txt = (if (codigo < 400) c.inputStream else c.errorStream)?.bufferedReader()?.use { it.readText() }.orEmpty()
            val j = try { JSONObject(txt) } catch (e: Exception) { JSONObject() }
            return codigo to j
        } finally {
            c.disconnect()
        }
    }

    private fun leerError(c: HttpURLConnection): String? = try {
        val t = c.errorStream?.bufferedReader()?.use { it.readText() }.orEmpty()
        JSONObject(t).optString("error").ifBlank { null }
    } catch (e: Exception) {
        null
    }
}
