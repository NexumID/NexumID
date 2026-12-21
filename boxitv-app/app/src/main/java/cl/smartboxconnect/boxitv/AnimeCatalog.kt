package cl.smartboxconnect.boxitv

import org.json.JSONArray
import org.json.JSONObject

/** AnimeAV1 usa datos SvelteKit. Leemos solo las referencias necesarias, sin ejecutar plugin.js. */
object AnimeCatalog {
    const val BASE = "https://animeav1.com"
    data class Item(val title: String, val slug: String, val image: String, val episode: Int = 0, val season: Int? = null)

    fun seasons(items: List<Item>): Map<Int, List<Item>> {
        if (items.none { it.season != null }) return emptyMap()
        return items.groupBy { it.season ?: 1 }
            .toSortedMap(compareBy<Int> { it == 0 }.thenBy { it })
            .mapValues { (_, episodes) -> episodes.sortedBy { it.episode } }
    }
    data class Filter(val title: String, val key: String = "", val value: String = "")
    data class Page(val items: List<Item>, val pages: Int, val filters: List<Filter> = emptyList())

    fun parse(json: String, slug: String = ""): Page {
        val nodes = JSONObject(json).getJSONArray("nodes")
        val data = (nodes.length()-1 downTo 0).firstNotNullOfOrNull { i ->
            nodes.optJSONObject(i)?.takeIf { it.optString("type") == "data" }?.optJSONArray("data")
        } ?: error("Sin datos")
        val root = data.getJSONObject(0)
        fun field(obj: JSONObject, key: String) = data.opt(obj.optInt(key, -1))
        fun rows(obj: JSONObject, key: String): List<JSONObject> {
            val refs = field(obj, key) as? JSONArray ?: error("Falta $key")
            return (0 until refs.length()).mapNotNull { data.optJSONObject(refs.optInt(it, -1)) }
        }
        val cdn = "https://cdn.animeav1.com"
        if (slug.isNotEmpty()) {
            val media = field(root, "media") as JSONObject
            val id = field(media, "id").toString()
            val numbers = rows(media, "episodes").mapNotNull {
                field(it, "number")?.toString()?.toIntOrNull()?.takeIf { n -> n > 0 }
            }.distinct().sorted()
            return Page(numbers.map { Item("Episodio $it", slug, "$cdn/screenshots/$id/$it.jpg", it) }, 1)
        }
        val pages = (field(root, "pagination") as? JSONObject)?.let {
            field(it, "totalPages")?.toString()?.toIntOrNull()
        } ?: 1
        val valid = Regex("[a-zA-Z0-9_-]+")
        if (root.has("latestEpisodes") && !root.has("results")) {
            val latest = rows(root, "latestEpisodes").mapNotNull {
                val media = field(it, "media") as? JSONObject ?: return@mapNotNull null
                val ref = field(media, "slug") as? String ?: return@mapNotNull null
                if (!valid.matches(ref)) return@mapNotNull null
                val n = field(it, "number")?.toString()?.toIntOrNull() ?: return@mapNotNull null
                Item("${field(media, "title")} · Ep. $n", ref, "$cdn/screenshots/${field(media, "id")}/$n.jpg", n)
            }
            return Page(latest, 1)
        }
        fun filters(mapKey: String, param: String): List<Filter> {
            val map = field(root, mapKey) as? JSONObject ?: return emptyList()
            return map.keys().asSequence().mapNotNull {
                val entry = field(map, it) as? JSONObject ?: return@mapNotNull null
                val value = field(entry, "slug") as? String ?: return@mapNotNull null
                val name = when (value) {
                    "tv-anime" -> "Series"
                    "pelicula" -> "Películas"
                    else -> field(entry, "name") as? String ?: return@mapNotNull null
                }
                Filter(name, param, value)
            }.sortedBy { it.title.lowercase() }.toList()
        }
        val items = rows(root, "results").mapNotNull {
            val name = field(it, "title") as? String ?: return@mapNotNull null
            val ref = field(it, "slug") as? String ?: return@mapNotNull null
            if (!valid.matches(ref) || name.isBlank()) return@mapNotNull null
            Item(name, ref, "$cdn/covers/${field(it, "id")}.jpg")
        }
        return Page(items, pages.coerceAtLeast(1),
            filters("categoriesIdsMap", "category") + filters("genresIdsMap", "genre"))
    }
}
