package cl.smartboxconnect.boxitv

import org.jsoup.Jsoup
import java.net.URLEncoder
import java.io.IOException

/** Adaptador del catálogo de gnulahdx 0.2.0. Solo interpreta HTML y fuentes de vídeo directas. */
internal object GnulaCatalog {
    const val BASE = "https://gnulahd.ws"
    private val episode = Regex("""/temporada-(\d+)/episodio-(\d+)/?$""")
    private val format = Regex("""\.(mp4|m3u8|mkv|webm)(?:[?#]|$)""", RegexOption.IGNORE_CASE)

    fun url(section:String, query:String, page:Int):String {
        require(section in listOf("anime","peliculas","series"))
        val path = if (query.isBlank()) "/ver/$section" else "/buscar?q="+URLEncoder.encode(query,"UTF-8")
        return BASE + path + if (page == 1) "" else (if ('?' in path) "&" else "?")+"page=$page"
    }

    fun cards(html:String,section:String,query:String,page:Int):AnimeCatalog.Page {
        val doc = Jsoup.parse(html, url(section,query,page))
        val entries = doc.select("a.cv[href^=/ver/]")
        if (entries.isEmpty() && page==1 && query.isEmpty()) throw IOException("Catálogo vacío")
        val items = entries.mapNotNull { card ->
            val title = card.attr("title").trim()
            val href = card.absUrl("href")
            if (title.isEmpty() || !href.startsWith("$BASE/ver/")) return@mapNotNull null
            val series = card.selectFirst(".cv-m")?.text()?.contains("temporada",true)==true
            if (section=="peliculas" && series || section=="series" && !series) return@mapNotNull null
            val img = card.selectFirst("img")?.let { it.absUrl("src").ifBlank { it.absUrl("data-src") } }.orEmpty()
            AnimeCatalog.Item(title,href,img.takeIf { it.startsWith("https://") } ?: "", if (series) 0 else -1)
        }.distinctBy { it.slug }
        val more = entries.isNotEmpty() && (doc.select("a[rel=next],a[href*=\"page="+(page+1)+"\"]").isNotEmpty() || query.isBlank())
        return AnimeCatalog.Page(items,if(more) page+1 else page)
    }

    fun episodes(html:String,slug:String,cover:String):AnimeCatalog.Page {
        val doc = Jsoup.parse(html,slug)
        val list = doc.select("a[href*=/temporada-]").mapNotNull { a ->
            val link=a.absUrl("href")
            if(!link.startsWith("$BASE/ver/")) return@mapNotNull null
            val m=episode.find(link) ?: return@mapNotNull null
            val season=m.groupValues[1].toIntOrNull() ?: return@mapNotNull null
            val n=m.groupValues[2].toIntOrNull() ?: return@mapNotNull null
            Triple(season,n,AnimeCatalog.Item("T$season · Episodio $n",link,cover,n.coerceAtLeast(1)))
        }.distinctBy { it.first to it.second }.sortedWith(compareBy({it.first},{it.second}))
        return AnimeCatalog.Page(list.map { it.third },1)
    }

    fun media(html:String,url:String):String? = Jsoup.parse(html,url)
        .select("video[src],video source[src]").map { it.absUrl("src") }
        .firstOrNull { it.startsWith("https://") && format.containsMatchIn(it) }
}
