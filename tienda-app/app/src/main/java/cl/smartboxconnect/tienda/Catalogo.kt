package cl.smartboxconnect.tienda

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject
import java.io.File

data class AppItem(
    val id: String,
    val nombre: String,
    val descripcion: String,
    val categoria: String,
    val version: String,
    val versionCode: Long,
    val paquete: String,
    val icono: String,
    val codigo: String,
    val url: String,
    val tamano: String,
    val plataforma: String,
    val destacada: Boolean
)

class Resultado(val apps: List<AppItem>, val aviso: String?)

object Catalogo {

    /** Descarga el catálogo; si no hay internet usa la última copia guardada. */
    fun cargar(ctx: Context): Resultado {
        val cache = File(ctx.filesDir, "catalogo.json")
        return try {
            val sep = if ('?' in Config.CATALOGO_URL) "&" else "?"
            // El parámetro t evita que GitHub entregue una versión vieja en caché
            val texto = Red.texto(Config.CATALOGO_URL + sep + "t=" + System.currentTimeMillis() / 60000)
            val apps = parsear(texto)
            cache.writeText(texto)
            Resultado(apps, if (apps.isEmpty()) "El catálogo está vacío" else null)
        } catch (e: Exception) {
            try {
                if (cache.exists()) Resultado(parsear(cache.readText()), "Sin conexión: mostrando la última lista guardada")
                else Resultado(emptyList(), "No se pudo cargar el catálogo. Revisa tu internet.")
            } catch (e2: Exception) {
                Resultado(emptyList(), "El catálogo tiene un error de formato")
            }
        }
    }

    /**
     * Acepta {"apps":[...]} o directamente [...], y nombres de campo en español o inglés,
     * para que sirva también con el apps.json que ya usas.
     */
    fun parsear(texto: String): List<AppItem> {
        val t = texto.trim()
        val arr = if (t.startsWith("[")) JSONArray(t) else {
            val raiz = JSONObject(t)
            raiz.optJSONArray("apps") ?: raiz.optJSONArray("aplicaciones") ?: JSONArray()
        }
        val lista = ArrayList<AppItem>()
        for (i in 0 until arr.length()) {
            val o = arr.optJSONObject(i) ?: continue
            if (o.optBoolean("oculta", false)) continue
            val nombre = o.s("nombre", "name", "titulo", "title")
            if (nombre.isBlank()) continue
            lista += AppItem(
                id = o.s("id").ifBlank { nombre },
                nombre = nombre,
                descripcion = o.s("descripcion", "description", "desc"),
                categoria = o.s("categoria", "category").ifBlank { "Otras" },
                version = o.s("version", "versionName"),
                versionCode = o.optLong("versionCode", 0L),
                paquete = o.s("paquete", "package", "packageName"),
                icono = o.s("icono", "icon", "logo", "imagen"),
                codigo = o.s("codigo", "code", "downloader"),
                url = o.s("url", "apk", "link", "descarga", "download"),
                tamano = o.s("tamano", "tamaño", "size", "peso"),
                plataforma = o.s("plataforma", "platform").ifBlank { "todas" },
                destacada = o.optBoolean("destacada", false)
            )
        }
        return lista
    }

    private fun JSONObject.s(vararg claves: String): String {
        for (k in claves) {
            if (has(k) && !isNull(k)) {
                val v = opt(k)?.toString()?.trim().orEmpty()
                if (v.isNotEmpty()) return v
            }
        }
        return ""
    }
}
