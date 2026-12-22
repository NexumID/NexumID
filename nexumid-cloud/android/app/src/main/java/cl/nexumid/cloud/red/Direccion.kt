package cl.nexumid.cloud.red

import okhttp3.HttpUrl
import okhttp3.HttpUrl.Companion.toHttpUrlOrNull

/** Reglas para la dirección del servidor: HTTPS en cualquier parte, HTTP solo en red privada. */
object Direccion {

    class Invalida(mensaje: String) : Exception(mensaje)

    fun normalizar(texto: String): HttpUrl {
        var t = texto.trim().trimEnd('/')
        if (t.isEmpty()) throw Invalida("Escribe la dirección del servidor.")
        if (!t.contains("://")) {
            val host = t.substringBefore('/').substringBefore(':')
            t = (if (esPrivado(host)) "http://" else "https://") + t
        }
        val url = t.toHttpUrlOrNull() ?: throw Invalida("La dirección no es válida.")
        if (!url.isHttps && !esPrivado(url.host)) {
            throw Invalida("Fuera de tu red local la dirección debe empezar con https://")
        }
        return HttpUrl.Builder().scheme(url.scheme).host(url.host).port(url.port).build()
    }

    fun esPrivado(host: String): Boolean {
        val p = host.split('.')
        if (p.size != 4) return false
        val n = p.map { it.toIntOrNull()?.takeIf { v -> v in 0..255 } ?: return false }
        return n[0] == 10 || n[0] == 127 ||
            (n[0] == 172 && n[1] in 16..31) ||
            (n[0] == 192 && n[1] == 168)
    }
}
