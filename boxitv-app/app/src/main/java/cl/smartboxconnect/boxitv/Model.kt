package cl.smartboxconnect.boxitv

import org.json.JSONArray
import org.json.JSONObject

class Channel(
    val name: String,
    val url: String,
    var logo: String,
    val group: String,
    val tvgId: String,
    val tvgName: String,
    val userAgent: String?,
    val referrer: String?,
    var section: String = "live",
    var number: Int = 0,
    val mediaType: String = "",
    val origin: String? = null,
)

data class ListSource(val nombre: String, val url: String, val seccion: String = "auto", val local: Boolean = false)

data class Plugin(
    val id: String,
    val nombre: String,
    val tipo: String,          // m3u | epg | json | canal | web | apk | kino
    val url: String,
    val descripcion: String,
    val icono: String,
    val paquete: String,       // para tipo apk: nombre del paquete (para abrirla si ya está instalada)
    val seccion: String,
    val activo: Boolean,
    val provider: String = "",
    val catalog: String = "",
    val signals: String = "",
    val sourceName: String = "",
)

val Plugin.isVideoCatalog: Boolean get() = provider in listOf("gnulahdx","moviep-yxhel","kinoratv","hdfull-local")

val Plugin.isCatalog: Boolean
    get() = tipo == "kino" || (seccion == "eventos" && tipo in listOf("web","m3u","json","canal"))

data class Section(val id: String, val nombre: String, val claves: List<String>, val adulto: Boolean)
data class LinkItem(val nombre: String, val url: String, val detalle: String)
data class InfoItem(val titulo: String, val texto: String)
data class Notice(val id: String, val titulo: String, val texto: String)
data class Background(val nombre: String, val url: String)

class BoxiConfig(
    val nombreApp: String,
    val listas: List<ListSource>,
    val plugins: List<Plugin>,
    val secciones: List<Section>,
    val paleta: String,
    val colorPersonalizado: String,
    val fondoTv: String,
    val fondoCelular: String,
    val fondos: List<Background>,
    val instrucciones: List<InfoItem>,
    val redes: List<LinkItem>,
    val donaciones: List<LinkItem>,
    val textoDonaciones: String,
    val aviso: Notice?,
    val moverA: String,
    val soporte: String,
) {
    companion object {
        val DEFAULT_SECTIONS = listOf(
            Section("live", "TV en vivo", emptyList(), false),
            Section("anime", "Anime", listOf("anime", "animes", "crunchyroll", "otaku"), false),
            Section("peliculas", "Películas", listOf("pelicula", "peliculas", "movie", "movies", "cine", "vod", "estreno", "film"), false),
            Section("series", "Series", listOf("serie", "series", "temporada", "season", "tv show", "novela"), false),
            Section("adultos", "+18", listOf("xxx", "adult", "adulto", "adultos", "+18", "18+", "for adults"), true),
        )

        private fun strList(a: JSONArray?): List<String> {
            if (a == null) return emptyList()
            return (0 until a.length()).map { a.optString(it).trim().lowercase() }.filter { it.isNotEmpty() }
        }

        private fun links(a: JSONArray?): List<LinkItem> {
            if (a == null) return emptyList()
            return (0 until a.length()).mapNotNull { i ->
                val o = a.optJSONObject(i) ?: return@mapNotNull null
                LinkItem(o.optString("nombre"), o.optString("url"), o.optString("detalle"))
            }
        }

        fun parse(text: String): BoxiConfig {
            val j = JSONObject(text)

            val listas = ArrayList<ListSource>()
            j.optJSONArray("listas")?.let { a ->
                for (i in 0 until a.length()) {
                    val o = a.optJSONObject(i) ?: continue
                    if (!o.optBoolean("activo", true)) continue
                    val url = o.optString("url").trim()
                    if (url.isNotEmpty()) listas.add(ListSource(o.optString("nombre", "Lista"), url, o.optString("seccion", "auto")))
                }
            }

            val plugins = ArrayList<Plugin>()
            j.optJSONArray("plugins")?.let { a ->
                for (i in 0 until a.length()) {
                    val o = a.optJSONObject(i) ?: continue
                    val url = o.optString("url").trim()
                    val archive = url.substringBefore('?').endsWith(".kinoplugin", true)
                    val gnula = o.optString("proveedor") == "gnulahdx" ||
                        (archive && url.substringBefore('?').endsWith("gnulahdx-0.2.0.kinoplugin", true))
                    val moviePlus = o.optString("proveedor") == "moviep-yxhel" ||
                        (archive && url.substringBefore('?').endsWith("moviep-yxhel-0.1.15.kinoplugin", true))
                    val publicVod = when (o.optString("proveedor")) {
                        "kinoratv" -> "KinoraTV"
                        "hdfull-local" -> "HDFull"
                        else -> null
                    }
                    if (gnula || moviePlus || publicVod!=null) {
                        val provider = if(publicVod!=null) o.getString("proveedor") else if (gnula) "gnulahdx" else "moviep-yxhel"
                        val label = publicVod ?: if (gnula) "GnulaHD" else "Movie+"
                        val sections = if (gnula) listOf("peliculas","series","anime") else listOf("peliculas","series")
                        if (o.optBoolean("activo", true) && plugins.none { it.provider == provider }) {
                            for (section in sections) {
                                plugins.add(Plugin(o.optString("id","p$i")+"-"+section, label, "kino",url,
                                    if (gnula) "Películas, series y anime" else "Películas y series",o.optString("icono"),"",section,true,provider))
                            }
                        }
                        continue
                    }
                    if (archive && o.optString("tipo") != "kino") continue
                    val type = o.optString("tipo", "web").lowercase()
                    val anime = type == "kino" && o.optString("proveedor") == "animeav1"
                    plugins.add(
                        Plugin(
                            o.optString("id", "p$i"), if (anime) "Anime" else o.optString("nombre", "Plugin"),
                            type, o.optString("url").trim(),
                            if (anime) "" else o.optString("descripcion"), o.optString("icono"), o.optString("paquete"),
                            o.optString("seccion", "auto"), o.optBoolean("activo", true),
                            o.optString("proveedor"), o.optString("catalogo"), o.optString("senales").trim()
                        )
                    )
                }
            }

            val secciones = ArrayList<Section>()
            j.optJSONArray("secciones")?.let { a ->
                for (i in 0 until a.length()) {
                    val o = a.optJSONObject(i) ?: continue
                    val id = o.optString("id").ifEmpty { "s$i" }
                    secciones.add(Section(id, o.optString("nombre", id), strList(o.optJSONArray("claves")), o.optBoolean("adulto", false)))
                }
            }
            if (secciones.none { it.id == "live" }) secciones.add(0, DEFAULT_SECTIONS[0])

            val instr = ArrayList<InfoItem>()
            j.optJSONArray("instrucciones")?.let { a ->
                for (i in 0 until a.length()) {
                    val o = a.optJSONObject(i) ?: continue
                    instr.add(InfoItem(o.optString("titulo"), o.optString("texto")))
                }
            }

            val fondos = ArrayList<Background>()
            j.optJSONArray("fondos")?.let { a ->
                for (i in 0 until a.length()) {
                    val o = a.optJSONObject(i) ?: continue
                    val u = o.optString("url")
                    if (u.isNotEmpty()) fondos.add(Background(o.optString("nombre", "Fondo ${i + 1}"), u))
                }
            }

            val aviso = j.optJSONObject("aviso")?.let {
                val t = it.optString("texto")
                if (it.optBoolean("activo", true) && t.isNotBlank()) Notice(it.optString("id", t.hashCode().toString()), it.optString("titulo", "Aviso"), t) else null
            }

            val active = plugins.filter { it.activo }
            val zones = active.filter { it.isCatalog && it.seccion == "eventos" }
                .sortedBy { when (it.provider) { "futbol-libre" -> 0; "epic-tv" -> 1; else -> 2 } }
                .mapIndexed { index, plugin ->
                    val detail = when {
                        plugin.provider == "nuvio-sports" -> "En vivo, próximos eventos y canales"
                        plugin.provider in listOf("deportv","rblive") -> "Agenda y señales deportivas"
                        plugin.signals.isNotBlank() || plugin.tipo in listOf("m3u","json","canal") -> "Señales de la zona"
                        plugin.provider == "futbol-libre" -> "Agenda y canales"
                        else -> "Deportes de tus listas"
                    }
                    plugin.copy(sourceName = plugin.nombre, nombre = "Zona de eventos ${index + 1}", descripcion = detail)
                }.iterator()

            val counters = mutableMapOf<String, Int>()
            return BoxiConfig(
                nombreApp = j.optString("nombreApp", "Boxi TV"),
                listas = listas,
                plugins = active.map { p ->
                    when {
                        !p.isCatalog -> p
                        p.seccion == "eventos" -> zones.next()
                        else -> {
                            val n = (counters[p.seccion] ?: 0) + 1
                            counters[p.seccion] = n
                            p.copy(nombre = "Catálogo $n")
                        }
                    }
                },
                secciones = (if (j.optJSONArray("secciones") == null) DEFAULT_SECTIONS else secciones).let { list ->
                    if (list.any { it.id == "eventos" }) list
                    else list + Section("eventos", "Eventos deportivos", emptyList(), false)
                },
                paleta = j.optString("paleta", "cian"),
                colorPersonalizado = j.optString("colorPersonalizado"),
                fondoTv = j.optString("fondoTv"),
                fondoCelular = j.optString("fondoCelular"),
                fondos = fondos,
                instrucciones = instr,
                redes = links(j.optJSONArray("redes")),
                donaciones = links(j.optJSONArray("donaciones")),
                textoDonaciones = j.optString("textoDonaciones"),
                aviso = aviso,
                moverA = j.optString("moverA").trim(),
                soporte = j.optString("soporte"),
            )
        }

        fun empty() = parse("{}")
    }
}
