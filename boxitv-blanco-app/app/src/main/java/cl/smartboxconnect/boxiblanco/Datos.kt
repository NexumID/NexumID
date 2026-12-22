package cl.smartboxconnect.boxiblanco

import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL
import java.text.Collator
import java.util.Locale

data class Item(
    val nombre: String, val url: String, val seccion: String, val categoria: String,
    val web: Boolean = false, val userAgent: String? = null
)

object Datos {
    val SECCIONES = listOf(
        "live" to "TV en vivo", "peliculas" to "Películas", "series" to "Series",
        "anime" to "Anime", "deportes" to "Deportes", "apps" to "Apps web", "adultos" to "+18"
    )
    private val CLAVES = listOf(
        "adultos" to listOf("xxx", "adult", "+18", "18+"),
        "anime" to listOf("anime"),
        "series" to listOf("serie", "temporada", "season", "novela"),
        "peliculas" to listOf("pelicula", "película", "movie", "cine", "vod", "estreno"),
        "deportes" to listOf("deporte", "sport", "futbol", "fútbol")
    )

    var items: List<Item> = emptyList()
    var fallos = 0
    /** Lista de la sección abierta, para cambiar de canal en el reproductor. */
    var cola: List<Item> = emptyList()

    private fun bajar(direccion: String): String {
        val c = URL(direccion).openConnection() as HttpURLConnection
        c.connectTimeout = 15000
        c.readTimeout = 30000
        c.useCaches = false
        c.setRequestProperty("User-Agent", "BoxiTV")
        try {
            return c.inputStream.bufferedReader().use { it.readText() }
        } finally {
            c.disconnect()
        }
    }

    private fun clasificar(texto: String): String {
        val t = texto.lowercase()
        return CLAVES.firstOrNull { (_, claves) -> claves.any { t.contains(it) } }?.first ?: "live"
    }

    private fun leerM3u(texto: String, fija: String, salida: MutableList<Item>) {
        var nombre = ""
        var grupo = ""
        var agente: String? = null
        val grupoRe = Regex("group-title=\"([^\"]*)\"")
        val atributos = Regex("[\\w-]+=\"[^\"]*\"")
        texto.lineSequence().map { it.trim() }.forEach { linea ->
            when {
                linea.startsWith("#EXTINF", true) -> {
                    grupo = grupoRe.find(linea)?.groupValues?.get(1) ?: ""
                    nombre = atributos.replace(linea, "").substringAfter(',', "").trim()
                    agente = null
                }
                linea.startsWith("#EXTVLCOPT:http-user-agent=", true) -> agente = linea.substringAfter('=')
                linea.isEmpty() || linea.startsWith("#") -> Unit
                else -> {
                    val url = linea.substringBefore('|')
                    val extra = linea.substringAfter('|', "")
                    if (extra.startsWith("User-Agent=", true)) agente = extra.substringAfter('=').substringBefore('&')
                    if (url.contains("://")) {
                        val seccion = if (fija != "auto") fija else clasificar("$grupo $nombre")
                        salida.add(Item(nombre.ifEmpty { "Sin nombre" }, url, seccion,
                            grupo.ifEmpty { "General" }, userAgent = agente))
                    }
                    nombre = ""; grupo = ""; agente = null
                }
            }
        }
    }

    /** Lee la configuración del panel y todas sus listas. Se llama fuera del hilo principal. */
    fun cargar() {
        fallos = 0
        val config = JSONObject(bajar(BuildConfig.CONFIG_URL + "?t=" + System.currentTimeMillis()))
        val salida = ArrayList<Item>()
        config.optJSONArray("listas")?.let { a ->
            for (i in 0 until a.length()) {
                val o = a.getJSONObject(i)
                try { leerM3u(bajar(o.getString("url")), o.optString("seccion", "auto"), salida) }
                catch (e: Exception) { fallos++ }
            }
        }
        config.optJSONArray("plugins")?.let { a ->
            for (i in 0 until a.length()) {
                val o = a.getJSONObject(i)
                val web = o.optString("tipo") == "pwa"
                val nombre = o.optString("nombre", "Sin nombre")
                var seccion = o.optString("seccion", "auto")
                if (seccion == "auto") seccion = if (web) "apps" else clasificar(nombre)
                salida.add(Item(nombre, o.optString("url"), seccion, if (web) "Apps web" else "General", web))
            }
        }
        val orden = Collator.getInstance(Locale("es", "CL")).apply { strength = Collator.PRIMARY }
        items = salida.distinctBy { it.seccion + it.url }.sortedWith { a, b -> orden.compare(a.nombre, b.nombre) }
    }
}
