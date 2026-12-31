package cl.smartboxconnect.boxi.data

import android.content.Context
import android.os.Handler
import android.os.Looper
import org.json.JSONObject
import java.io.IOException
import java.net.HttpURLConnection
import java.net.URL
import java.util.concurrent.Executors

/**
 * Conexión con el cerebro (servidor/atencion.py). El «código de conexión» trae la dirección y
 * la clave, y se guarda aparte: no sale en «Copiar configuración».
 */
class Brain(context: Context, private val open: (URL) -> HttpURLConnection) {

    sealed class Answer {
        /** @property turn se confirma con [confirm] cuando el mensaje sí se envió. */
        data class Reply(val text: String, val turn: Long) : Answer()
        data class Person(val reason: String) : Answer()
        /** No contestó: se responde como si no hubiera cerebro. */
        data class Failed(val reason: String) : Answer()
    }

    private val prefs = context.applicationContext.getSharedPreferences("boxi_brain", Context.MODE_PRIVATE)
    private val pool = Executors.newFixedThreadPool(3)
    private val main = Handler(Looper.getMainLooper())

    val connected: Boolean get() = prefs.contains(CODE)

    /** @return null si quedó guardado, o qué está mal. */
    fun connect(code: String): String? {
        val c = code.trim()
        val m = FORMAT.matchEntire(c) ?: return "Ese código no es válido. Cópialo completo, desde http hasta el final."
        if (m.groupValues[1] == "http" && !isPrivate(m.groupValues[2])) return "Esa dirección no es de tu red ni de Tailscale."
        prefs.edit().putString(CODE, c).apply()
        return null
    }

    fun disconnect() = prefs.edit().remove(CODE).apply()

    /** Las respuestas llegan siempre en el hilo principal. */
    fun ask(client: String, text: String, knows: String, hours: String, open: Boolean, done: (Answer) -> Unit) {
        val body = JSONObject().put("cliente", client).put("texto", text).put("sabe", knows).put("horario", hours).put("abierto", open)
        run({
            val o = call("POST", "/responder", body, 60_000)
            when (o.optString("accion")) {
                "responder" -> Answer.Reply(o.getString("texto"), o.getLong("turno"))
                "persona" -> Answer.Person(o.optString("motivo", "Necesita una persona"))
                else -> Answer.Failed("respuesta rara")
            }
        }, { Answer.Failed(it) }, done)
    }

    fun confirm(turn: Long) = run({ call("POST", "/confirmar", JSONObject().put("turno", turn), 10_000) }, { null }, {})

    fun forget(client: String, done: (Boolean) -> Unit = {}) =
        run({ call("POST", "/olvidar", JSONObject().put("cliente", client), 10_000); true }, { false }, done)

    fun status(done: (String) -> Unit) = run({ call("GET", "/estado", null, 40_000).optString("texto") }, { "No conecta: $it" }, done)

    private fun <T> run(work: () -> T, failed: (String) -> T, done: (T) -> Unit) {
        pool.execute {
            val r = try {
                work()
            } catch (e: Exception) {
                failed(e.message?.takeIf { e is BrainException } ?: "revisa que el servidor esté encendido y Tailscale conectado")
            }
            main.post { done(r) }
        }
    }

    /** Problema de conexión con una explicación para mostrar. */
    class BrainException(message: String) : IOException(message)

    private fun call(method: String, path: String, body: JSONObject?, timeout: Int): JSONObject {
        val (base, key) = prefs.getString(CODE, null)?.split('#', limit = 2) ?: throw BrainException("falta el código de conexión")
        val c = open(URL(base + path))
        try {
            c.requestMethod = method
            c.connectTimeout = 8_000
            c.readTimeout = timeout
            c.instanceFollowRedirects = false
            c.setRequestProperty("Authorization", "Bearer $key")
            if (body != null) {
                c.doOutput = true
                c.setRequestProperty("Content-Type", "application/json; charset=utf-8")
                c.outputStream.use { it.write(body.toString().toByteArray()) }
            }
            val status = c.responseCode
            if (c.getHeaderField("X-Puente") != null) throw BrainException("la conexión integrada funciona, pero el servidor no responde. Revisa que esté encendido y que el código tenga la dirección de Tailscale (100…)")
            val ok = status == 200
            val text = (if (ok) c.inputStream else c.errorStream)?.use { it.readBytes().toString(Charsets.UTF_8) }.orEmpty()
            val json = runCatching { JSONObject(text) }.getOrElse { JSONObject() }
            if (!ok) throw BrainException(json.optString("message").ifEmpty { "error ${c.responseCode}" })
            return json
        } finally {
            c.disconnect()
        }
    }

    private companion object {
        const val CODE = "code"
        val FORMAT = Regex("(https?)://([A-Za-z0-9.-]+)(?::\\d{2,5})?#[A-Za-z0-9]{20,100}")

        /** Red de la casa o Tailscale (100.64.0.0/10). */
        fun isPrivate(host: String): Boolean {
            val p = host.split('.').map { it.toIntOrNull() ?: return false }
            if (p.size != 4 || p.any { it !in 0..255 }) return false
            return p[0] == 10 || (p[0] == 192 && p[1] == 168) || (p[0] == 172 && p[1] in 16..31) || (p[0] == 100 && p[1] in 64..127)
        }
    }
}
