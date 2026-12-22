package cl.smartboxconnect.boxitv

import java.text.Normalizer

/** Las etiquetas de género describen tanto canales como títulos. Exigir evidencia de VOD. */
internal class SectionClassifier(sections: List<Section>) {
    private val accents = Regex("\\p{Mn}+")
    private fun norm(text: String) = Normalizer.normalize(text.lowercase(), Normalizer.Form.NFD).replace(accents, "")
    private val ids = sections.map { it.id }.toSet()
    private val rules = sections.map { s -> s to s.claves.map(::norm).filter { it.isNotBlank() } }
    private val adult = rules.filter { it.first.adulto }
    private val other = rules.filter { (s, _) -> !s.adulto && s.id !in setOf("live", "peliculas", "series") }
    private val seriesWords = Regex("""\b(series?|novelas?|temporadas?)\b""")
    private val movieWords = Regex("""\b(cine|peliculas?|movies?|films?)\b""")
    private val alwaysOn = Regex("""\b24\s*[/x-]\s*7\b""")
    private val episode = Regex("""\b(?:s\d{1,3}\s*e\d{1,4}|\d{1,2}x\d{1,3}|(?:episodio|capitulo)\s*\d+)\b""")
    private val file = Regex("""\.(mp4|mkv|avi|webm|mov|m4v)$""")

    fun section(ch: Channel, assigned: String?): String {
        val g = norm(ch.group)
        val n = norm(ch.name)
        val url = ch.url.lowercase()
        adult.firstOrNull { (_, keys) -> keys.any { g.contains(it) || n.contains(it) || url.contains(it) } }
            ?.let { return it.first.id }
        if (assigned != null && assigned != "peliculas" && assigned != "series") return assigned
        val path = url.substringBefore('|').substringBefore('?').substringBefore('#')
            .substringAfter("://").substringAfter('/', "").let { "/$it" }
        val kind = ch.mediaType.lowercase()
        val live = kind in listOf("live", "tv", "canal", "channel") || "/live/" in path ||
            alwaysOn.containsMatchIn(g) || alwaysOn.containsMatchIn(n) ||
            url.startsWith("udp:") || url.startsWith("rtsp:") || url.startsWith("rtmp:")
        if (!live) {
            val vod = when {
                "/series/" in path -> "series"
                "/movie/" in path -> "peliculas"
                kind in listOf("series", "serie", "episode", "episodio") -> "series"
                kind in listOf("movie", "pelicula", "película") -> "peliculas"
                file.containsMatchIn(path) || kind == "vod" -> when {
                    episode.containsMatchIn(n) -> "series"
                    assigned != null -> assigned
                    rules.any { (s, keys) -> s.id == "series" && keys.any { it in g } } -> "series"
                    else -> "peliculas"
                }
                else -> null
            }
            if (vod != null) return if (vod in ids) vod else "live"
        }
        // Categoría explícita de cine o series (p. ej. "Cine / Películas", "Entretenimiento / Series"):
        // el canal queda también en la pestaña correspondiente, sin salir de TV en vivo.
        if (assigned == null) {
            when {
                seriesWords.containsMatchIn(g) && "series" in ids -> return "series"
                movieWords.containsMatchIn(g) && "peliculas" in ids -> return "peliculas"
            }
        }
        return other.firstOrNull { (_, keys) -> keys.any { it in g } }?.first?.id
            ?: other.firstOrNull { (_, keys) -> keys.any { it in n } }?.first?.id
            ?: "live"
    }
}
