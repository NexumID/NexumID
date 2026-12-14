package cl.smartboxconnect.tienda

import java.io.IOException
import java.net.HttpURLConnection
import java.net.URL

/** Conexiones HTTP que siguen redirecciones (incluido http -> https, que Android no sigue solo). */
object Red {
    private const val AGENTE = "Mozilla/5.0 (Linux; Android) SmartBoxConnectTienda/1.0"

    fun conectar(urlInicial: String, timeout: Int = 20000): HttpURLConnection {
        var url = urlInicial
        for (i in 0 until 10) {
            val c = URL(url).openConnection() as HttpURLConnection
            c.instanceFollowRedirects = false
            c.connectTimeout = timeout
            c.readTimeout = timeout
            c.setRequestProperty("User-Agent", AGENTE)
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
                    c.disconnect()
                    throw IOException(
                        if (codigo == 404) "El enlace ya no existe (404). Revisa el catálogo."
                        else "El servidor respondió con error $codigo"
                    )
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
}
