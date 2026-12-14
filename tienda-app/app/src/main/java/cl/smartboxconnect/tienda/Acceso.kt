package cl.smartboxconnect.tienda

import android.content.Context
import org.json.JSONObject
import java.io.File
import java.security.MessageDigest
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

/**
 * Códigos de acceso creados en el panel. El archivo público solo trae la huella SHA-256
 * de cada código (con sal), su vencimiento y si está activo.
 */
object Acceso {
    sealed class Resultado {
        class Valido(val vence: String) : Resultado()
        class Rechazado(val motivo: String) : Resultado()
    }

    private const val PREFS = "acceso"

    fun guardado(ctx: Context): String =
        ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getString("codigo", "") ?: ""

    fun guardar(ctx: Context, codigo: String) {
        ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putString("codigo", codigo).apply()
    }

    fun salir(ctx: Context) {
        ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().remove("codigo").apply()
    }

    fun normalizar(c: String) = c.uppercase(Locale.ROOT).filter { it in 'A'..'Z' || it in '0'..'9' }

    /** Revisa el código contra la lista en línea; sin internet usa la última copia guardada. */
    fun verificar(ctx: Context, codigo: String): Resultado {
        val cache = File(ctx.filesDir, "accesos.json")
        val texto = try {
            Red.texto(Config.ACCESOS_URL + "?t=" + System.currentTimeMillis() / 60000).also { cache.writeText(it) }
        } catch (e: Exception) {
            if (cache.exists()) cache.readText()
            else return Resultado.Rechazado("Sin conexión. Conéctate a internet para validar tu código.")
        }
        return try {
            val raiz = JSONObject(texto)
            val sal = raiz.optString("sal")
            val huella = sha256(sal + normalizar(codigo))
            val lista = raiz.optJSONArray("codigos") ?: return Resultado.Rechazado("Código no válido")
            for (i in 0 until lista.length()) {
                val o = lista.optJSONObject(i) ?: continue
                if (o.optString("h") != huella) continue
                if (!o.optBoolean("activo", true)) return Resultado.Rechazado("Este código fue desactivado. Contacta a Smart Box Connect.")
                val vence = o.optString("vence")
                if (vence.isNotBlank() && vence < hoy()) return Resultado.Rechazado("Tu código venció el ${fecha(vence)}. Pide la renovación a Smart Box Connect.")
                return Resultado.Valido(vence)
            }
            Resultado.Rechazado("Código no válido. Revísalo e intenta de nuevo.")
        } catch (e: Exception) {
            Resultado.Rechazado("No se pudo leer la lista de códigos. Intenta más tarde.")
        }
    }

    fun fecha(iso: String): String = if (iso.isBlank()) "sin vencimiento" else iso.split("-").reversed().joinToString("-")

    private fun hoy(): String = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(Date())

    private fun sha256(s: String): String =
        MessageDigest.getInstance("SHA-256").digest(s.toByteArray(Charsets.UTF_8))
            .joinToString("") { "%02x".format(it) }
}
